const std = @import("std");
const Translator = @import("translate_c").Translator;

pub const UnixBackend = enum {
    none,
    x11,
    wayland,
};

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const unix_backend = b.option(UnixBackend, "unix_backend", "The backend used (default: .x11)") orelse .x11;

    const mod = b.addModule("glfw", .{
        .root_source_file = b.path("src-zig/glfw.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });

    const wf = b.addWriteFiles();
    const hdr = wf.add("_.h",
        \\#define GLFW_INCLUDE_NONE
        \\#include <GLFW/glfw3.h>
    );

    const translate_c = b.dependency("translate_c", .{});
    var t: Translator = .init(translate_c, .{
        .c_source_file = hdr,
        .target = target,
        .optimize = optimize,
    });
    t.addIncludePath(b.path("include"));
    mod.addImport("c", t.mod);

    mod.addIncludePath(b.path("include"));
    mod.addCSourceFiles(.{
        .files = &.{
            "src/init.c",
            "src/platform.c",
            "src/monitor.c",
            "src/window.c",
            "src/input.c",
            "src/null_init.c",
            "src/null_joystick.c",
            "src/null_monitor.c",
            "src/null_window.c",
            "src/context.c",
            "src/osmesa_context.c",
            "src/egl_context.c",
            "src/vulkan.c",
        },
    });

    const tag = target.result.os.tag;
    switch (tag) {
        .windows => {
            mod.linkSystemLibrary("gdi32", .{});
            mod.linkSystemLibrary("user32", .{});
            mod.linkSystemLibrary("shell32", .{});
            mod.addCMacro("_GLFW_WIN32", "1");
            mod.addCSourceFiles(.{
                .files = &.{
                    "src/win32_time.c",
                    "src/win32_thread.c",
                    "src/win32_module.c",
                    "src/win32_init.c",
                    "src/win32_joystick.c",
                    "src/win32_monitor.c",
                    "src/win32_window.c",
                    "src/wgl_context.c",
                },
            });
        },
        .linux, .freebsd, .netbsd, .openbsd, .dragonfly => {
            if (tag == .linux) {
                mod.addCSourceFiles(.{
                    .files = &.{"src/linux_joystick.c"},
                });
            }
            mod.addCSourceFiles(.{
                .files = &.{
                    "src/posix_time.c",
                    "src/posix_thread.c",
                    "src/posix_poll.c",
                    "src/posix_module.c",
                    "src/xkb_unicode.c",
                },
            });

            switch (unix_backend) {
                .wayland => {
                    mod.linkSystemLibrary("wayland-client", .{});
                    mod.linkSystemLibrary("xkbcommon", .{});
                    mod.addCMacro("_GLFW_WAYLAND", "1");
                    mod.addCSourceFiles(.{
                        .files = &.{
                            "src/wl_init.c",
                            "src/wl_monitor.c",
                            "src/wl_window.c",
                        },
                    });
                },
                .x11 => {
                    mod.linkSystemLibrary("X11", .{});
                    mod.linkSystemLibrary("Xrandr", .{});
                    mod.linkSystemLibrary("Xi", .{});
                    mod.linkSystemLibrary("Xcursor", .{});
                    //mod.linkSystemLibrary("Xinerama", .{});
                    mod.addCMacro("_GLFW_X11", "1");
                    mod.addCSourceFiles(.{
                        .files = &.{
                            "src/x11_init.c",
                            "src/x11_monitor.c",
                            "src/x11_window.c",
                            "src/glx_context.c",
                        },
                    });
                },
                .none => {},
            }
        },
        .macos => {
            mod.linkSystemLibrary("objc", .{});
            mod.linkFramework("IOKit", .{});
            mod.linkFramework("CoreFoundation", .{});
            mod.linkFramework("AppKit", .{});
            mod.linkFramework("CoreServices", .{});
            mod.linkFramework("CoreGraphics", .{});
            mod.linkFramework("Foundation", .{});
            mod.linkFramework("QuartzCore", .{});
            mod.addCMacro("_GLFW_COCOA", "1");
            mod.addCSourceFiles(.{
                .files = &.{
                    "src/cocoa_time.c",
                    "src/cocoa_thread.c",
                    "src/cocoa_module.c",
                    "src/cocoa_init.m",
                    "src/cocoa_joystick.m",
                    "src/cocoa_monitor.m",
                    "src/cocoa_window.m",
                    "src/nsgl_context.m",
                },
            });
        },
        else => {},
    }

    const lib = b.addLibrary(.{
        .name = "glfw",
        .root_module = mod,
        .linkage = .static,
    });
    b.installArtifact(lib);
}
