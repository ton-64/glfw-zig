const glfw = @import("glfw.zig");

pub const Window = opaque {
    pub fn init(
        width: c_int,
        height: c_int,
        title: [:0]const u8,
        monitor: ?*glfw.Monitor,
    ) glfw.Error!*Window {
        if (glfwCreateWindow(width, height, title.ptr, monitor, null)) |window| {
            return window;
        }
        try glfw.errorCheck();
        unreachable;
    }

    pub const deinit = glfwDestroyWindow;

    pub fn shouldClose(self: *Window) bool {
        return glfwWindowShouldClose(self) != 0;
    }

    pub fn close(self: *Window, v: bool) void {
        glfwSetWindowShouldClose(self, @intFromBool(v));
    }

    pub fn setIcon(self: *Window, images: []const glfw.Image) glfw.Error!void {
        const ptr: ?[*]const glfw.Image = if (images.len == 0) null else images.ptr;
        glfwSetWindowIcon(self, @intCast(images.len), ptr);
        try glfw.errorCheck();
    }

    pub fn getPosition(self: *Window) glfw.Error![2]c_int {
        var xpos: c_int = 0;
        var ypos: c_int = 0;
        glfwGetWindowPos(self, &xpos, &ypos);
        try glfw.errorCheck();
        return .{ xpos, ypos };
    }

    pub fn setPosition(self: *Window, x: c_int, y: c_int) glfw.Error!void {
        glfwSetWindowPos(self, x, y);
        try glfw.errorCheck();
    }

    pub fn getSize(self: *Window) glfw.Error![2]c_int {
        var width: c_int = 0;
        var height: c_int = 0;
        glfwGetWindowSize(self, &width, &height);
        try glfw.errorCheck();
        return .{ width, height };
    }

    pub fn setSizeLimit(self: *Window, min: [2]c_int, max: [2]c_int) glfw.Error!void {
        glfwSetWindowSizeLimits(self, min[0], min[1], max[0], max[1]);
        try glfw.errorCheck();
    }

    pub fn setAspectRatio(self: *Window, numer: c_int, denom: c_int) glfw.Error!void {
        glfwSetWindowAspectRatio(self, numer, denom);
        try glfw.errorCheck();
    }

    pub fn setSize(self: *Window, width: c_int, height: c_int) glfw.Error!void {
        glfwSetWindowSize(self, width, height);
        try glfw.errorCheck();
    }

    pub fn getFramebufferSize(self: *Window) glfw.Error![2]c_int {
        var width: c_int = 0;
        var height: c_int = 0;
        glfwGetFramebufferSize(self, &width, &height);
        try glfw.errorCheck();
        return .{ width, height };
    }

    pub fn getContentScale(self: *Window) glfw.Error![2]f32 {
        var xscale: f32 = 0;
        var yscale: f32 = 0;
        glfwGetWindowContentScale(self, &xscale, &yscale);
        try glfw.errorCheck();
        return .{ xscale, yscale };
    }

    pub const iconify = glfwIconifyWindow;
    pub const restore = glfwRestoreWindow;
    pub const maximize = glfwMaximizeWindow;
    pub const show = glfwShowWindow;
    pub const hide = glfwHideWindow;
    pub const focus = glfwFocusWindow;
    pub const seekAttention = glfwRequestWindowAttention;

    pub fn getMonitor(self: *Window) glfw.Error!*glfw.Monitor {
        if (glfwGetWindowMonitor(self)) |monitor| {
            return monitor;
        }
        try glfw.errorCheck();
        unreachable;
    }

    pub fn setMonitor(
        self: *Window,
        monitor: ?*glfw.Monitor,
        xpos: c_int,
        ypos: c_int,
        width: c_int,
        height: c_int,
        refresh_rate: c_int,
    ) glfw.Error!void {
        glfwSetWindowMonitor(
            self,
            monitor,
            xpos,
            ypos,
            width,
            height,
            refresh_rate,
        );
        try glfw.errorCheck();
    }

    pub fn getAttribute(self: *Window, attrib: Attribute) glfw.Error!bool {
        const v = glfwGetWindowAttrib(self, attrib) != 0;
        try glfw.errorCheck();
        return v;
    }

    pub fn setAttribute(self: *Window, attrib: Attribute, v: bool) glfw.Error!void {
        glfwSetWindowAttrib(self, attrib, @intFromBool(v));
        try glfw.errorCheck();
    }

    pub const setUserPointer = glfwSetWindowUserPointer;
    pub const getUserPointer = glfwGetWindowUserPointer;

    pub fn glBindContext(self: *Window) glfw.Error!void {
        glfwMakeContextCurrent(self);
        try glfw.errorCheck();
    }

    pub fn glGetCurrentContext() glfw.Error!*Window {
        if (glfwGetCurrentContext()) |window| {
            return window;
        }
        try glfw.errorCheck();
        unreachable;
    }

    pub const setCloseFn = glfwSetWindowCloseCallback;
    pub const setPosFn = glfwSetWindowPosCallback;
    pub const setSizeFn = glfwSetWindowSizeCallback;
    pub const setFramebufferSizeFn = glfwSetFramebufferSizeCallback;
    pub const setContentScaleFn = glfwSetWindowContentScaleCallback;
    pub const setIconifyFn = glfwSetWindowIconifyCallback;
    pub const setFocusFn = glfwSetWindowFocusCallback;
    pub const setKeyFn = glfwSetKeyCallback;
    pub const setCharFn = glfwSetCharCallback;
    pub const setDropFn = glfwSetDropCallback;
    pub const setMouseButtonFn = glfwSetMouseButtonCallback;
    pub const setCursorPosFn = glfwSetCursorPosCallback;
    pub const setScrollFn = glfwSetScrollCallback;
    pub const setCursorEnterFn = glfwSetCursorEnterCallback;

    pub const glSwapBuffers = glfwSwapBuffers;

    pub const Attribute = enum(c_int) {
        focused = 0x00020001,
        iconified = 0x00020002,
        resizable = 0x00020003,
        visible = 0x00020004,
        decorated = 0x00020005,
        auto_iconify = 0x00020006,
        floating = 0x00020007,
        maximized = 0x00020008,
        center_cursor = 0x00020009,
        transparent_framebuffer = 0x0002000A,
        hovered = 0x0002000B,
        focus_on_show = 0x0002000C,
        _,
    };

    pub const CloseFn = *const fn (?*Window) callconv(.c) void;
    pub const PosFn = *const fn (?*Window, x: c_int, y: c_int) callconv(.c) void;
    pub const SizeFn = *const fn (?*Window, width: c_int, height: c_int) callconv(.c) void;
    pub const FramebufferSizeFn = *const fn (?*Window, width: c_int, height: c_int) callconv(.c) void;
    pub const ContentScaleFn = *const fn (?*Window, xscale: f32, yscale: f32) callconv(.c) void;
    pub const IconifyFn = *const fn (?*Window, iconified: c_int) callconv(.c) void;
    pub const FocusFn = *const fn (?*Window, focused: c_int) callconv(.c) void;
    pub const KeyFn = *const fn (?*Window, glfw.Key, scancode: c_int, glfw.Action, glfw.KeyMods) callconv(.c) void;
    pub const CharFn = *const fn (?*Window, codepoint: u32) callconv(.c) void;
    pub const DropFn = *const fn (
        ?*Window,
        path_count: c_int,
        paths: [*][*:0]const u8,
    ) callconv(.c) void;
    pub const MouseButtonFn = *const fn (
        ?*Window,
        button: glfw.MouseButton,
        action: glfw.Action,
        mods: glfw.KeyMods,
    ) callconv(.c) void;
    pub const CursorPosFn = *const fn (?*Window, xpos: f64, ypos: f64) callconv(.c) void;
    pub const ScrollFn = *const fn (?*Window, xoffset: f64, yoffset: f64) callconv(.c) void;
    pub const CursorEnterFn = *const fn (?*Window, entered: c_int) callconv(.c) void;
};

