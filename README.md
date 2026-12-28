# sdl3.c3l

> **Status: Early Work-in-Progress**
> This repository is brand new and currently covers only a small fraction of SDL3.
> Expect frequent updates and occasional breaking changes as the bindings take shape.

This is a repository containing SDL bindings for the [C3 programming language](https://c3-lang.org). 

## Compatibility
* **SDL Version:** SDL 3.x
* **C3 Compiler:** `c3c` 0.8.x
* **Tested Platforms:** Linux x64 (Windows/macOS untested--PRs welcome!)

*Note:* Currently, developers are expected to already have SDL installed on their system.

> Support may fluctuate, as C3 is also new-ish and has already had breaking changes to the C ABI system which may affect bindings in the future or lead to the necessity of significant refactoring.

## Prerequisites

This library currently links against a **system installed version of SDL3, SDL3_image, and SDL3_ttf**.
Please make sure you have the development libraries installed before building.

* **Linux:**
	* **Ubuntu / Debian:** `sudo apt install libsdl3-dev libsdl3-image-dev libsdl3-ttf`
	* **Fedora:** `sudo dnf install SDL3-devel SDL3_image-devel SDL3_ttf-devel`
	* **Arch:** `sudo pacman -S sdl3 sdl3_image sdl3_ttf`
* **macOS (HomeBrew):**
	```sh
	brew install sdl3 sdl3_image
	```
* **Windows:**
	1. Download the binaries from the official SDL github releases.
	2. Add the paths of the binaries to your project's `project.json` file under `"linker-search-paths"`.
	3. Copy `SDL3.dll`, `SDL3_image.dll`, and `SDl3_ttf.dll` into the same directory as your compiled executable when running.

I may potentially include the binaries for SDL in the future,
but for now in order to focus on development speed they will
remain a user-side dependency.

## Binding Progress
- [x] Project initialization
- [x] Window creation
- [x] Sprite rendering
- [x] Events and input devices
- [ ] Audio
- [ ] Text rendering

This roadmap is subject to change and features may be removed or added as necessary.

## What Works Right Now
```c3
// This program requires that two file `Scarf.png` and `Shali.png` are provided
// in a folder named `resources` in the PWD when running the application.

module test;
import std::io;
import std::os;
import sdl3;

alias sdl = module sdl3;

const ZString WINDOW_TITLE = "Test";
const uint WINDOW_WIDTH    = 800;
const uint WINDOW_HEIGHT   = 600;

struct Game
{
	Window window;
	Renderer renderer;
	Texture background;
	Event event;
	bool isRunning;
}

fn bool init_sdl(Game* game) @local
{
	if (!sdl::init(InitFlags.VIDEO))
	{
		io::eprintfn("SDL3 failed to initialize:%s", sdl::get_error());
		return false;
	}

	Window window = sdl::create_window(WINDOW_TITLE, WINDOW_WIDTH, WINDOW_HEIGHT, (WindowFlags)0);
	if (window == (Window)null)
	{
		io::eprintfn("SDL3 failed to create a window: %s", sdl::get_error());
		return false;
	}
	game.window = window;

	Renderer renderer = sdl::create_renderer(window, null);
	if (renderer == (Renderer)null)
	{
		io::eprintfn("SDL3 failed to create a renderer: %s", sdl::get_error());
		return false;
	}
	game.renderer = renderer;

	Surface icon = sdl::load_image("resources/Shali.png");
	if (icon == (Surface)null)
	{
		io::eprintfn("Error loading surface:\n%s", sdl::get_error());
		return false;
	}
	sdl::set_window_icon(game.window, icon);
	sdl::destroy_surface(icon);

	return true;
}

fn void game_free(Game* game) @local
{
	sdl::destroy_renderer(game.renderer);
	sdl::destroy_window(game.window);
	sdl::destroy_texture(game.background);
	sdl::quit();
	io::printn("\"game\" cleaned");
}

fn void game_events(Game* game) @local
{
	while (sdl::poll_event(&game.event))
	{
		switch (game.event.type)
		{
			case EventType.QUIT:
				game.isRunning = false;

			case EventType.KEY_DOWN:
				switch (game.event.key.scancode)
				{
					case ScanCode.ESCAPE:
						game.isRunning = false;
				}
		}
	}
}

fn void game_draw(Game* game) @local
{
	sdl::set_render_draw_color(game.renderer, 255, 255, 255, 255);
	sdl::render_clear(game.renderer);

	sdl::render_texture(game.renderer, game.background, null, null);

	sdl::render_present(game.renderer);
}

fn void game_run(Game* game) @local
{
	while (game.isRunning)
	{
		game_events(game);
		game_draw(game);
		sdl::delay(16);
	}
}

fn bool game_new(Game* game) @local
{
	if (!init_sdl(game)) return false;

	if (!game_load_media(game)) return false;

	game.isRunning = true;
	return true;
}

fn bool game_load_media(Game* game)
{
	game.background = sdl::load_texture(game.renderer, "resources/Scarf.png");
	if (game.background == (Texture)null)
	{
		io::eprintfn("Error loading texture:\n%s", sdl::get_error());
		return false;
	}
	sdl::set_texture_scale_mode(game.background, ScaleMode.PIXEL_ART);

	return true;
}

fn int main(String[] args)
{
	Game game;

	if (game_new(&game)) game_run(&game);

	game_free(&game);
	return 0;
}
```
This program initializes a basic SDL project and handles potential errors, then sets a surface to the
the icon. Next, the game renders another texture and begins to wait for either the window to be closed
by GUI operations or by pressing `escape`.

> The sprites necessary are present in the `resources` folder.
> Make sure this folder is in the PWD when running the application.

## Contributions
Contributions are welcome, but not expected! If you would like to help expand coverage or cross-platform support:
1. **Follow existing conventions:** Keep function names in `snake_case`, remove `SDL_` prefixes inside the `sdl3` module.
2. **Pick an unchecked achievement** Feel free to open a PR for unimplemented achievements or make small improvements to already existing bindings.
3. **Platform testing:** If you get this working on other operating systems/platforms, PRs updating `manifest.json` are very much appreciated.

## License
These bindings are released under the MIT license.
SDL respectively is released under the Zlib license.
