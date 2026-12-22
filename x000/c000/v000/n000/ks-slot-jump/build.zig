const std = @import("std");

pub fn build(b: *std.Build) void {
    const mod = b.createModule(.{
        .root_source_file = b.path("ru-slot-jump.zig"),
        .target = b.standardTargetOptions(.{}),
        .optimize = b.option(std.builtin.OptimizeMode, "optimize", "build mode") orelse .ReleaseSafe,
        .link_libc = true,
        .strip = true,
    });
    mod.linkSystemLibrary("X11", .{});
    b.installArtifact(b.addExecutable(.{ .name = "ks-slot-jump", .root_module = mod }));
    const tests = b.addRunArtifact(b.addTest(.{ .root_module = mod }));
    b.step("test", "unit tests").dependOn(&tests.step);
}
