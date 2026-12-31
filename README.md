DESKTOP MORTYS   /   2.0.3                                    WINDOWS x64
========================================================================
[**Download Desktop Mortys 2.0.3 for Windows x64**](https://github.com/Bacondude117/Desktop-Mortys/releases/tag/v2.0.3)

An unofficial community desktop adaptation. Campaign works offline.
Multiplayer relies on a separate community service.

# 01    INSTALL AND PLAY

Extract the ZIP. Run DesktopMortys-2.0.3-Setup-x64.exe and choose a new
folder. Use a 64-bit Windows 10 or 11 PC with about 3 GB free for the game,
plus room for the download and extraction. The default install is per user.

Open Desktop Mortys in Start. A desktop shortcut is optional. The installer
is unsigned. Only run a copy from a source you trust. Check the installer
against SHA256SUMS.txt using PowerShell in the extracted folder.

  Get-FileHash .\DesktopMortys-2.0.3-Setup-x64.exe -Algorithm SHA256

# 02    CONTROLS

  Move                   WASD or arrow keys
  Interact / advance     E, Space or Enter
  Menus and attacks      Left click
  Back where available   Escape or Backspace
  Desktop settings       F10 or the title screen gear

Use Keyboard to rebind actions. Selecting a key already in use swaps the
bindings. Choose Apply to save. If F10 is unavailable, finish the current
dialogue or battle and return to the world.

Display supports windowed, borderless and exclusive fullscreen. Move the
window to your preferred display before selecting Use native, including
for ultrawide. Confirm within 15 seconds or the display settings revert.
Try disabling 2x walking sprites to reduce graphics memory use.

# 03    CHOOSE A MODE

Campaign uses local saves. Blips and Chitz machines offer free plays.
Coupon avatars, attack changes and boot camp speedups require no payment.
Regular item prices and story unlocks still apply. There is no cloud sync.

Multiplayer connects to Project Pocket Mortys. Choose an avatar and public
name the first time. Service availability, account limits and progression
depend on the server. This older client may show substitute art or text
for newer content. Some battles and interactions may differ from mobile.
If a connection fails, keep your account file and try again later.

# 04    MODDING

Read the [Lua guide](Mods/README.md) and [C# SDK guide](Mods/SDK/README.md).
Open Modding.html in the release ZIP or choose Modding guide in Start. The Start
menu also has a Mods folder shortcut. All examples are optional. Lua is
campaign-only. DLLs run with your Windows permissions and use a separate
campaign profile. Restart the game after loading DLLs to use Multiplayer.

# 05    SAVE BACKUPS AND SUPPORT

Close the game before copying or restoring files. Paste this into the
File Explorer address bar and back up the entire folder privately.

  %USERPROFILE%\AppData\LocalLow\Pocket Mortys Offline\Pocket Mortys

Keep multiplayer.dat and its backups private. They contain your login.
Never share saves or include them in a mod. For a bug report, include the
version, display mode, active mods and steps to reproduce. Review Player.log
and remove account details and personal paths before sharing excerpts.

  %USERPROFILE%\AppData\LocalLow\Pocket Mortys Offline\Desktop Mortys

# 06    UPDATE OR REMOVE

Back up saves and custom mods. Close the game before updating. Install
over the same installed version to repair it. Keep a portable copy separate.
Windows Settings > Apps > Installed apps > Desktop Mortys removes the game.
Saves, preferences, sample Lua files and user-added mods can remain. Keep
your own projects outside the bundled SDK, which updates can replace.

# 07    LICENSE AND CREDITS

The [MIT License](LICENSE) covers original Desktop Mortys contributions,
including the modding SDK, example scripts and accompanying documentation.
Pre-existing game code, artwork, music, trademarks and third-party components
are excluded. See [notices](NOTICES.txt) for credits and component terms.
