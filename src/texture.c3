module sdl3;

constdef PixelFormat : CInt
{
	UNKNOWN   = 0,
	INDEX1LSB = 0x11100100,
	INDEX1MSB = 0x11200100,
	INDEX2LSB = 0x1c100200,
	INDEX2MSB = 0x1c200200,
	INDEX4LSB = 0x12100400,
	INDEX4MSB = 0x12200400,
	INDEX8    = 0x13000801,

	RGB332   = 0x14110801,
	XRGB4444 = 0x15120c02,
	XBGR4444 = 0x15520c02,
	XRGB1555 = 0x15130f02,
	XBGR1555 = 0x15530f02,
	ARGB4444 = 0x15321002,
	RGBA4444 = 0x15421002,
	ABGR4444 = 0x15721002,
	BGRA4444 = 0x15821002,
	ARGB1555 = 0x15331002,
	RGBA5551 = 0x15441002,
	ABGR1555 = 0x15731002,
	BGRA5551 = 0x15841002,
	RGB565   = 0x15151002,
	BGR565   = 0x15551002,

	RGB24       = 0x17101803,
	BGR24       = 0x17401803,
	XRGB8888    = 0x16161804,
	RGBX8888    = 0x16261804,
	XBGR8888    = 0x16561804,
	BGRX8888    = 0x16661804,
	ARGB8888    = 0x16362004,
	RGBA8888    = 0x16462004,
	ABGR8888    = 0x16762004,
	BGRA8888    = 0x16862004,
	XRGB2101010 = 0x16172004,
	XBGR2101010 = 0x16572004,
	ARGB2101010 = 0x16372004,
	ABGR2101010 = 0x16772004,

	RGB48         = 0x18103006,
	BGR48         = 0x18403006,
	RGBA64        = 0x18204008,
	ARGB64        = 0x18304008,
	BGRA64        = 0x18504008,
	ABGR64        = 0x18604008,
	RGB48_FLOAT   = 0x1a103006,
	BGR48_FLOAT   = 0x1a403006,
	RGBA64_FLOAT  = 0x1a204008,
	ARGB64_FLOAT  = 0x1a304008,
	BGRA64_FLOAT  = 0x1a504008,
	ABGR64_FLOAT  = 0x1a604008,
	RGB96_FLOAT   = 0x1b10600c,
	BGR96_FLOAT   = 0x1b40600c,
	RGBA128_FLOAT = 0x1b208010,
	ARGB128_FLOAT = 0x1b308010,
	BGRA128_FLOAT = 0x1b508010,
	ABGR128_FLOAT = 0x1b608010,

	YV12         = 0x32315659,
	IYUV         = 0x56555949,
	YUY2         = 0x32595559,
	UYVY         = 0x59565955,
	YVYU         = 0x55595659,
	NV12         = 0x3231564e,
	NV21         = 0x3132564e,
	I444         = 0x34343449,
	P010         = 0x30313050,
	I0FL         = 0x4c463049,
	I4FL         = 0x4c463449,
	EXTERNAL_OES = 0x2053454f,
	MJPG         = 0x47504a4d,

	// Byte-array aliases for the current target's endianness.
	RGBA32 = env::BIG_ENDIAN ? RGBA8888 : ABGR8888,
	ARGB32 = env::BIG_ENDIAN ? ARGB8888 : BGRA8888,
	BGRA32 = env::BIG_ENDIAN ? BGRA8888 : ARGB8888,
	ABGR32 = env::BIG_ENDIAN ? ABGR8888 : RGBA8888,
	RGBX32 = env::BIG_ENDIAN ? RGBX8888 : XBGR8888,
	XRGB32 = env::BIG_ENDIAN ? XRGB8888 : BGRX8888,
	BGRX32 = env::BIG_ENDIAN ? BGRX8888 : XRGB8888,
	XBGR32 = env::BIG_ENDIAN ? XBGR8888 : RGBX8888,
}

constdef ScaleMode : CInt
{
	INVALID   = -1,
	NEAREST   =  0,
	LINEAR    =  1,
	PIXEL_ART =  2
}

struct Texture
{
	PixelFormat format;
	CInt width;
	CInt height;
	CInt refCount;
}

extern fn bool set_default_texture_scale_mode(
	Renderer renderer,
	ScaleMode mode
) @cname("SDL_SetDefaultTextureScaleMode");
extern fn bool set_texture_scale_mode(Texture* texture, ScaleMode scaleMode) @cname("SDL_SetTextureScaleMode");

extern fn Texture* load_texture(Renderer renderer, ZString filePath) @cname("IMG_LoadTexture");
extern fn Texture* create_texture_from_surface(
	Renderer renderer,
	Surface* surface
) @cname("SDL_CreateTextureFromSurface");

extern fn void destroy_texture(Texture* texture) @cname("SDL_DestroyTexture");

extern fn bool render_texture(
	Renderer renderer,
	Texture* texture,
	FRect* sourceRect,
	FRect* destinationRect
) @cname("SDL_RenderTexture");

extern fn bool set_texture_color_mod(
	Texture* texture,
	char red,
	char green,
	char blue
) @cname("SDL_SetTextureColorMod");