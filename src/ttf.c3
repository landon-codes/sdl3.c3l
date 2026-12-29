module sdl3::ttf;

typedef Font = void*;

extern fn bool init() @cname("TTF_Init");
extern fn void quit() @cname("TTF_Quit");
extern fn Font open_font(ZString file, float point_size) @cname("TTF_OpenFont");
extern fn void close_font(Font font) @cname("TTF_CloseFont");
extern fn Surface* render_text_blended(
	Font font,
	ZString text,
	CInt length,
	Color foregroundColor
) @cname("TTF_RenderText_Blended");