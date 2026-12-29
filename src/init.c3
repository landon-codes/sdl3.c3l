module sdl3;

constset InitFlags : CUInt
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

union Event
{
	EventType type;
	CommonEvent common;
	KeyboardEvent key;
	char[128] padding; // Keeps C ABI compatibility
}

extern fn bool init(CUInt flags) @cname("SDL_Init");
extern fn bool init_subsystem(CUInt flags) @cname("SDL_InitSubSystem");
extern fn bool was_initialized(CUInt flags) @cname("SDL_WasInit");
extern fn void quit() @cname("SDL_Quit");
extern fn void quit_subsystem(CUInt flags) @cname("SDL_QuitSubSystem");

extern fn ZString get_error() @cname("SDL_GetError");
extern fn bool delay(uint miliseconds) @cname("SDL_Delay");

extern fn bool poll_event(Event* event) @cname("SDL_PollEvent");
extern fn bool wait_event(Event* event) @cname("SDL_WaitEvent");
extern fn bool push_event(Event* event) @cname("SDL_PushEvent");