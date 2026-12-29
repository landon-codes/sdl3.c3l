module sdl3::ttf;

extern fn bool init() @cname("TTF_Init");
extern fn void quit() @cname("TTF_Quit");