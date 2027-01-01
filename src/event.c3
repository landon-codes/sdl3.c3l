module sdl3;

constdef EventType : inline uint
{
	QUIT              = 0x100,
	WINDOW_SHOWN      = 0x202,
	KEY_DOWN          = 0x300,
	KEY_UP            = 0x301,
	MOUSE_MOTION      = 0x400,
	MOUSE_BUTTON_DOWN = 0x401,
	MOUSE_BUTTON_UP   = 0x402,
	MOUSE_WHEEL       = 0x403,
	MOUSE_ADDED       = 0x404,
	MOUSE_REMOVED     = 0x405,
	USER              = 0x8000,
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
	MouseMotionEvent motion;
	MouseButtonEvent button;
	MouseWheelEvent wheel;
	MouseDeviceEvent mouse_device;
	char[128] padding; // Keeps C ABI compatibility
}

extern fn bool poll_event(Event* event) @cname("SDL_PollEvent");
extern fn bool wait_event(Event* event) @cname("SDL_WaitEvent");
extern fn bool push_event(Event* event) @cname("SDL_PushEvent");