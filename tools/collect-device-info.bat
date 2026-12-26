@echo off
setlocal
set SERIAL=192.168.43.114:36825
set OUT=sm-r910-readonly-report.txt

echo ASTRA OS - SM-R910 read-only device inventory
echo Target: %SERIAL%
echo This script only reads properties and kernel information.
echo It does not unlock, write, flash, or modify the watch.
echo.

adb -s %SERIAL% get-state
if errorlevel 1 (
  echo ADB device not available. Check Wireless debugging and update SERIAL.
  exit /b 1
)

(
  echo === MODEL ===
  adb -s %SERIAL% shell getprop ro.product.model
  echo.
  echo === BUILD ===
  adb -s %SERIAL% shell getprop ro.build.display.id
  adb -s %SERIAL% shell getprop ro.build.version.release
  echo.
  echo === HARDWARE ===
  adb -s %SERIAL% shell getprop ro.boot.hardware
  adb -s %SERIAL% shell getprop ro.soc.model
  echo.
  echo === BOOT STATE ===
  adb -s %SERIAL% shell getprop ro.boot.flash.locked
  adb -s %SERIAL% shell getprop ro.boot.vbmeta.device_state
  echo.
  echo === KERNEL ===
  adb -s %SERIAL% shell cat /proc/version
  adb -s %SERIAL% shell uname -a
  echo.
  echo === PARTITION LINKS ===
  adb -s %SERIAL% shell ls -l /dev/block/by-name/
) > "%OUT%" 2>&1

echo Report saved to %OUT%
endlocal
