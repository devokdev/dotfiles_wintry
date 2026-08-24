// toggle_desktop_mode.js - Native silent launcher (no console window)
const { exec } = require('child_process');

const GLAZE_EXE = "C:\\Users\\karta\\AppData\\Local\\Microsoft\\WinGet\\Packages\\glzr-io.glazewm_Microsoft.Winget.Source_8wekyb3d8bbwe\\glazewm.exe";
const ZEBAR_EXE = "C:\\Program Files\\glzr.io\\Zebar\\zebar.exe";

exec('tasklist /FI "IMAGENAME eq glazewm.exe"', (err, stdout) => {
  if (stdout && stdout.includes('glazewm.exe')) {
    exec('taskkill /F /IM glazewm.exe /IM zebar.exe');
  } else {
    exec(`start "" "${GLAZE_EXE}"`);
    exec(`start "" "${ZEBAR_EXE}"`);
  }
});
