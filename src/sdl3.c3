module sdl3;
import std::math::geometry::rectangle;

typedef Window = void*;
typedef Renderer = void*;

bitstruct WindowFlags : ulong
{
	bool fullscreen : 0; // 0x0000000000000001
	bool opengl : 1; // 0x0000000000000002
	bool occluded : 2; // 0x0000000000000004
	bool hidden : 3; // 0x0000000000000008
	bool borderless : 4; // 0x0000000000000010
	bool resizable : 5; // 0x0000000000000020
	bool minimized : 6; // 0x0000000000000040
	bool maximized : 7; // 0x0000000000000080
	bool mouse_grabbed : 8; // 0x0000000000000100
	bool input_focus : 9; // 0x0000000000000200
	bool mouse_focus : 10; // 0x0000000000000400
	bool external : 11; // 0x0000000000000800
	bool modal : 12; // 0x0000000000001000
	bool high_pixel_density : 13; // 0x0000000000002000
	bool mouse_capture : 14; // 0x0000000000004000
	bool mouse_relative_mode : 15; // 0x0000000000008000
	bool always_on_top : 16; // 0x0000000000010000
	bool utility : 17; // 0x0000000000020000
	bool tooltip : 18; // 0x0000000000040000
	bool popup_menu : 19; // 0x0000000000080000
	bool keyboard_grabbed : 20; // 0x0000000000100000
	bool fill_document : 21; // 0x0000000000200000
	bool mouse_passthrough : 22; // 0x0000000000400000
	// Note: Bits 23–27 are currently unused in SDL3
	bool vulkan : 28; // 0x0000000010000000
	bool metal : 29; // 0x0000000020000000
	bool transparent : 30; // 0x0000000040000000
	bool not_focusable : 31; // 0x0000000080000000
}

extern fn Window create_window(char* title, int width, int height, WindowFlags flags) @cname("SDL_CreateWindow");
extern fn Renderer create_renderer(Window window, char* name) @cname("SDL_CreateRenderer");
extern fn void destroy_window(Window window) @cname("SDL_DestroyWindow");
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

extern fn ZString get_error() @cname("SDL_GetError");
extern fn bool delay(uint miliseconds) @cname("SDL_Delay");

constset InitFlags : uint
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

extern fn bool init(InitFlags flags) @cname("SDL_Init");
extern fn bool init_subsystem(InitFlags flags) @cname("SDL_InitSubSystem");
extern fn bool was_initialized(InitFlags flags) @cname("SDL_WasInit");
extern fn void quit() @cname("SDL_Quit");
extern fn void quit_subsystem(InitFlags flags) @cname("SDL_QuitSubSystem");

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

