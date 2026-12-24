# Changelog

Format: [Better Changelogs](https://github.com/NullAngst/Better_Changelogs)

## 2026.12.24 - Sign-in page shows your wallpaper

* Changed the sign-in page to show the splash screen image sharp, with no blur over it.
* Removed the spotlight from the sign-in page.
* Fixed the User field, and other required fields, losing their outline when you click away.

Why: The blur hid custom wallpapers, and the spotlight covered what was left.

## 2026.12.24 - Lamphouse, dark and light

* Added Lamphouse Dark and Lamphouse Light, for Jellyfin 12.
* Added four lamp colors to each: xenon, tungsten, mercury and neon.
* Added `build.sh`, which puts the themes together from the files in `src`.
* Added a check on GitHub that fails if `Themes` doesn't match `src`, or if a theme loads anything from another server.
* Added the MIT license. The heading font keeps its own, the SIL Open Font License.
* Added install steps, screenshots and a maintenance guide.

Why: I wanted a theme that looks like a theater and doesn't depend on a plugin or somebody else's server.
