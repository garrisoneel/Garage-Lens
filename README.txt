GARAGE LENS  /  0.4.1 beta
Scooter Bros   •   GTA VI 1.0.2.1   •   Windows x64   •   VISE package build
https://github.com/GreyTheImp/Garage-Lens/releases/tag/v0.4.1

Windows setup
Close the game and run Garage-Lens-Setup.exe from the release page.
Select the folder with the runner executable. Garage Lens installs as one
VISE package, packages\garage_lens. VISE must be a package-capable build:
vise-bundle.json must list "packages" under "features". The pinned 0.5.0
bundle downloaded by Install VISE does not, so setup reports
"VISE packages required" and does not install an inert package. Install a
package-capable VISE build, then choose Refresh and Install Garage Lens.
The installer keeps GarageLens.ini, aliases.txt and the local image cache.
Uninstall removes installed files from packages\garage_lens and keeps shared
VISE files. See README.md for removal details.

Highlight a vehicle in Scooter Bros. The preview stays in a fixed position
on the left side of the screen. Controls and the original name remain visible.
The catalog contains 281 model references. Paint and modifications are
representative. Identical models share a preview.

Changes in 0.4.1
• Includes 194 Studio portraits covering cars, motorcycles, pickups, vans
  and some service vehicles. The Blast and Venturas BLVD Elegy now
  have front three-quarter images. The 87 other entries require the optional
  catalog images. Scooter Bros availability is unconfirmed for those.
• A fixed HUD retains the last recognized model through camera motion,
  comparing the name shape and checking faint outlines. scripts\main.luau
  reports phone visibility and back/select presses through VISE events.
  When the phone remains open without a readable row, the previous card
  can stay on screen for up to 6.5 seconds. HoldMs applies without the
  script. Opening the phone alone never starts a card.
• The new low front three-quarter images are AI-generated from visual
  references. Details, paint, wheels and emblems may differ from the game.
  Variants still use the base model portrait except the Venturas BLVD.
• Upgrading from 0.3.2 or 0.4.0 with 281 cached images? Close the game,
  install a package-capable VISE build, copy the complete packages\garage_lens
  folder into the runner folder and keep your GarageLens.ini, aliases.txt and
  data\images. Remove the old flat plugins\GarageLens.asi, plugins\GarageLens
  and scripts\GarageLens.luau. Keep all other settings.
• A missing portrait falls back to the local image cache. Set UsePortraits=0
  under [Preview] in GarageLens.ini and restart to use the old images.
  If omitted, UsePortraits defaults to 1.

Changes in 0.3.1
• Fixed left offset increased from 4% to 15% of the game viewport.
• Separate image for the Elegy Venturas BLVD, recognized in either word order.
  The standard Elegy image is used if the special image is missing.

Since 0.3.0
• Fixed preview, dark background, pink and turquoise accents.
• 90 additional images and 201 special variants mapped to stock models.
  Some models may not be eligible for registration in Scooter Bros.
• The plugin tolerates short detection gaps and tries to recognize the
  shape of the name if Windows OCR fails. Fast scrolling can briefly show
  the previous model. Set LeftPercent, TopPercent and WidthPercent in
  GarageLens.ini to adjust the panel. HoldMs controls missed-read tolerance.
  Restart after editing. When upgrading, keep your custom aliases.txt.

Manual installation
1. Extract the entire ZIP to a writable folder.
2. Optional for the 194 Studio portraits. For the full catalog, run Get_Images.exe beside images.tsv. It fetches the thumbnails from
   GTA VI Explorer and Leonida Hub, verifies their SHA-256 digests and converts them to PNG.
   Wait for “281 ready, 0 failed”. Run again to resume an interrupted download.
   The downloader needs .NET Framework 4.8 and the Windows WebP codec.
   It writes the cache to packages\garage_lens\data\images.
3. Close the game. Copy the whole packages\garage_lens folder into the
   runner's packages folder. Do not split it into plugins\ and scripts\.
   Check packages\garage_lens\vise.mod.json,
   packages\garage_lens\plugins\GarageLens.asi,
   packages\garage_lens\scripts\main.luau,
   packages\garage_lens\data\studio.png,
   packages\garage_lens\data\portraits\comet7.png and, if downloaded,
   packages\garage_lens\data\images\comet7.png.
4. Use a package-capable VISE build with enable_overlay = true in vise.ini.
   Its vise-bundle.json must list "packages" under "features". Run the game
   in borderless windowed mode and select a vehicle in Scooter Bros.
   Ctrl + Shift + L toggles previews for this session.

Custom names can be mapped in packages\garage_lens\data\aliases.txt using
Laguna=comet7, for example. See models.txt for IDs. Restart after editing.
To uninstall, close the game and remove the packages\garage_lens folder only.

While active with the game in front, the plugin samples a region of the
visible game window to locate the selection outline. Windows OCR reads
the name strip locally. No frames or OCR text are saved or transmitted.
The optional catalog downloader and VISE download use the network. No save or game archive edits.
Look for “Garage Lens: Windows OCR ready” in vise.log. Install a Windows
OCR language if missing. Occlusion, HDR, exclusive fullscreen, scaling,
renamed vehicles and ambiguous text can cause missed or wrong matches.
ScanMs in GarageLens.ini adjusts the search interval. Absent files are
skipped. A changed upstream file will fail checksum verification.
Beta tested offline on seven screenshots and with a mock VISE host.
In-game behavior has not yet been confirmed. Share the original archive
without your image cache. Third-party images are not licensed by this code.

SOURCES AND CREDITS
Studio background and 194 AI-generated portraits created for Garage Lens.
Additional visual references for selected vehicles, not bundled
https://gta-6-cars.wiki/gallery
https://gtawiki.app/vehicles/western-cliffhanger
https://gtasixhub.com/wiki/vehicles/bison-3800
Original references and fallback images downloaded by Get_Images.exe
Vehicle thumbnails rendered from the game's 3D models by GTA VI Explorer
(Mic Scripts). Visit https://six.mics.dev/vehicles and https://six.mics.dev/about
Venturas BLVD Elegy promotional photo by Rockstar Games via Leonida Hub
https://leonidahub.org/en/gallery/90-annis-venturas-blvd-elegy-gta-plus
Registration and delivery references for this release
https://gtadb.io/gta-6/vehicles/blast
https://gta6-japan.com/en/vehicles/mer-can-blast/
https://gta6-japan.com/en/vehicles/jobuilt-mb2-10/
https://gta6eggs.com/guides/cars-and-garages
Individual links and digests are in images.tsv.
Special vehicle names and corresponding models from GTA VI Explorer
https://six.mics.dev/vehicle-mods
VISE SDK, bridge declarations and vehicle identifiers by letilav0 and
contributors, MIT. https://github.com/letilav0/VISE/tree/v0.5.0
Reference screens for offline testing, not included
https://allthings.how/gta-6-scooter-bros-app/
Independent community project. GTA VI belongs to Rockstar Games.
No affiliation with Rockstar Games, Take-Two, VISE or Mic Scripts.

BUILD
Use Visual Studio 2022 Build Tools x64, C++20, Windows SDK 10.0.26100
and .NET Framework 4.8. Run source\build.cmd and source\build-images.cmd.
Run source\build.cmd test to compile the offline checker. Invoke test.exe
from source with the PNG folder as the first argument. Optional additional
arguments are 1600 x 900 BMP phone screenshots. The test writes sample
panels to the current directory. See LICENSE.txt and source\VISE-LICENSE.txt.