constdef ScanCode : CInt
{
	UNKNOWN = 0,
	A       = 4,
	B       = 5,
	C       = 6,
	D       = 7,
	E       = 8,
	F       = 9,
	G       = 10,
	H       = 11,
	I       = 12,
	J       = 13,
	K       = 14,
	L       = 15,
	M       = 16,
	N       = 17,
	O       = 18,
	P       = 19,
	Q       = 20,
	R       = 21,
	S       = 22,
	T       = 23,
	U       = 24,
	V       = 25,
	W       = 26,
	X       = 27,
	Y       = 28,
	Z       = 29,

	ONE   = 30,
	TWO   = 31,
	THREE = 32,
	FOUR  = 33,
	FIVE  = 34,
	SIX   = 35,
	SEVEN = 36,
	EIGHT = 37,
	NINE  = 38,
	ZERO  = 39,

	RETURN    = 40,
	ESCAPE    = 41,
	BACKSPACE = 42,
	TAB       = 43,
	SPACE     = 44,

	MINUS         = 45,
	EQUALS        = 46,
	LEFT_BRACKET  = 47,
	RIGHT_BRACKET = 48,
	BACKSLASH     = 49,
	NON_US_HASH   = 50,
	SEMICOLON     = 51,
	APOSTROPHE    = 52,
	GRAVE         = 53, // ` or ~
	COMMA         = 54,
	PERIOD        = 55,
	SLASH         = 56,

	CAPS_LOCK = 57,

	F1  = 58,
	F2  = 59,
	F3  = 60,
	F4  = 61,
	F5  = 62,
	F6  = 63,
	F7  = 64,
	F8  = 65,
	F9  = 66,
	F10 = 67,
	F11 = 68,
	F12 = 60,

	PRINT_SCREEN = 70,
	PAGE_UP      = 75,
	DELETE       = 76,
	END          = 77,
	PAGE_DOWN    = 78,
	RIGHT        = 79,
	LEFT         = 80,
	DOWN         = 81,
	UP           = 82,

	NUM_LOCK_CLEAR = 83,

	KP_DIVIDE   = 84,
	KP_MULTIPLY = 85,
	KP_MINUS    = 86,
	KP_PLUS     = 87,
	KP_ENTER    = 88,
	KP_1        = 89,
	KP_2        = 90,
	KP_3        = 91,
	KP_4        = 92,
	KP_5        = 93,
	KP_6        = 94,
	KP_7        = 95,
	KP_8        = 96,
	KP_9        = 97,
	KP_0        = 98,
	KP_PERIOD   = 99,

	NON_US_BACKSLASH = 100,
	APPLICATION      = 101,
	POWER            = 102,
	KP_EQUALS        = 103,
	F13              = 104,
	F14              = 105,
	F15              = 106,
	F16              = 107,
	F17              = 108,
	F18              = 109,
	F19              = 110,
	F20              = 111,
	F21              = 112,
	F22              = 113,
	F23              = 114,
	F24              = 115,
	EXECUTE          = 116,
	HELP             = 117,
	MENU             = 118,
	SELECT           = 119,
	STOP             = 120,
	AGAIN            = 121,
	UNDO             = 122,
	CUT              = 123,
	COPY             = 124,
	PASTE            = 125,
	FIND             = 126,
	MUTE             = 127,
	VOLUME_UP        = 128,
	VOLUME_DOWN      = 129,
	/*
	There are some values included in comments
	in the SDL_ScanCode docs which are commented out.
	I will also include them in comments for awareness.
	But they are mostly obsolete characters anymore.

	LOCKING_CAPS_LOCK = 130,
	LOCKING_NUM_LOCK = 131,
	LOCKING_SCROLL_LOCK = 132,

	These values are not included in regular SDL3,
	but if you choose to build SDL3 from the
	source you can enable them. You can
	uncomment these values if they are needed.
	*/
	KP_COMMA         = 133,
	KP_EQUALS_AS400  = 134,

	INTERNATIONAL1 = 135,
	INTERNATIONAL2 = 136,
	INTERNATIONAL3 = 137, // Yen
	INTERNATIONAL4 = 138,
	INTERNATIONAL5 = 139,
	INTERNATIONAL6 = 140,
	INTERNATIONAL7 = 141,
	INTERNATIONAL8 = 142,
	INTERNATIONAL9 = 143,
	LANG1          = 144, // Hangul/English toggle
	LANG2          = 145, // Hanja conversion
	LANG3          = 146, // Katakana
	LANG4          = 147, // Hiragana
	LANG5          = 148, // Zenkaku/Hankaku
	LANG6          = 149, // Reserved
	LANG7          = 150, // Reserved
	LANG8          = 151, // Reserved
	LANG9          = 152, // Reserved

	ALT_ERASE   = 153,
	SYS_REQ     = 154,
	CANCEL      = 155,
	CLEAR       = 156,
	PRIOR       = 157,
	RETURN2     = 158,
	SEPARATOR   = 159,
	OUT         = 160,
	OPER        = 161,
	CLEAR_AGAIN = 162,
	CR_SEL      = 163,
	EX_SEL      = 164,
	FRONT       = 165,

	KP_00               = 176,
	KP_000              = 177,
	THOUSANDS_SEPARATOR = 178,
	DECIMAL_SEPARATOR   = 179,
	CURRENCY_UNIT       = 180,
	KP_LEFT_PAREN       = 182,
	KP_RIGHT_PAREN      = 183,
	KP_LEFT_BRACE       = 184,
	KP_RIGHT_BRACE      = 185,
	KP_TAB              = 186,
	KP_BACKSPACE        = 187,
	KP_A                = 188,
	KP_B                = 189,
	KP_C                = 190,
	KP_D                = 191,
	KP_E                = 192,
	KP_F                = 193,
	KP_XOR              = 194,
	KP_POWER            = 195,
	KP_PERCENT          = 196,
	KP_LESS             = 197,
	KP_GREATER          = 198,
	KP_AMPERSAND        = 199,
	KP_DBL_AMPERSAND    = 200,
	KP_VERTICAL_BAR     = 201,
	KP_DBL_VERTICAL_BAR = 202,
	KP_COLON            = 203,
	KP_HASH             = 204,
	KP_SPACE            = 205,
	KP_AT               = 206,
	KP_EXCLAM           = 207,
	KP_MEM_STORE        = 208,
	KP_MEM_RECAL        = 209,
	KP_MEM_CLEAR        = 210,
	KP_MEM_ADD          = 211,
	KP_MEM_SUBTRACT     = 212,
	KP_MEM_MULTIPLY     = 213,
	KP_MEM_DIVIDE       = 214,
	KP_PLUSMINUS        = 215,
	KP_CLEAR            = 216,
	KP_CLEAR_ENTRY      = 217,
	KP_BINARY           = 218,
	KP_OCTAL            = 219,
	KP_DECIMAL          = 220,
	KP_HEXADECIMAL      = 221,

	LEFT_CONTROL  = 224,
	LEFT_SHIFT    = 225,
	LEFT_ALT      = 226,
	LEFT_GUI      = 227, // Windows: windows, Mac: apple, etc.
	RIGHT_CONTROL = 228,
	RIGHT_SHIFT   = 229,
	RIGHT_ALT     = 230,
	RIGHT_GUI     = 231,

	MODE  = 257,
	SLEEP = 258,
	WAKE  = 259,

	CHANNEL_INCREMENT = 260,
	CHANNEL_DECREMENT = 261,

	MEDIA_PLAY           = 262,
	MEDIA_PAUSE          = 263,
	MEDIA_RECORD         = 264,
	MEDIA_FAST_FORWARD   = 265,
	MEDIA_REWIND         = 266,
	MEDIA_NEXT_TRACK     = 267,
	MEDIA_PREVIOUS_TRACK = 268,
	MEDIA_STOP           = 269,
	MEDIA_EJECT          = 270,
	MEDIA_PLAY_PAUSE     = 271,
	MEDIA_SELECT         = 272,

	AC_NEW        = 273,
	AC_OPEN       = 274,
	AC_CLOSE      = 275,
	AC_EXIT       = 276,
	AC_SAVE       = 277,
	AC_PRINT      = 278,
	AC_PROPERTIES = 279,

	AC_SEARCH    = 280,
	AC_HOME      = 281,
	AC_BACK      = 282,
	AC_FORWARD   = 283,
	AC_STOP      = 284,
	AC_REFRESH   = 285,
	AC_BOOKMARKS = 286,

	SOFT_LEFT  = 287,
	SOFT_RIGHT = 288,
	CALL       = 289,
	END_CALL   = 290,
	RESERVED   = 400,
	COUNT      = 512
}