extern fn glfwWindowHint(hint: c_int, value: c_int) void;
extern fn glfwCreateWindow(width: c_int, height: c_int, title: [*:0]const u8, monitor: ?*glfw.Monitor, share: ?*Window) ?*Window;
extern fn glfwDestroyWindow(window: ?*Window) void;
extern fn glfwWindowShouldClose(window: *Window) c_int;
extern fn glfwSetWindowShouldClose(window: *Window, value: c_int) void;
extern fn glfwSetWindowIcon(window: *Window, count: c_int, images: ?[*]const glfw.Image) void;
extern fn glfwGetWindowPos(window: *Window, xpos: *c_int, ypos: *c_int) void;
extern fn glfwSetWindowPos(window: *Window, xpos: c_int, ypos: c_int) void;
extern fn glfwGetWindowSize(window: *Window, width: *c_int, height: *c_int) void;
extern fn glfwSetWindowSizeLimits(window: *Window, minwidth: c_int, minheight: c_int, maxwidth: c_int, maxheight: c_int) void;
extern fn glfwSetWindowAspectRatio(window: *Window, numer: c_int, denom: c_int) void;
extern fn glfwSetWindowSize(window: *Window, width: c_int, height: c_int) void;
extern fn glfwGetFramebufferSize(window: *Window, width: *c_int, height: *c_int) void;
extern fn glfwGetWindowContentScale(window: *Window, xscale: *f32, yscale: *f32) void;
extern fn glfwIconifyWindow(window: *Window) void;
extern fn glfwRestoreWindow(window: *Window) void;
extern fn glfwMaximizeWindow(window: *Window) void;
extern fn glfwShowWindow(window: *Window) void;
extern fn glfwHideWindow(window: *Window) void;
extern fn glfwFocusWindow(window: *Window) void;
extern fn glfwRequestWindowAttention(window: *Window) void;
extern fn glfwGetWindowMonitor(window: *Window) ?*glfw.Monitor;
extern fn glfwSetWindowMonitor(window: *Window, monitor: ?*glfw.Monitor, xpos: c_int, ypos: c_int, width: c_int, height: c_int, refreshRate: c_int) void;
extern fn glfwGetWindowAttrib(window: *Window, attrib: Window.Attribute) c_int;
extern fn glfwSetWindowAttrib(window: *Window, attrib: Window.Attribute, value: c_int) void;
extern fn glfwSetWindowUserPointer(window: *Window, pointer: ?*anyopaque) void;
extern fn glfwGetWindowUserPointer(window: *Window) ?*anyopaque;

