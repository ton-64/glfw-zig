pub const c = @import("c");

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
};

const ErrorCode = enum(c_int) {
    NoError = c.GLFW_NO_ERROR,
    NotInitialized = c.GLFW_NOT_INITIALIZED,
    NoCurrentContext = c.GLFW_NO_CURRENT_CONTEXT,
    InvalidEnum = c.GLFW_INVALID_ENUM,
    InvalidValue = c.GLFW_INVALID_VALUE,
    OutOfMemory = c.GLFW_OUT_OF_MEMORY,
    APIUnavailable = c.GLFW_API_UNAVAILABLE,
    VersionUnavailable = c.GLFW_VERSION_UNAVAILABLE,
    PlatformError = c.GLFW_PLATFORM_ERROR,
    FormatUnavailable = c.GLFW_FORMAT_UNAVAILABLE,
    NoWindowContext = c.GLFW_NO_WINDOW_CONTEXT,
    CursorUnavailable = c.GLFW_CURSOR_UNAVAILABLE,
    FeatureUnavailable = c.GLFW_FEATURE_UNAVAILABLE,
    FeatureUnimplemented = c.GLFW_FEATURE_UNIMPLEMENTED,
    PlatformUnavailable = c.GLFW_PLATFORM_UNAVAILABLE,
};

fn toError(code: ErrorCode) ?Error {
    return switch (code) {
        .NoError => null,
        .NotInitialized => Error.NotInitialized,
        .NoCurrentContext => Error.NoCurrentContext,
        .InvalidEnum => Error.InvalidEnum,
        .InvalidValue => Error.InvalidValue,
        .OutOfMemory => Error.OutOfMemory,
        .APIUnavailable => Error.APIUnavailable,
        .VersionUnavailable => Error.VersionUnavailable,
        .PlatformError => Error.PlatformError,
        .FormatUnavailable => Error.FormatUnavailable,
        .NoWindowContext => Error.NoWindowContext,
        .CursorUnavailable => Error.CursorUnavailable,
        .FeatureUnavailable => Error.FeatureUnavailable,
        .FeatureUnimplemented => Error.FeatureUnimplemented,
        .PlatformUnavailable => Error.PlatformUnavailable,
    };
}

pub fn errorCheck() Error!void {
    var desc: [*c]const u8 = undefined;
    if (toError(c.glfwGetError(&desc))) |e| {
        return e;
    }
}

pub const Platform = enum(c_int) {
    any = c.GLFW_ANY_PLATFORM,
    win32 = c.GLFW_PLATFORM_WIN32,
    cocoa = c.GLFW_PLATFORM_COCOA,
    wayland = c.GLFW_PLATFORM_WAYLAND,
    x11 = c.GLFW_PLATFORM_X11,
    null = c.GLFW_PLATFORM_NULL,
    _,
};

pub const InitHints = struct {
    joystick_hat_buttons: bool = true,
    platform: Platform = .any,
    angle_platform: AnglePlatform = .none,

    cocoa: Cocoa = .{},
    wayland: Wayland = .{},
    x11: X11 = .{},

    fn set(self: InitHints) void {
        c.glfwInitHint(c.GLFW_JOYSTICK_HAT_BUTTONS, @intFromBool(self.joystick_hat_buttons));
        c.glfwInitHint(c.GLFW_PLATFORM, @backingInt(self.platform));
        c.glfwInitHint(c.GLFW_ANGLE_PLATFORM_TYPE, @backingInt(self.angle_platform));
        c.glfwInitHint(c.GLFW_COCOA_CHDIR_RESOURCES, @intFromBool(self.cocoa.chdir_resources));
        c.glfwInitHint(c.GLFW_COCOA_MENUBAR, @intFromBool(self.cocoa.menubar));
        c.glfwInitHint(c.GLFW_WAYLAND_LIBDECOR, @backingInt(self.wayland.libdecor));
        c.glfwInitHint(c.GLFW_X11_XCB_VULKAN_SURFACE, @intFromBool(self.x11.xcb_vulkan_surface));
    }

    pub const AnglePlatform = enum(c_int) {
        none = c.GLFW_ANGLE_PLATFORM_TYPE_NONE,
        opengl = c.GLFW_ANGLE_PLATFORM_TYPE_OPENGL,
        opengles = c.GLFW_ANGLE_PLATFORM_TYPE_OPENGLES,
        d3d9 = c.GLFW_ANGLE_PLATFORM_TYPE_D3D9,
        d3d11 = c.GLFW_ANGLE_PLATFORM_TYPE_D3D11,
        vulkan = c.GLFW_ANGLE_PLATFORM_TYPE_VULKAN,
        metal = c.GLFW_ANGLE_PLATFORM_TYPE_METAL,
    };

    pub const Cocoa = struct {
        chdir_resources: bool = true,
        menubar: bool = true,
    };

    pub const Wayland = struct {
        libdecor: bool = false,
    };

    pub const X11 = struct {
        xcb_vulkan_surface: bool = false,
    };
};

pub fn init(hints: InitHints) Error!void {
    hints.set();
    if (c.glfwInit() == c.GLFW_TRUE) {
        return;
    }
    try errorCheck();
}

pub fn deinit() void {
    c.glfwTerminate();
}

pub const getTime = c.glfwGetTime;

pub fn getPlatform() Platform {
    return @fromBackingInt(@intCast(c.glfwGetPlatform()));
}

pub const pollEvents = c.glfwPollEvents;
pub const waitEvents = c.glfwWaitEvents;
pub const waitEventsTimeout = c.glfwWaitEventsTimeout;
pub const postEmptyEvent = c.glfwPostEmptyEvent;
