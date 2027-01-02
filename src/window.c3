module sdl3;

alias WindowID = uint;
typedef Window = void*;

bitstruct WindowFlags : ulong
{
	bool fullscreen : 0; // 0x0000000000000001
	bool opengl : 1; // 0x0000000000000002
	bool occluded : 2; // 0x0000000000000004
	bool hidden : 3; // 0x0000000000000008
	bool borderless : 4; // 0x0000000000000010
	bool resizable : 5; // 0x0000000000000020
	bool minimized : 6; // 0x0000000000000040
	bool maximized : 7; // 0x0000000000000080
	bool mouse_grabbed : 8; // 0x0000000000000100
	bool input_focus : 9; // 0x0000000000000200
	bool mouse_focus : 10; // 0x0000000000000400
	bool external : 11; // 0x0000000000000800
	bool modal : 12; // 0x0000000000001000
	bool high_pixel_density : 13; // 0x0000000000002000
	bool mouse_capture : 14; // 0x0000000000004000
	bool mouse_relative_mode : 15; // 0x0000000000008000
	bool always_on_top : 16; // 0x0000000000010000
	bool utility : 17; // 0x0000000000020000
	bool tooltip : 18; // 0x0000000000040000
	bool popup_menu : 19; // 0x0000000000080000
	bool keyboard_grabbed : 20; // 0x0000000000100000
	bool fill_document : 21; // 0x0000000000200000
	bool mouse_passthrough : 22; // 0x0000000000400000
	// Note: Bits 23–27 are currently unused in SDL3
	bool vulkan : 28; // 0x0000000010000000
	bool metal : 29; // 0x0000000020000000
	bool transparent : 30; // 0x0000000040000000
	bool not_focusable : 31; // 0x0000000080000000
}

extern fn Window create_window(char* title, int width, int height, WindowFlags flags) @cname("SDL_CreateWindow");
extern fn void destroy_window(Window window) @cname("SDL_DestroyWindow");

extern fn bool set_window_icon(Window window, Surface* surface) @cname("SDL_SetWindowIcon");

extern fn Surface* get_window_surface(Window window) @cname("SDL_GetWindowSurface");
extern fn bool update_window_surface(Window window) @cname("SDL_UpdateWindowSurface");