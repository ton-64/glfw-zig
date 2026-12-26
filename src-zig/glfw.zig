pub const Monitor = @import("monitor.zig").Monitor;
pub const Window = @import("window.zig").Window;

pub const Bool = enum(c_int) {
    FALSE = 0,
    TRUE = 1,
    _,

    pub fn toZig(self: Bool) bool {
        return @backingInt(self) != 0;
    }

    pub fn fromZig(v: bool) Bool {
        return if (v) .TRUE else .FALSE;
    }
};

pub const Image = extern struct {
    width: c_int,
    height: c_int,
    pixels: [*]u8,
};

pub const AnglePlatform = enum(c_int) {
    none = 0x00037001,
    opengl = 0x00037002,
    opengles = 0x00037003,
    d3d9 = 0x00037004,
    d3d11 = 0x00037005,
    vulkan = 0x00037007,
    metal = 0x00037008,
    _,
};

pub const Platform = enum(c_int) {
    any = 0x00060000,
    win32 = 0x00060001,
    cocoa = 0x00060002,
    wayland = 0x00060003,
    x11 = 0x00060004,
    null = 0x00060005,
    _,
};

const InitHintCode = enum(c_int) {
    joystick_hat_buttons = 0x00050001,
    angle_platform_type = 0x00050002,
    platform = 0x00050003,
    cocoa_chdir_resources = 0x00051001,
    cocoa_menubar = 0x00051002,
    x11_xcb_vulkan_surface = 0x00052001,
    // wayland_libdecor = 0x00053001,
    _,
};

pub const InitHints = struct {
    joystick_hat_buttons: bool = false,
    angle_platform: AnglePlatform = .none,
    platform: Platform = .any,
    cocoa_chdir_resources: bool = false,
    cocoa_menu_bar: bool = false,
    xcb_vulkan_surface: bool = false,
};

pub const Error = error{
    NotInitialized,
    NoCurrentContext,
    InvalidEnum,
    InvalidValue,
    OutOfMemory,
    APIUnavailable,
    VersionUnavailable,
    PlatformError,
    FormatUnavailable,
    NoWindowContext,
    CursorUnavailable,
    FeatureUnavailable,
    FeatureUnimplemented,
    PlatformUnavailable,
    Unknown,
};

pub const ErrorCode = enum(c_int) {
    none = 0x00000000,
    not_initialized = 0x00010001,
    no_current_context = 0x00010002,
    invalid_enum = 0x00010003,
    invalid_value = 0x00010004,
    out_of_memory = 0x00010005,
    api_unavailable = 0x00010006,
    version_unavailable = 0x00010007,
    platform_error = 0x00010008,
    format_unavailable = 0x00010009,
    no_window_context = 0x0001000A,
    cursor_unavailable = 0x0001000B,
    feature_unavailable = 0x0001000C,
    feature_unimplemented = 0x0001000D,
    platform_unavailable = 0x0001000E,
    _,

    pub fn toZig(self: ErrorCode) ?Error {
        return switch (self) {
            .none => null,
            .not_initialized => Error.NotInitialized,
            .no_current_context => Error.NoCurrentContext,
            .invalid_enum => Error.InvalidEnum,
            .invalid_value => Error.InvalidValue,
            .out_of_memory => Error.OutOfMemory,
            .api_unavailable => Error.APIUnavailable,
            .version_unavailable => Error.VersionUnavailable,
            .platform_error => Error.PlatformError,
            .format_unavailable => Error.FormatUnavailable,
            .no_window_context => Error.NoWindowContext,
            .cursor_unavailable => Error.CursorUnavailable,
            .feature_unavailable => Error.FeatureUnavailable,
            .feature_unimplemented => Error.FeatureUnimplemented,
            .platform_unavailable => Error.PlatformUnavailable,
            _ => Error.Unknown,
        };
    }
};

pub const Action = enum(c_int) {
    release,
    press,
    repeat,
};

pub const MouseButton = enum(c_int) {
    left,
    right,
    middle,
    four,
    five,
    six,
    seven,
    eight,
};

