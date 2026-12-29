# sdl3.c3l

This is a repository containing SDL bindings for the [C3 programming language](https://c3-lang.org). 

## Compatibility
* **SDL Version:** SDL 3.x
* **C3 Compiler:** `c3c` 0.8.x
* **Tested Platforms:** Linux x64 (Windows/macOS untested--PRs welcome!)

*Note:* Currently, developers are expected to already have SDL installed on their system.

## Prerequisites

This library currently links against a **system installed version of SDL3, SDL3_image, SDL3_ttf, and SDL3_mixer**.
Please make sure you have the development libraries installed before building.

I may potentially include the binaries for SDL in the future,
but for now in order to focus on development speed they will
remain a user-side dependency.

## Binding Progress
- [x] Project initialization
- [x] Window creation
- [x] Sprite rendering
- [x] Events and input devices
- [x] Audio
- [x] Text rendering

The major features are complete!
If there is anything that is missing, feel free to leave an issue or pull request!

## Example
```c3
module simple_test;
import std::io;
import sdl3;

alias sdl = module sdl3;

const PLAYER_VELOCITY = 5;

excuse FAILED_TO_INIT_SDL;
excuse FAILED_TO_GET_KEYBOARD;
excuse FAILED_TO_CREATE_SURFACE;
excuse FAILED_TO_CREATE_WINDOW;

fn void print_sdl_err(String message)
{
	io::eprintfn("%s\n%s", message, sdl::get_error());
}

struct Game
{
	Sprite player;
	Window window;
	Surface* windowSurface;
	Rect windowRect;
	Keyboard keyboard;
}
fn void? Game.init(&self)
{
	if (!sdl::init(InitFlags.VIDEO)) return FAILED_TO_INIT_SDL~;

	self.window = sdl::create_window("SDL C3 Example", 800, 800, (WindowFlags)0);
	if (self.window == (Window)null)
	{
		print_sdl_err("Failed to create a window:");
		return FAILED_TO_CREATE_WINDOW~;
	}

	self.windowSurface = sdl::get_window_surface(self.window);
	if (self.windowSurface == null)
	{
		print_sdl_err("Failed to create a surface:");
		return FAILED_TO_CREATE_SURFACE~;
	}

	self.windowRect = { .width = self.windowSurface.width, .height = self.windowSurface.height };

	Color playerColor = { .red = 100, .green = 200, .blue = 2, .alpha = 255 };
	self.player.init(30, 30, playerColor)!;

	self.keyboard = { sdl::get_keyboard_state(null) };
	if (self.keyboard.state == null)
	{
		print_sdl_err("Failed to get keyboard state:");
		return FAILED_TO_GET_KEYBOARD~;
	}
}
// Returns wether to continue or not
fn bool Game.update(&self)
{
	Event event;
	while (sdl::poll_event(&event))
	{
		switch (event.type)
		{
			case QUIT:
				return false;
		}
	}

	if (self.keyboard.key_pressed(ScanCode.UP))
	{
		self.player.rect.y -= PLAYER_VELOCITY;
	}
	if (self.keyboard.key_pressed(ScanCode.DOWN))
	{
		self.player.rect.y += PLAYER_VELOCITY;
	}

	if (self.keyboard.key_pressed(ScanCode.LEFT))
	{
		self.player.rect.x -= PLAYER_VELOCITY;
	}
	if (self.keyboard.key_pressed(ScanCode.RIGHT))
	{
		self.player.rect.x += PLAYER_VELOCITY;
	}

	if (self.keyboard.key_pressed(ScanCode.ESCAPE)) return false;

	return true;
}
fn void Game.draw(&self)
{
	sdl::clear_surface(self.windowSurface, 0, 0, 0, 255);

	self.player.draw(self.windowSurface, self.windowRect);

	sdl::update_window_surface(self.window);
}
fn void Game.free(&self)
{
	self.player.free();
	sdl::quit();
}

struct Sprite
{
	Surface* surface;
	Rect rect;
}
fn void? Sprite.init(&self, CInt width, CInt height, Color color)
{
	self.surface = sdl::create_surface(width, height, PixelFormat.RGBA32);
	if (self.surface == null) return FAILED_TO_CREATE_SURFACE~;

	sdl::clear_surface(self.surface, color.red, color.green, color.blue, color.alpha);

	self.rect = { .width = self.surface.width, .height = self.surface.height };
}
fn void Sprite.draw(&self, Surface* targetSurface, Rect targetRect)
{
	sdl::blit_surface(self.surface, null, targetSurface, &self.rect);
}
fn void Sprite.free(&self)
{
	sdl::destroy_surface(self.surface);
}

struct Keyboard
{
	bool* state;
}
fn bool Keyboard.key_pressed(&self, ScanCode key)
{
	return self.state[key];
}

fn void main(String[] args)
{
	Game game;
	game.init()!!;

	while (true)
	{
		if (!game.update()) break;
		game.draw();

		sdl::delay(16);
	}
}
```
This application is a simple no-resource program that creates a cube
which can be moved using the arrow keys. The application can be ended
using the escape key.

Since it is only one file, you don't need to initialize a project to test it.
You can just use the `c3c compile`, just make sure to include the file and
the bindings in the compilation command.

## Contributions
Contributions are welcome, but not expected! If you would like to help expand coverage or cross-platform support:
1. **Follow existing conventions:** Follow official naming conventions, remove `SDL_` prefixes inside the `sdl3` module. If a given binding is found in an SDL extension (like SDL_image or SDL_ttf), put the bindings in a submodule under `sdl3` with the name of the extension.
2. **Improve or add** Feel free to open a PR for unimplemented bindings or make small improvements to already existing bindings.
3. **Platform testing:** If you get this working on other operating systems/platforms, PRs updating `manifest.json` are very much appreciated.

## License
These bindings are released under the Zlib license.
SDL respectively is released under the Zlib license.
