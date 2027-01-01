module sdl3;

constset InitFlags : inline CUInt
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

extern fn bool init(CUInt flags) @cname("SDL_Init");
extern fn bool init_subsystem(CUInt flags) @cname("SDL_InitSubSystem");
extern fn bool was_initialized(CUInt flags) @cname("SDL_WasInit");
extern fn void quit() @cname("SDL_Quit");
extern fn void quit_subsystem(CUInt flags) @cname("SDL_QuitSubSystem");

extern fn ZString get_error() @cname("SDL_GetError");
extern fn bool delay(uint miliseconds) @cname("SDL_Delay");

extern fn ulong get_ticks() @cname("SDL_GetTicks");
extern fn ulong get_ticks_nanoseconds() @cname("SDL_GetTicksNS");