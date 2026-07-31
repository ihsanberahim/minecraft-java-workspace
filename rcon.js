const net = require('net');
const command = process.argv.slice(2).join(' ');

if (!command) {
  console.log('Usage: node rcon.js <command>');
  console.log('Examples:');
  console.log('  node rcon.js list');
  console.log('  node rcon.js authme changepassword Steve NewPass123');
  console.log('  node rcon.js say Hello everyone!');
  console.log('  node rcon.js op PlayerName');
  console.log('  node rcon.js stop');
  process.exit(1);
}

const HOST = process.env.RCON_HOST || 'localhost';
const PORT = parseInt(process.env.RCON_PORT || '25575', 10);
const PASSWORD = process.env.RCON_PASSWORD || 'CHANGE_ME_RCON_PASSWORD';

const sock = net.createConnection(PORT, HOST, () => {
  sendPacket(1, 3, PASSWORD);
});

function sendPacket(id, type, body) {
  const bodyBuf = Buffer.from(body, 'ascii');
  const len = 4 + 4 + bodyBuf.length + 2;
  const buf = Buffer.alloc(4 + len);
  buf.writeInt32LE(len, 0);
  buf.writeInt32LE(id, 4);
  buf.writeInt32LE(type, 8);
  bodyBuf.copy(buf, 12);
  buf.writeInt16LE(0, 12 + bodyBuf.length);
  sock.write(buf);
}

let step = 0;
sock.on('data', (data) => {
  const reqId = data.readInt32LE(4);
  const body = data.slice(12, data.length - 2).toString('ascii').replace(/B'[a-z0-9]/g, '');
  if (step === 0) {
    if (reqId === -1) { console.log('Authentication failed!'); sock.destroy(); return; }
    sendPacket(2, 2, command);
    step = 1;
  } else {
    if (body) console.log(body);
    else console.log('Command executed successfully.');
    sock.destroy();
  }
});

sock.on('error', (e) => console.log('Connection error:', e.message));
sock.setTimeout(5000, () => { console.log('Timeout'); sock.destroy(); });
