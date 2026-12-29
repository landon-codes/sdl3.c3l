module sdl3::mixer;

typedef Mixer = void*;

extern fn bool init() @cname("MIX_Init");
extern fn void quit() @cname("MIX_Quit");