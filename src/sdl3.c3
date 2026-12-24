module sdl3;

typedef Window = void*;
typedef Renderer = void*;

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
extern fn Renderer create_renderer(Window window, char* name) @cname("SDL_CreateRenderer");
extern fn void destroy_window(Window window) @cname("SDL_DestroyWindow");
extern fn void destroy_renderer(Renderer renderer) @cname("SDL_DestroyRenderer");

extern fn bool set_render_draw_color(
	Renderer renderer,
	uint r,
	uint g,
	uint b,
	uint alpha
) @cname("SDL_SetRenderDrawColor");
extern fn bool render_present(Renderer renderer) @cname("SDL_RenderPresent");
extern fn bool render_clear(Renderer renderer) @cname("SDL_RenderClear");

extern fn ZString get_error() @cname("SDL_GetError");
extern fn bool delay(uint miliseconds) @cname("SDL_Delay");

constset InitFlags : uint
{
	AUDIO    = 0x00000010,
	VIDEO    = 0x00000020,
	JOYSTICK = 0x00000200,
	HAPTIC   = 0x00001000,
	GAMEPAD  = 0x00002000,
	EVENTS   = 0x00004000,
	SENSOR   = 0x00008000,
	CAMERA   = 0x00010000,
}

extern fn bool init(InitFlags flags) @cname("SDL_Init");
extern fn bool init_subsystem(InitFlags flags) @cname("SDL_InitSubSystem");
extern fn bool was_initialized(InitFlags flags) @cname("SDL_WasInit");
extern fn void quit() @cname("SDL_Quit");
extern fn void quit_subsystem(InitFlags flags) @cname("SDL_QuitSubSystem");

constdef EventType : uint
{
	QUIT         = 0x100,
	WINDOW_SHOWN = 0x202,
	KEY_DOWN     = 0x300,
	KEY_UP       = 0x301,
	MOUSE_MOTION = 0x400,
	MOUSE_DOWN   = 0x401,
	USER         = 0x8000,
}

struct CommonEvent
{
	EventType type;
	uint reserved;
	ulong timestamp; // In nanoseconds
}

struct KeyboardEvent
{
	EventType type;
	uint reserved;
	ulong timestamp;
	uint window_id;
	uint which;
	uint scancode;
	uint key;
	ushort mod;
	ushort raw;
	bool down;
	bool repeat;
}

union Event
{
	EventType type;
	CommonEvent common;
	KeyboardEvent key;
	char[128] padding; // Keeps C ABI compatibility
}

extern fn bool poll_event(Event* event) @cname("SDL_PollEvent");
extern fn bool wait_event(Event* event) @cname("SDL_WaitEvent");
extern fn bool push_event(Event* event) @cname("SDL_PushEvent");