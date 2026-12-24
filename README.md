# Jellyfin Themes

Themes for Jellyfin that are one CSS file each, for anyone who doesn't want plugins or files loaded from other servers.

## Lamphouse

A dark room lit by your own artwork. The page takes its color from what you're watching, posters glow when you point at them, and one lamp color marks everything that's selected, playing or in progress.

| Dark | Light |
| --- | --- |
| ![Home page, dark](screenshots/dark_home.jpg) | ![Home page, light](screenshots/light_home.jpg) |
| ![Movie page, dark](screenshots/dark_details.jpg) | ![Movie page, light](screenshots/light_details.jpg) |
| ![Season page, dark](screenshots/dark_season.jpg) | ![Season page, light](screenshots/light_season.jpg) |
| ![Library with one poster glowing, dark](screenshots/dark_library.jpg) | ![Library with one poster glowing, light](screenshots/light_library.jpg) |
| ![Sign-in page, dark](screenshots/dark_sign_in.jpg) | ![Sign-in page, light](screenshots/light_sign_in.jpg) |

The titles and artwork in the screenshots are made up. The four library covers come with the theme, see [Library covers](#library-covers).

* [Themes/lamphouse_dark.css](Themes/lamphouse_dark.css)
* [Themes/lamphouse_light.css](Themes/lamphouse_light.css)

## What you need

* Jellyfin 12. The page layout is different in older versions, so the theme won't fit them.
* An admin account, to set it for everyone. You can also set it for just yourself.
* A browser from 2024 or newer

## Install for everyone

1. Open the theme file you want from the list above and click "Copy raw file".
2. In Jellyfin, go to Dashboard > Branding.
3. Paste it into "Custom CSS code". THIS REPLACES WHAT'S THERE, so copy your old CSS somewhere first if you have any.
4. Click Save.
5. Reload the page.

Now everyone who opens Jellyfin in a browser gets Lamphouse. In your user settings, leave Display > Theme on Dark for either version, since that's what I built on.

## Install for one user

I use the dark version on the whole server, so in my case this is how one person gets the light one. It's saved in that browser only.

1. Copy the theme file, same as above.
2. Click your user icon, then Settings > Display.
3. Turn on "Disable server-provided custom CSS code", since two themes at once will fight.
4. Paste the theme into "Custom CSS code".
5. Click Save, then reload the page.

## Library covers

The `Art` folder has covers for the My Media row on the home page. They have no words on them, since the theme puts your library's own name on top.

| Movies | Music |
| --- | --- |
| ![Film strips lit from behind](Art/movies.jpg) | ![A needle on a record](Art/music.jpg) |

| Playlists | TV Shows |
| --- | --- |
| ![A shelf of colored sleeves with one pulled out](Art/playlists.jpg) | ![A remote control in front of a TV](Art/tv_shows.jpg) |

You need an admin account to change a cover.

1. Download the picture you want from the [Art](Art) folder.
2. On the home page, point at the library, click the three dots and pick "Edit images".
3. Click the + button next to "Images".
4. Drop the picture in, leave "Image type" on Primary, and click Upload.

You can use your own pictures too. 1920x1080 works well. Pick ones without words on them, or you'll see the name twice. The covers Jellyfin makes by itself have the name printed on them, so those show it twice until you swap them.

## Change the lamp color

Near the top of the CSS there's this line:

```css
--lamp-rgb: var(--xenon);
```

Change `--xenon` to one of these:

| Name | Dark version | Light version |
| --- | --- | --- |
| `--xenon` | cool white | near black |
| `--tungsten` | warm amber | burnt orange |
| `--mercury` | pale green | deep green |
| `--neon` | orange red | brick red |

You can also put in your own red, green and blue numbers, like `--lamp-rgb: 200 160 255;`.

## Settings that change how it looks

* Display > Details Banner: on by default. Turn it off and the poster lights the page instead.
* Display > Backdrops: off by default. Turn it on and library pages get lit too.
* Dashboard > Branding > "Enable the splash screen image": the picture fills the sign-in page, sharp and unshaded. You can upload your own there. With it off, the page is plain.

If the blur is slow on an old machine, find `--light-strength` near the top and set it to 0. That turns the page light off.

## Where it doesn't work

* Android TV, Roku, Swiftfin and other native apps. They draw their own screens and ignore custom CSS. Phone and desktop apps that show the web client do use it.
* The admin dashboard. Jellyfin doesn't load custom CSS there.
* Safari shows everything except the glow around posters on library pages.

## Editing it

Everything in `Themes` is put together from the files in `src`, so change those instead. There's one file per part of the screen.

1. Edit a file in `src/lamphouse`. Colors are in `palette_dark.css` and `palette_light.css`.
2. Rebuild both themes: `bash build.sh`
3. Paste the new file into Jellyfin.

## More

* [CHANGELOG.md](CHANGELOG.md): what changed in each update
* [maintenance.md](maintenance.md): what to check every couple of months

## License

MIT, for the theme and the covers in `Art`. The full text is in [LICENSE](LICENSE).

The heading font is the exception. It's Sofia Sans Extra Condensed, built into the CSS so nothing gets downloaded, and it stays under the SIL Open Font License. The full text is in [src/fonts/OFL.txt](src/fonts/OFL.txt).
