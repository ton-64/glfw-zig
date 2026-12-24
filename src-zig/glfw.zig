pub const Monitor = @import("monitor.zig").Monitor;

pub const Image = extern struct {
    width: c_int,
    height: c_int,
    pixels: [*]u8,
};

pub const Window = @import("window.zig").Window;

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
extern fn glfwGetError(_: [*c][*c]const u8) ErrorCode;
extern fn glfwGetPlatform() Platform;

extern fn glfwGetTime() f64;

extern fn glfwPollEvents() void;
extern fn glfwWaitEvents() void;
extern fn glfwWaitEventsTimeout(timeout: f64) void;
extern fn glfwPostEmptyEvent() void;

extern fn glfwGetProcAddress(proc_name: [*:0]const u8) ?Proc;