struct CommonEvent
{
	EventType type;
	uint reserved;
	ulong timestamp; // In nanoseconds
}

struct KeyboardEvent
{
	EventType type;
	uint reserved;
	ulong timestamp;
	uint window_id;
	uint which;
	ScanCode scancode;
	uint key;
	ushort mod;
	ushort raw;
	bool down;
	bool repeat;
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

constdef ScaleMode : CInt
{
	INVALID   = -1,
	NEAREST   =  0,
	LINEAR    =  1,
	PIXEL_ART =  2
}

alias Rect = Rectangle{int};
alias FRect = Rectangle{float};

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
extern fn Texture* load_texture(Renderer renderer, ZString filePath) @cname("IMG_LoadTexture");
extern fn Surface* load_image(ZString filePath) @cname("IMG_Load"); // This does not use GPU accelerated rendering.
extern fn bool render_texture(
	Renderer renderer,
	Texture* texture,
	FRect* sourceRect,
	FRect* destinationRect
) @cname("SDL_RenderTexture");
extern fn Surface* create_surface(CInt width, CInt height, PixelFormat format) @cname("SDL_CreateSurface");
extern fn Texture* create_texture_from_surface(
	Renderer renderer,
	Surface* surface
) @cname("SDL_CreateTextureFromSurface");
extern fn bool blit_surface(
	Surface* source,
	Rect* sourceRectangle,
	Surface* destination,
	Rect* destinationRect
) @cname("SDL_BlitSurface");
extern fn void destroy_texture(Texture* texture) @cname("SDL_DestroyTexture");
extern fn void destroy_surface(Surface* surface) @cname("SDL_DestroySurface");

extern fn bool set_window_icon(Window window, Surface* surface) @cname("SDL_SetWindowIcon");

extern fn bool set_texture_scale_mode(Texture* texture, ScaleMode scaleMode) @cname("SDL_SetTextureScaleMode");

// Char represents an unsigned, 8 bit integer.
struct Color
{
	char red;
	char green;
	char blue;
	char alpha;
}

extern fn bool* get_keyboard_state(int* numkeys) @cname("SDL_GetKeyboardState");