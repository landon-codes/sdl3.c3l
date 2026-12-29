module sdl3;

bitstruct SurfaceFlags : CUInt
{
	bool preallocated : 0; // 0x00000001u
	bool lock_needed : 1; // 0x00000002u
	bool locked : 2; // 0x00000004u
	bool simd_aligned : 3; // 0x00000008u
}

struct Surface
{
	SurfaceFlags flags;
	PixelFormat format;
	CInt width;
	CInt height;
	CInt pitch;
	void* pixels;
	CInt refCount;
	void* reserved;
}

extern fn Surface* load_image(ZString filePath) @cname("IMG_Load"); // This does not use GPU accelerated rendering.
extern fn Surface* create_surface(CInt width, CInt height, PixelFormat format) @cname("SDL_CreateSurface");

extern fn bool clear_surface(
	Surface* surface,
	float red,
	float green,
	float blue,
	float alpha
) @cname("SDL_ClearSurface");

extern fn bool blit_surface(
	Surface* source,
	Rect* sourceRectangle,
	Surface* destination,
	Rect* destinationRect
) @cname("SDL_BlitSurface");

extern fn void destroy_surface(Surface* surface) @cname("SDL_DestroySurface");