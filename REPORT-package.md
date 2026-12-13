# Garage Lens VISE package migration

Branch: `feature/vise-package`
Version: 0.4.1
Scope: repository-only migration. No PR, push, or game-layer changes.

## Result

Garage Lens now installs as one VISE package:

```text
packages/garage_lens/
  vise.mod.json
  scripts/main.luau
  plugins/GarageLens.asi          # generated, git-ignored
  data/GarageLens.ini
  data/aliases.txt
  data/models.txt
  data/variants.txt
  data/studio.png
  data/portraits/*.png            # 194 files
  data/images/                    # optional cache, git-ignored
```

`vise.mod.json` parses as:

```json
{
  "schema": "vise.mod.v1",
  "id": "garage_lens",
  "name": "Garage Lens",
  "version": "0.4.1",
  "entry": "scripts/main.luau",
  "plugins": ["plugins/GarageLens.asi"],
  "load_order": 0
}
```

## Path mapping

| Before | After |
| --- | --- |
| `scripts/GarageLens.luau` | `packages/garage_lens/scripts/main.luau` |
| `plugins/GarageLens/GarageLens.ini` | `packages/garage_lens/data/GarageLens.ini` |
| `plugins/GarageLens/aliases.txt` | `packages/garage_lens/data/aliases.txt` |
| `plugins/GarageLens/models.txt` | `packages/garage_lens/data/models.txt` |
| `plugins/GarageLens/variants.txt` | `packages/garage_lens/data/variants.txt` |
| `plugins/GarageLens/studio.png` | `packages/garage_lens/data/studio.png` |
| `plugins/GarageLens/portraits/*.png` (194) | `packages/garage_lens/data/portraits/*.png` (194) |
| `plugins/GarageLens.asi` (build output) | `packages/garage_lens/plugins/GarageLens.asi` |
| `plugins/GarageLens/images/` (local cache) | `packages/garage_lens/data/images/` |

All moves used `git mv`; the native plugin filename remains `GarageLens.asi`.

## Files changed

- Added `packages/garage_lens/vise.mod.json`.
- Moved the Luau script, data files, studio image and 194 portraits into the package.
- `source/plugin.cpp`: resolves `<ASI-dir>/../data` when the ASI is under a `plugins` directory and that data directory exists; otherwise falls back to `<ASI-dir>/GarageLens` for a flat development build.
- `source/build.cmd`: creates `packages\garage_lens\plugins` and writes `GarageLens.asi` there; the `test` target is unchanged.
- `source/ImageSetup.cs`: writes the optional cache to `packages/garage_lens/data/images` relative to the release root.
- `source/test.cpp`: default cache path follows the package layout.
- `installer/Engine.cs`: package constants for ASI, script, manifest and data root; `Installed` checks the package ASI; `Apply` accepts the manifest plus package paths and expects 202 ZIP entries; settings at `data/GarageLens.ini` and `data/aliases.txt` are preserved; backup, rollback and uninstall behavior is otherwise unchanged; install requires `vise-bundle.json` `features` to include `packages`.
- `installer/Vise.cs`: validates a VISE self-install without the Garage Lens package gate, so the pinned 0.5.0 download still installs VISE. The subsequent Garage Lens check reports the missing package feature instead of installing an inert mod.
- `installer/Window.cs`: status text names the package-capable VISE requirement.
- `installer/build.ps1`: packages the new paths and `vise.mod.json`, embeds the hero image from the new portrait path, and keeps the 194-portrait assertion.
- `installer/Tests.cs`: package fixture paths, package-capable `Host()`, missing-feature assertion, 202-entry ZIP assertion, preserved settings paths, and installed/rollback/uninstall assertions.
- `.gitignore`: ignores `packages/garage_lens/data/images/`; `*.asi` already ignores the package build output.
- `README.md`, `README.txt`: one-folder install, update, uninstall and file lists; explicit package-capable VISE requirement; no flat fallback.

## Checks run on Linux

- Parsed `vise.mod.json` and compared all seven fields with the requested manifest.
- Counted `packages/garage_lens/data/portraits/*.png`: 194.
- Counted non-portrait files in `data/`: 5 (`GarageLens.ini`, `aliases.txt`, `models.txt`, `variants.txt`, `studio.png`).
- Reconstructed the payload from the `installer/build.ps1` file list: 202 ZIP entries, 194 portraits, exactly one ASI, one script and one manifest.
- `git check-ignore` confirms `packages/garage_lens/plugins/GarageLens.asi` and `packages/garage_lens/data/images/*` are ignored.
- Searched for stale flat paths. Remaining references are intentional: migration notes in `README.txt`, package-relative mentions, and the `packages/garage_lens/...` constants.
- `git diff --check` reports only the pre-existing CRLF-at-EOL style in `installer/build.ps1` and `source/build.cmd`.

Not compiled or executed on Linux:

- `source/plugin.cpp` / `source/test.cpp`: MSVC Windows x64, Windows SDK, WinRT OCR, GDI+/DWM and VISE SDK are required. Linux `g++` cannot build this target.
- `installer/Engine.cs`, `Tests.cs`, `Vise.cs`, `Window.cs`, `source/ImageSetup.cs`: .NET Framework 4.8 `csc.exe` and Windows Forms are required. The Linux host has the `dotnet` runtime but no SDK.
- `installer/build.ps1`: PowerShell plus Windows `System.Drawing` and the .NET Framework compiler are required. It was not run.

## Remaining Windows steps

1. Build the native plugin with Visual Studio 2022 Build Tools, x64 C++20 and Windows SDK 10.0.26100:

   ```powershell
   .\source\build.cmd
   ```

   Confirm `packages\garage_lens\plugins\GarageLens.asi` exists.

2. Optionally rebuild `Get_Images.exe`:

   ```powershell
   .\source\build-images.cmd
   ```

3. Build and test the installer:

   ```powershell
   .\installer\build.ps1 -Test
   ```

   This produces `build\GarageLens.zip` (202 entries) and `build\Garage-Lens-Setup.exe`, downloads the pinned VISE 0.5.0 bundle, and runs the updated fixtures.

4. Integration check with a package-capable VISE bundle: install the setup, confirm `packages\garage_lens\vise.mod.json` is read, verify the plugin resolves `data\GarageLens.ini`, `data\portraits` and `data\images`, then launch the game and exercise Scooter Bros.

## Known release constraint

The pinned VISE 0.5.0 bundle's `vise-bundle.json` has no `features` array. VISE 0.5.0 therefore cannot load this package. Setup still supports installing that pinned VISE bundle for other mods, but **Install Garage Lens** reports `VISE packages required` and stays disabled until a package-capable VISE bundle is installed. No VISE release URL or SHA-256 pin was changed.
