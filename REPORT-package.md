# Garage Lens VISE package migration

Branch: `feature/vise-package`
Version: 0.4.1
Scope: repository-only package migration. No PR, push, or game-layer changes.

## Final shape

Garage Lens is a single VISE package inside the release ZIP:

```text
garage_lens/
  vise.mod.json
  scripts/main.luau
  plugins/GarageLens.asi          # built by source/build.cmd
  data/GarageLens.ini
  data/aliases.txt
  data/models.txt
  data/variants.txt
  data/studio.png
  data/portraits/*.png            # 194 files
```

`packages/garage_lens` remains the repository source tree. `GarageLens.asi` and the optional `data/images` cache are git-ignored.

`vise.mod.json`:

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

## Installer removal

The installer was deleted entirely:

- `installer/Engine.cs`
- `installer/Tests.cs`
- `installer/Vise.cs`
- `installer/Window.cs`
- `installer/build.ps1`
- `docs/installer.png`
- `docs/vise.png`

All installer, setup, detection, backup and VISE-download references were removed from `README.md` and `README.txt`. The READMEs now describe copying `packages/garage_lens` (or the ZIP's `garage_lens` folder) into the runner's `packages` folder.

## Release script

Added `release.ps1`:

1. Runs `source\build.cmd` to produce `packages\garage_lens\plugins\GarageLens.asi`.
2. Reads the version from `vise.mod.json`.
3. Zips `packages/garage_lens` to `dist\Garage-Lens-0.4.1.zip`.
4. Uses `garage_lens/` as the ZIP root.
5. Excludes `data\images`.
6. Asserts 194 portraits and 202 ZIP entries.

`dist/` is now git-ignored. The obsolete `/build/` and `/GarageLens-Backups/` ignore entries were removed.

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
| `plugins/GarageLens/images/` (cache) | `packages/garage_lens/data/images/` |

All moves used `git mv`; the native plugin filename remains `GarageLens.asi`.

## Code changes retained

- `source/plugin.cpp`: resolves `<package>/data` when the ASI is under a `plugins` directory and that data directory exists; otherwise falls back to `<ASI-dir>/GarageLens` for a flat development build.
- `source/build.cmd`: creates `packages\garage_lens\plugins` and writes `GarageLens.asi` there; the `test` target is unchanged.
- `source/ImageSetup.cs`: writes the optional cache to `packages/garage_lens/data/images`.
- `source/test.cpp`: default cache path follows the package layout.

## Checks run on Linux

- Parsed `packages/garage_lens/vise.mod.json`; all seven fields match the requested manifest.
- Counted 194 portraits under `packages/garage_lens/data/portraits/`.
- Counted five data files: `GarageLens.ini`, `aliases.txt`, `models.txt`, `variants.txt`, `studio.png`.
- Enumerated the release payload using the same selection rules as `release.ps1`: 202 entries, all rooted at `garage_lens/`, with 194 portraits, one ASI, one script and one manifest.
- Confirmed `data/images` is excluded by the release script and ignored by git.
- Confirmed `packages/garage_lens/plugins/GarageLens.asi` is ignored by `*.asi`.
- Searched the repository for installer/setup references; none remain outside this report.
- Reconstructed ZIP contents in `/tmp/Garage-Lens-0.4.1.zip` for inspection: 202 entries, root `garage_lens`, 194 portraits.

Not run on Linux:

- `release.ps1`: no PowerShell on the host.
- `source/build.cmd`: MSVC, Windows SDK, WinRT OCR, GDI+/DWM and the VISE SDK are Windows-only.

## Remaining Windows steps

1. Build the native plugin:

   ```powershell
   .\source\build.cmd
   ```

2. Build the release ZIP:

   ```powershell
   .\release.ps1
   ```

   Confirm `dist\Garage-Lens-0.4.1.zip` has 202 entries and the `garage_lens\` root.

3. Install by copying `garage_lens` into `<runner bin>\packages\`, then launch the game and exercise Scooter Bros.

## Known constraint

The package requires a VISE build whose `vise-bundle.json` lists `packages` under `features`. VISE 0.5.0 as published does not declare that feature, so it will not load this package. No installer is provided to work around this.
