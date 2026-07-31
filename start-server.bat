@echo off
:start
echo Starting Minecraft server...
java -Xms2G -Xmx2G -jar spigot.jar nogui
echo Server stopped. Restarting in 10 seconds...
timeout /t 10 /nobreak
goto start