extern fn glfwSetWindowCloseCallback(window: *Window, callback: ?Window.CloseFn) ?Window.CloseFn;
extern fn glfwSetWindowSizeCallback(window: *Window, callback: ?Window.SizeFn) ?Window.SizeFn;
extern fn glfwSetFramebufferSizeCallback(window: *Window, callback: ?Window.FramebufferSizeFn) ?Window.FramebufferSizeFn;
extern fn glfwSetWindowContentScaleCallback(window: *Window, callback: ?Window.ContentScaleFn) ?Window.ContentScaleFn;
extern fn glfwSetWindowPosCallback(window: *Window, callback: ?Window.PosFn) ?Window.PosFn;
extern fn glfwSetWindowIconifyCallback(window: *Window, callback: ?Window.IconifyFn) ?Window.IconifyFn;
extern fn glfwSetWindowFocusCallback(window: *Window, callback: ?Window.FocusFn) ?Window.FocusFn;
extern fn glfwSetKeyCallback(window: *Window, callback: ?Window.KeyFn) ?Window.KeyFn;
extern fn glfwSetCharCallback(window: *Window, callback: ?Window.CharFn) ?Window.CharFn;
extern fn glfwSetDropCallback(window: *Window, callback: ?Window.DropFn) ?Window.DropFn;
extern fn glfwSetMouseButtonCallback(window: *Window, callback: ?Window.MouseButtonFn) ?Window.MouseButtonFn;
extern fn glfwSetCursorPosCallback(window: *Window, callback: ?Window.CursorPosFn) ?Window.CursorPosFn;
extern fn glfwSetScrollCallback(window: *Window, callback: ?Window.ScrollFn) ?Window.ScrollFn;
extern fn glfwSetCursorEnterCallback(window: *Window, callback: ?Window.CursorEnterFn) ?Window.CursorEnterFn;

extern fn glfwMakeContextCurrent(window: ?*Window) void;
extern fn glfwGetCurrentContext() ?*Window;
extern fn glfwSwapBuffers(window: *Window) void;
