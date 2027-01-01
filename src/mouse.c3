module sdl3;

alias MouseID = uint;

constdef MouseButton : inline char
{
	LEFT   = 1,
	MIDDLE = 2,
	RIGHT  = 3,
	X1     = 4,
	X2     = 5,
}

constdef MouseButtonBitmask : inline uint
{
	LEFT_MASK   = MouseButton.LEFT.to_mask(),
	MIDDLE_MASK = MouseButton.MIDDLE.to_mask(),
	RIGHT_MASK  = MouseButton.RIGHT.to_mask(),
	X1_MASK     = MouseButton.X1.to_mask(),
	X2_MASK     = MouseButton.X2.to_mask(),
}

constdef MouseWheelDirection : inline uint
{
	NORMAL  = 0,
	FLIPPED = 1,
}

struct MouseMotionEvent
{
	EventType type;
	uint reserved;
	ulong timestamp;
	WindowID window_id;
	MouseID which;
	MouseButtonBitmask state;
	float x;
	float y;
	float x_relative;
	float y_relative;
}

struct MouseButtonEvent
{
	EventType type;
	uint reserved;
	ulong timestamp;
	WindowID window_id;
	MouseID which;
	MouseButton button;
	bool down;
	char clicks;
	char padding;
	float x;
	float y;
}

struct MouseWheelEvent
{
	EventType type;
	uint reserved;
	ulong timestamp;
	WindowID window_id;
	MouseID which;
	float x;
	float y;
	MouseWheelDirection direction;
	float mouse_x;
	float mouse_y;
	int integer_x;
	int integer_y;
}

struct MouseDeviceEvent
{
	EventType type;
	uint reserved;
	ulong timestamp;
	MouseID which;
}

extern fn MouseButtonBitmask get_mouse_state(float* x, float* y) @cname("SDL_GetMouseState");
extern fn MouseButtonBitmask get_relative_mouse_state(float* x, float* y) @cname("SDL_GetRelativeMouseState");
extern fn bool set_window_relative_mouse_mode(Window window, bool enabled) @cname("SDL_SetWindowRelativeMouseMode");

macro MouseButtonBitmask MouseButton.to_mask(MouseButton $button) @const
{
	return (MouseButtonBitmask)(1 << ((uint)$button - 1));
}

macro bool MouseButtonBitmask.is_down(self, MouseButton $button)
{
	return ((uint)self & (uint)$button.to_mask()) != 0;
}