<h1 align="center">Desktop Mortys</h1>

<p align="center">
  An unofficial Windows adaptation of Pocket Mortys.<br>
  Play the campaign offline, battle other players on community servers, or build your own mods.
</p>

<p align="center">
  <a href="https://github.com/Bacondude117/Desktop-Mortys/releases/download/v2.0.3/DesktopMortys-2.0.3-Windows-x64.zip"><img src="docs/download.svg" width="440" alt="Download Desktop Mortys 2.0.3 for Windows x64 (ZIP, 147 MB)"></a>
</p>

<p align="center">
  <a href="https://github.com/Bacondude117/Desktop-Mortys/releases/download/v2.0.3/DesktopMortys-2.0.3-Setup-x64.exe">Installer only</a> ·
  <a href="https://github.com/Bacondude117/Desktop-Mortys/releases/tag/v2.0.3">Release notes</a> ·
  <a href="https://github.com/Bacondude117/Desktop-Mortys/releases/download/v2.0.3/DesktopMortys-2.0.3-Windows-x64.zip.sha256">SHA-256 checksum</a>
</p>

<p align="center">
  <a href="docs/title.png"><img src="docs/title.png" width="49%" alt="Desktop Mortys title screen with Campaign and Multiplayer options"></a>
  <a href="docs/citadel.png"><img src="docs/citadel.png" width="49%" alt="Rick leading three Mortys across the Citadel bridge"></a><br>
  <a href="docs/battle.png"><img src="docs/battle.png" width="49%" alt="Choosing an attack against a level 47 Sun Morty"></a>
  <a href="docs/spaceship.png"><img src="docs/spaceship.png" width="49%" alt="Morty stepping through a green portal on the spaceship map"></a>
</p>

## Start playing

You'll need **Windows 10 or 11 (64-bit)** and about **3 GB** of free space, plus room to download and extract the ZIP.

1. [Download the Windows ZIP](https://github.com/Bacondude117/Desktop-Mortys/releases/download/v2.0.3/DesktopMortys-2.0.3-Windows-x64.zip) and extract it.
2. Run `DesktopMortys-2.0.3-Setup-x64.exe`. Choose a new folder for your first installation.
3. Open **Desktop Mortys** from Start or the optional desktop shortcut.

The ZIP includes the installer, a player guide and an offline modding reference. The installer is unsigned. Only run a copy from a source you trust.

<details>
<summary>Verify the installer before you run it</summary>

Open PowerShell in the extracted folder and run the following command. Compare the result with the installer entry in `SHA256SUMS.txt`.

```powershell
Get-FileHash .\DesktopMortys-2.0.3-Setup-x64.exe -Algorithm SHA256
```

</details>

## Controls and display

| Action | Default controls |
| --- | --- |
| Move | WASD or arrow keys |
| Interact or advance dialogue | E, Space or Enter |
| Choose menus and attacks | Left click |
| Go back where supported | Escape or Backspace |
| Open desktop settings | F10 or the title screen gear |

**Rebind keys** in Settings → Keyboard. Choosing a key already in use swaps the bindings. Select **Apply** to save. If F10 is unavailable during dialogue or battle, return to the world first.

**Set up your display** in Settings → Display. Choose windowed, borderless or exclusive fullscreen. For native ultrawide, move the window onto your preferred monitor and select **Use native**. Confirm within 15 seconds or the display settings revert. Turning off **2× walking sprites** reduces graphics memory use.

## Choose a mode

**Campaign** works offline and saves locally. Blips and Chitz plays, coupon avatars, attack changes and boot camp speedups are free. Regular item prices and story unlocks still apply. There is no cloud sync.

**Multiplayer** connects to [Project Pocket Mortys](https://github.com/Project-Pocket-Mortys). Pick an avatar and public name on your first visit. The community server manages accounts and progression. This client may show substitute art or text for newer content, and some battles or interactions may differ from mobile. If a connection fails, keep your account file and try again later.

## Campaign mods

Open **Desktop Mortys → Mods folder** from Start. For a first experiment, open the title screen gear, choose **Mods → Refresh** and enable **Quick Steps**. Enter Campaign to try faster movement.

- [Lua guide and hook reference](Mods/README.md) · Change movement, rewards and item prices. Use **Reload Lua** in Campaign to test edits.
- [C# SDK and example plugin](Mods/SDK/README.md) · Add species and dimensions. The installed SDK includes the compiled example.

Mods are disabled in Multiplayer. DLL plugins run with your Windows permissions and use a separate campaign save. Only load trusted plugins. Restart the game after loading DLLs to return to Multiplayer.

## Saves and support

**Keep `multiplayer.dat` and its backups private.** They contain your player login. Never share save files or bundle them with a mod.

<details>
<summary>Back up or restore progress</summary>

Close the game. Paste the path below into File Explorer and copy the entire folder to a private location. Keep the game closed when restoring files.

```text
%USERPROFILE%\AppData\LocalLow\Pocket Mortys Offline\Pocket Mortys
```

</details>

<details>
<summary>Update, repair or uninstall</summary>

Back up saves and custom mods, then close the game. Install over the existing installation to update or repair it. Keep any portable copy separate.

To uninstall, open **Windows Settings → Apps → Installed apps → Desktop Mortys**. Saves, preferences, sample Lua files and custom mods may remain. Keep your own projects outside the bundled SDK folder because updates can replace it.

</details>

<details>
<summary>Report a bug</summary>

Include the version, display mode, active mods and steps to reproduce the issue. If you share excerpts from `Player.log`, remove personal paths and account details first. Find the log here.

```text
%USERPROFILE%\AppData\LocalLow\Pocket Mortys Offline\Desktop Mortys
```

</details>

## License and credits

The [MIT License](LICENSE) covers original Desktop Mortys contributions, including the modding SDK, examples and accompanying documentation. Pre-existing game code, artwork, music, trademarks and third-party components are excluded. See [notices](NOTICES.txt) for credits and component terms.
