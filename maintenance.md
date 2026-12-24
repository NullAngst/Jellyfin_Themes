# Maintenance

How to check the themes every couple of months.

Last checked: not yet

## What can go stale

* The class names in `src/lamphouse`. They belong to Jellyfin's web client, and an update can rename them. When that happens, that part of the page goes back to looking stock.
* The `--jf-palette` names in `src/lamphouse/jellyfin_variables.css`. If Jellyfin renames those, buttons and menus lose the theme's colors.
* The title text on buttons. The names next to the icons on a movie page come from it, so if Jellyfin drops it the buttons only show icons.
* The checkout version in `.github/workflows/check.yml`. If GitHub retires it, the check stops running.

## Every couple of months

1. Update Jellyfin to the latest version.
2. Open the home page. The library covers in My Media should be sharp with the name on top. Scroll the Continue Watching row, and the color behind it should follow the first poster.
3. Open a library, point at a poster, and open the filter menu. The poster should glow and the rest should dim.
4. Open a movie, a season and an album. Compare them to the pictures in `screenshots`.
5. Play a video and move the mouse. The controls should be in a rounded bar at the bottom.
6. Play a song. The bar at the bottom should float above the page.
7. Sign out and look at the sign-in page. If the splash screen image is on, it should fill the page and be sharp.
8. Do steps 2 to 4 again on a phone.
9. Check that the themes match the source: `bash build.sh -c`. It should print "matches src" twice.
10. Change the "Last checked" date at the top.

## If something is wrong

* One part of a page looks stock: right click it, pick Inspect, and find its new class name. Then change it in the file for that part of the screen. The files are named for what they cover, like `video_player.css`.
* Everything looks stock: check that the CSS is still in Dashboard > Branding, and that "Disable server-provided custom CSS code" is off in your Display settings.
* The home page scrolls sideways into empty space: the light in `page_light.css` got wider than the row. Lower the `105vw` there.
* "Themes/lamphouse_dark.css is out of date": somebody edited `Themes` directly, or forgot to rebuild. Run `bash build.sh`. IT OVERWRITES WHAT'S IN `Themes`, so move any edits you want to keep into `src` first.

## When you change something

1. Rebuild: `bash build.sh`
2. Paste the new file into Jellyfin and look at the page you changed, in both versions.
3. Take a new screenshot if the page looks different.
4. Add an entry to `CHANGELOG.md`.
