# 🪆 "StackingFrames" FPS Unlock 🪆

### Unofficial FPS unlock mod for the GOG and Steam versions of *Stacking*

*This is a fan project and is not affiliated with or endorsed by Double Fine Productions.*

No game files are included. You need your own copy of *Stacking*.


> ⚠️ **Experimental:** this mod has not been fully tested in-game. Back up your save first.

## 📖 Description

*Stacking* is capped at 30 FPS on PC. This mod changes the game’s tick rate in `Stack.exe` so you can choose a target from 30 to 240 FPS.

- Works with the GOG and Steam builds of `Stack.exe` it was made for. The installer checks and changes nothing otherwise.
- A backup is saved as `Stack.exe.bak`.
- Some game speed, physics, animation or audio issues are possible.

## 📥 How to download

1. At the top of this page, click the green **Code** button.
2. Click **Download ZIP**.
3. Extract the zip.

## 💻 Install (Windows)

1. Copy `Install.bat`, `Uninstall.bat` and `patch.ps1` into your *Stacking* folder, next to `Stack.exe`.
2. Double-click `Install.bat` and enter your target FPS.

**Uninstall:** double-click `Uninstall.bat`.

If you see “access denied”, run the file as administrator.

## 🐧 Linux / Steam Deck / Bazzite

This patches the **Windows** version running through Proton or Wine, not the native Linux build. On Steam, force a Proton version under **Properties > Compatibility** first.

Copy `stacking_fps.py` next to `Stack.exe`, open a terminal there, then run:

```bash
python3 stacking_fps.py           # install (asks for FPS)
python3 stacking_fps.py restore   # uninstall
```

## 🙌 Credits

- **Special thanks to [larsoyd](https://github.com/larsoyd)** for the [Costume Quest Modernization Patch](https://github.com/larsoyd/costume-quest-modernization-patch). Its write-up on how *Costume Quest* handles frame rate pointed the way for this mod. Go check it out!
- *Stacking* was developed by Double Fine Productions
- FPS modification created by Chase Armstrong

---

