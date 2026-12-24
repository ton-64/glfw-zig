const std = @import("std");
const glfw = @import("glfw.zig");

pub const Monitor = opaque {
    pub fn getAll() []*Monitor {
        var count: c_int = 0;
        if (glfwGetMonitors(&count)) |monitors| {
            return monitors[0..@as(usize, @intCast(count))];
        }
        return @as([*]*Monitor, undefined)[0..0];
    }

    pub fn getPrimary() glfw.Error!*Monitor {
        if (glfwGetPrimaryMonitor()) |monitor| {
            return monitor;
        }
        try glfw.errorCheck();
        unreachable;
    }

    pub fn getPhsyicalSize(self: *Monitor) glfw.Error![2]c_int {
        var width_mm: c_int = 0;
        var height_mm: c_int = 0;
        glfwGetMonitorPhysicalSize(self, &width_mm, &height_mm);
        try glfw.errorCheck();
        return .{ width_mm, height_mm };
    }

    pub fn getContentScale(self: *Monitor) glfw.Error![2]f32 {
        var xscale: f32 = 0;
        var yscale: f32 = 0;
        glfwGetMonitorContentScale(self, &xscale, &yscale);
        try glfw.errorCheck();
        return .{ xscale, yscale };
    }

    pub fn getName(self: *Monitor) glfw.Error![]const u8 {
        if (glfwGetMonitorName(self)) |raw| {
            return std.mem.span(raw);
        }
        try glfw.errorCheck();
        return "";
    }

    pub fn getVideoModes(self: *Monitor) glfw.Error![]VidMode {
        var count: c_int = 0;
        if (glfwGetVideoModes(self, &count)) |video_modes| {
            return video_modes[0..@as(usize, @intCast(count))];
        }
        try glfw.errorCheck();
        return &.{};
    }

    pub fn getVideoMode(self: *Monitor) glfw.Error!*VidMode {
        if (glfwGetVideoMode(self)) |video_mode| {
            return video_mode;
        }
        try glfw.errorCheck();
        unreachable;
    }

    pub const VidMode = extern struct {
        width: c_int,
        height: c_int,
        red_bits: c_int,
        green_bits: c_int,
        blue_bits: c_int,
        refresh_rate: c_int,
    };
};

extern fn glfwGetMonitors(count: *c_int) ?[*]*Monitor;
extern fn glfwGetPrimaryMonitor() ?*Monitor;
extern fn glfwGetMonitorPhysicalSize(*Monitor, width_mm: ?*c_int, height_mm: ?*c_int) void;
extern fn glfwGetMonitorContentScale(monitor: *Monitor, xscale: ?*f32, yscale: ?*f32) void;
extern fn glfwGetMonitorName(monitor: *Monitor) ?[*:0]const u8;
extern fn glfwGetVideoModes(monitor: *Monitor, count: *c_int) ?[*]Monitor.VidMode;
extern fn glfwGetVideoMode(monitor: *Monitor) ?*Monitor.VidMode;
