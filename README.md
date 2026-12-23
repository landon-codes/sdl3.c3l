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

This library currently links against a **system installed version of SDL3 and SDL3_image**.
Please make sure you have the development libraries installed before building.

* **Linux:**
	* **Ubuntu / Debian:** `sudo apt install libsdl3-dev libsdl3-image-dev`
	* **Fedora:** `sudo dnf install SDL3-devel SDL3_image-devel`
	* **Arch:** `sudo pacman -S sdl3 sdl3_image`
* **macOS (HomeBrew):**
	```sh
	brew install sdl3 sdl3_image
	```
* **Windows:**
	1. Download the binaries from the official SDL github releases.
	2. Add the paths of the binaries to your project's `project.json` file under `"linker-search-paths"`.
	3. Copy `SDL3.dll` and `SDL3_image.dll` into the same directory as your compiled executable when running.

I may potentially include the binaries for SDL in the future,
but for now in order to focus on development speed they will
remain a user-side dependency.

## Binding Progress
- [x] Project initialization
- [ ] Window creation
- [ ] Sprite rendering
- [ ] Events and input devices
- [ ] Audio
- [ ] Text rendering

This roadmap is subject to change and features may be removed or added as necessary.

## What Works Right Now
```c3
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

	return true;
}

fn void game_free(Game* game) @local
{
	sdl::destroy_renderer(game.renderer);
	sdl::destroy_window(game.window);
	sdl::quit();
}

fn int main(String[] args)
{
	Game game;

	if (init_sdl(&game))
	{
		//
	}

	sdl::delay(5000);

	game_free(&game);

	return 0;
}
```
This program initializes a basic SDL project and handles potential errors, then exits.
Window rendering is the next planned feature.

## Contributions
Contributions are welcome, but not expected! If you would like to help expand coverage or cross-platform support:
1. **Follow existing conventions:** Keep function names in `snake_case`, remove `SDL_` prefixes inside the `sdl3` module.
2. **Pick an unchecked achievement** Feel free to open a PR for unimplemented achievements or make small improvements to already existing bindings.
3. **Platform testing:** If you get this working on other operating systems/platforms, PRs updating `manifest.json` are very much appreciated.

## License
These bindings are released under the MIT license.
SDL respectively is released under the Zlib license.