pub const Key = enum(c_int) {
    unknown = -1,

    space = 32,
    apostrophe = 39,
    comma = 44,
    minus = 45,
    period = 46,
    slash = 47,
    zero = 48,
    one = 49,
    two = 50,
    three = 51,
    four = 52,
    five = 53,
    six = 54,
    seven = 55,
    eight = 56,
    nine = 57,
    semicolon = 59,
    equal = 61,
    a = 65,
    b = 66,
    c = 67,
    d = 68,
    e = 69,
    f = 70,
    g = 71,
    h = 72,
    i = 73,
    j = 74,
    k = 75,
    l = 76,
    m = 77,
    n = 78,
    o = 79,
    p = 80,
    q = 81,
    r = 82,
    s = 83,
    t = 84,
    u = 85,
    v = 86,
    w = 87,
    x = 88,
    y = 89,
    z = 90,
    left_bracket = 91,
    backslash = 92,
    right_bracket = 93,
    grave_accent = 96,
    world_1 = 161,
    world_2 = 162,

    escape = 256,
    enter = 257,
    tab = 258,
    backspace = 259,
    insert = 260,
    delete = 261,
    right = 262,
    left = 263,
    down = 264,
    up = 265,
    page_up = 266,
    page_down = 267,
    home = 268,
    end = 269,
    caps_lock = 280,
    scroll_lock = 281,
    num_lock = 282,
    print_screen = 283,
    pause = 284,
    F1 = 290,
    F2 = 291,
    F3 = 292,
    F4 = 293,
    F5 = 294,
    F6 = 295,
    F7 = 296,
    F8 = 297,
    F9 = 298,
    F10 = 299,
    F11 = 300,
    F12 = 301,
    F13 = 302,
    F14 = 303,
    F15 = 304,
    F16 = 305,
    F17 = 306,
    F18 = 307,
    F19 = 308,
    F20 = 309,
    F21 = 310,
    F22 = 311,
    F23 = 312,
    F24 = 313,
    F25 = 314,
    kp_0 = 320,
    kp_1 = 321,
    kp_2 = 322,
    kp_3 = 323,
    kp_4 = 324,
    kp_5 = 325,
    kp_6 = 326,
    kp_7 = 327,
    kp_8 = 328,
    kp_9 = 329,
    kp_decimal = 330,
    kp_divide = 331,
    kp_multiply = 332,
    kp_subtract = 333,
    kp_add = 334,
    kp_enter = 335,
    kp_equal = 336,
    left_shift = 340,
    left_control = 341,
    left_alt = 342,
    left_super = 343,
    right_shift = 344,
    right_control = 345,
    right_alt = 346,
    right_super = 347,
    menu = 348,
};

pub const KeyMods = packed struct(c_int) {
    shift: bool = false,
    control: bool = false,
    alt: bool = false,
    super: bool = false,
    caps_lock: bool = false,
    num_lock: bool = false,
    __pad: i26 = 0,
};

pub const Proc = *const fn () callconv(.c) void;

pub fn init(hints: InitHints) Error!void {
    glfwInitHint(.joystick_hat_buttons, @intFromBool(hints.joystick_hat_buttons));
    glfwInitHint(.platform, @backingInt(hints.platform));
    glfwInitHint(.angle_platform_type, @backingInt(hints.angle_platform));
    glfwInitHint(.cocoa_chdir_resources, @intFromBool(hints.cocoa_chdir_resources));
    glfwInitHint(.cocoa_menubar, @intFromBool(hints.cocoa_menu_bar));
    glfwInitHint(.x11_xcb_vulkan_surface, @intFromBool(hints.xcb_vulkan_surface));

    if (glfwInit() == 0) {
        try errorCheck();
        unreachable;
    }
}

pub const deinit = glfwTerminate;

pub fn errorCheck() Error!void {
    if (ErrorCode.toZig(glfwGetError(null))) |err| return err;
}

pub const getPlatform = glfwGetPlatform;
pub const getTime = glfwGetTime;
pub const pollEvents = glfwPollEvents;
pub const waitEvents = glfwWaitEvents;
pub const waitEventsTimeout = glfwWaitEventsTimeout;
pub const postEmptyEvent = glfwPostEmptyEvent;

pub fn glLoader(name: [*:0]const u8) callconv(.c) ?*const anyopaque {
    return @ptrCast(glfwGetProcAddress(name));
}

extern fn glfwInit() c_int;
extern fn glfwTerminate() void;
extern fn glfwInitHint(InitHintCode, value: c_int) void;
extern fn glfwGetError(description: [*c][*c]const u8) ErrorCode;
extern fn glfwGetPlatform() Platform;
extern fn glfwGetTime() f64;
extern fn glfwPollEvents() void;
extern fn glfwWaitEvents() void;
extern fn glfwWaitEventsTimeout(timeout: f64) void;
extern fn glfwPostEmptyEvent() void;

extern fn glfwGetProcAddress(proc_name: [*:0]const u8) ?Proc;
