module sdl3;

typedef Renderer = void*;

// Char represents an unsigned, 8 bit integer.
struct Color
{
	char red;
	char green;
	char blue;
	char alpha;
}

extern fn Renderer create_renderer(Window window, char* name) @cname("SDL_CreateRenderer");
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

