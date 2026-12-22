# courage-terminal

Courage the Cowardly Dog, nervously typing in pixel art behind your terminal, with a colour palette to match.

- **Animated background:** kitty only. The frames play behind your text.
- **Colours:** kitty, plus any terminal running fish (foot, alacritty...).

## Install

Needs kitty 0.51 or newer (older versions are untested), `curl` and ImageMagick 7.

```sh
git clone https://github.com/rauljimm/courage-terminal
cd courage-terminal
./install.sh
```

Then close every kitty window and open a new one.

The installer downloads the GIF, pixelates it into `~/.config/kitty/courage/`, and adds one `include` line to `kitty.conf` (a backup is saved as `kitty.conf.before-courage`). If you use fish, it also adds `conf.d/courage.fish`.

## Tweak

Edit `courage.conf` and run `./install.sh` again.

- Picture too bright or too dark: `background_tint` (higher is darker).
- Chunkier or finer pixels: change both `125`s in `install.sh`.

## Uninstall

Remove `include courage/courage.conf` from `~/.config/kitty/kitty.conf`, then:

```sh
rm -r ~/.config/kitty/courage
rm -f ~/.config/fish/conf.d/courage.fish
```

## Credits

Courage the Cowardly Dog belongs to Cartoon Network. The GIF is watermarked "ramenjesus". It is downloaded at install time and is not included here. This is an unofficial fan project.
