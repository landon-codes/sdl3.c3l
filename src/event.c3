module sdl3;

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

extern fn bool poll_event(Event* event) @cname("SDL_PollEvent");
extern fn bool wait_event(Event* event) @cname("SDL_WaitEvent");
extern fn bool push_event(Event* event) @cname("SDL_PushEvent");
