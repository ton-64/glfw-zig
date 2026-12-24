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

    pub fn deinit(self: *Window) void {
        glfwDestroyWindow(self);
    }

    pub fn shouldClose(self: *Window) bool {
        return glfwWindowShouldClose(self) != 0;
    }

    pub fn close(self: *Window, v: bool) void {
        glfwSetWindowShouldClose(self, @intFromBool(v));
    }

    pub fn setIcon(self: *Window, images: []const glfw.Image) glfw.Error!void {
        glfwSetWindowIcon(self, @intCast(images.len), images.ptr);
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

    pub fn iconify(self: *Window) void {
        glfwIconifyWindow(self);
    }

    pub fn restore(self: *Window) void {
        glfwRestoreWindow(self);
    }

    pub fn maximize(self: *Window) void {
        glfwMaximizeWindow(self);
    }

    pub fn show(self: *Window) void {
        glfwShowWindow(self);
    }

    pub fn hide(self: *Window) void {
        glfwHideWindow(self);
    }

    pub fn focus(self: *Window) void {
        glfwFocusWindow(self);
    }

    pub fn seekAttention(self: *Window) void {
        glfwRequestWindowAttention(self);
    }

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

    pub fn getAttribute(self: *Window, attrib: Attribute) bool {
        const v: bool = glfwGetWindowAttrib(self, attrib) != 0;
        try glfw.errorCheck();
        return v;
    }

    pub fn setAttribute(self: *Window, attrib: Attribute, v: bool) void {
        glfwSetWindowAttrib(self, attrib, @intFromBool(v));
        try glfw.errorCheck();
    }

    pub fn setUserPointer(self: *Window, ptr: ?*anyopaque) void {
        glfwSetWindowUserPointer(self, ptr);
    }

    pub fn getUserPointer(self: *Window) ?*anyopaque {
        return glfwGetWindowUserPointer(self);
    }

    pub fn glBindContext(self: *Window) glfw.Error!void {
        glfwMakeContextCurrent(self);
        try glfw.errorCheck();
    }

    pub fn glUnbindContext(_: *Window) void {
        glfwMakeContextCurrent(null);
    }

    pub fn glGetCurrentContext() glfw.Error!*Window {
        if (glfwGetCurrentContext()) |window| {
            return window;
        }
        try glfw.errorCheck();
        unreachable;
    }

    pub fn glSwapBuffers(self: *Window) void {
        glfwSwapBuffers(self);
    }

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
};

extern fn glfwWindowHint(hint: c_int, value: c_int) void;
extern fn glfwCreateWindow(width: c_int, height: c_int, title: [*c]const u8, monitor: ?*glfw.Monitor, share: ?*Window) ?*Window;
extern fn glfwDestroyWindow(window: ?*Window) void;
extern fn glfwWindowShouldClose(window: ?*Window) c_int;
extern fn glfwSetWindowShouldClose(window: ?*Window, value: c_int) void;
extern fn glfwSetWindowIcon(window: ?*Window, count: c_int, images: *glfw.Image) void;
extern fn glfwGetWindowPos(window: ?*Window, xpos: [*c]c_int, ypos: [*c]c_int) void;
extern fn glfwSetWindowPos(window: ?*Window, xpos: c_int, ypos: c_int) void;
extern fn glfwGetWindowSize(window: ?*Window, width: [*c]c_int, height: [*c]c_int) void;
extern fn glfwSetWindowSizeLimits(window: ?*Window, minwidth: c_int, minheight: c_int, maxwidth: c_int, maxheight: c_int) void;
extern fn glfwSetWindowAspectRatio(window: ?*Window, numer: c_int, denom: c_int) void;
extern fn glfwSetWindowSize(window: ?*Window, width: c_int, height: c_int) void;
extern fn glfwGetFramebufferSize(window: ?*Window, width: [*c]c_int, height: [*c]c_int) void;
extern fn glfwGetWindowContentScale(window: ?*Window, xscale: [*c]f32, yscale: [*c]f32) void;
extern fn glfwIconifyWindow(window: ?*Window) void;
extern fn glfwRestoreWindow(window: ?*Window) void;
extern fn glfwMaximizeWindow(window: ?*Window) void;
extern fn glfwShowWindow(window: ?*Window) void;
extern fn glfwHideWindow(window: ?*Window) void;
extern fn glfwFocusWindow(window: ?*Window) void;
extern fn glfwRequestWindowAttention(window: ?*Window) void;
extern fn glfwGetWindowMonitor(window: ?*Window) ?*glfw.Monitor;
extern fn glfwSetWindowMonitor(window: ?*Window, monitor: ?*glfw.Monitor, xpos: c_int, ypos: c_int, width: c_int, height: c_int, refreshRate: c_int) void;
extern fn glfwGetWindowAttrib(window: ?*Window, attrib: Window.Attribute) c_int;
extern fn glfwSetWindowAttrib(window: ?*Window, attrib: Window.Attribute, value: c_int) void;
extern fn glfwSetWindowUserPointer(window: ?*Window, pointer: ?*anyopaque) void;
extern fn glfwGetWindowUserPointer(window: ?*Window) ?*anyopaque;

// openGL
extern fn glfwMakeContextCurrent(window: ?*Window) void;
extern fn glfwGetCurrentContext() ?*Window;
extern fn glfwSwapBuffers(*Window) void;
