# Garage Lens

**Vehicle previews for Scooter Bros in GTA VI** · Windows x64 · Game 1.0.2.1 · Beta 0.4.1

Highlight a car or motorcycle on the phone to see its portrait on the left of the HUD. The card stays in place as you move the camera. Phone controls and vehicle names stay visible.

[**Download Garage Lens 0.4.1**](https://github.com/GreyTheImp/Garage-Lens/releases/download/v0.4.1/Garage-Lens-0.4.1.zip) · [Release notes](https://github.com/GreyTheImp/Garage-Lens/releases/tag/v0.4.1)

![Elegy Venturas BLVD selected in Scooter Bros with the Garage Lens preview on the left](docs/elegy-venturas-in-game.jpg)

*In-game screenshot on VODKA. The performance overlay was removed from the upper-left corner.*

## Install

Garage Lens is one VISE package. It requires a VISE build whose `vise-bundle.json` lists `packages` under `features`. VISE 0.5.0 as published does not declare that feature, so it will not load this package.

1. Close the game and runner.
2. Download and extract `Garage-Lens-0.4.1.zip`. The ZIP root is the `garage_lens` folder.
3. Copy `garage_lens` into the `packages` folder beside the executable that runs the game:

   ```text
   <runner bin>\
     packages\
       garage_lens\
         vise.mod.json
         plugins\GarageLens.asi
         scripts\main.luau
         data\GarageLens.ini
         data\aliases.txt
         data\models.txt
         data\variants.txt
         data\studio.png
         data\portraits\*.png
   ```

4. Launch the game in borderless windowed mode, open Scooter Bros and highlight a vehicle. Press **Ctrl + Shift + L** to toggle previews for this session.

No files are written outside `packages\garage_lens`.

## Portraits and controls

![Studio previews of the Elegy Venturas BLVD and Mer-Can Blast](docs/studio.png)

- **194 Studio portraits** are included. They are AI-generated from visual references. Wheels, paint, badges and other details can vary. Most special variants share the base model portrait.
- **281 catalog models** are listed in total. Availability in Scooter Bros is unconfirmed for the other 87. The release ZIP does not include the optional downloader. From a source checkout, build `Get_Images.exe` with `source\build-images.cmd`, run it beside `images.tsv`, then copy the generated `packages\garage_lens\data\images` folder into the installed package. Each PC downloads those pictures separately. Keep the cache out of shared archives.
- **Custom names** go in `packages\garage_lens\data\aliases.txt`. For example, add `Laguna=comet7` for a Comet S2 named Laguna. Find model IDs in `models.txt`.
- **Position and size** are controlled by `LeftPercent`, `TopPercent` and `WidthPercent` in `packages\garage_lens\data\GarageLens.ini`. Restart the game after editing settings.

Garage Lens uses local Windows OCR and outline matching on a region of the visible game window. It keeps frames and text in memory. It sends neither to a server. The companion script reports phone state and input events through VISE. The previous portrait can remain visible for up to 6.5 seconds during a loss of recognition. HDR, window occlusion, scaling and ambiguous text can affect matching. See [troubleshooting and image credits](README.txt).

## Update and uninstall

To **update**, close the game and replace `packages\garage_lens` with the folder from the new ZIP. Keep `data\GarageLens.ini`, `data\aliases.txt` and `data\images`.

To **uninstall**, close the game and delete `packages\garage_lens`. Keep `data\images` if you want to reuse the cache.

## Build and release

Use Visual Studio 2022 Build Tools with x64 C++20, Windows SDK 10.0.26100 and .NET Framework 4.8. From a PowerShell prompt in the repository root, run

```powershell
.\source\build.cmd
.\release.ps1
```

`release.ps1` builds `packages\garage_lens\plugins\GarageLens.asi` through `source\build.cmd`, then writes `dist\Garage-Lens-0.4.1.zip`. The ZIP root is `garage_lens\` and contains `vise.mod.json`, `plugins\GarageLens.asi`, `scripts\main.luau`, five data files and 194 portraits. `data\images` is excluded.

For the optional catalog checker, run `.\source\build-images.cmd`, then `.\source\build.cmd test`. See [README.txt](README.txt) for details.

## Credits

Thanks to [VISE](https://github.com/letilav0/VISE/tree/v0.5.0) for the SDK and package conventions, [GTA VI Explorer](https://six.mics.dev/vehicles) and [Leonida Hub](https://leonidahub.org/en/gallery/90-annis-venturas-blvd-elegy-gta-plus) for vehicle references.

Independent community project. GTA VI and its trademarks belong to their respective owners. No affiliation with Rockstar Games or Take-Two. See the [code license](LICENSE.txt), [VISE license](source/VISE-LICENSE.txt) and [full credits](README.txt). Third-party pictures are excluded from the code license.
