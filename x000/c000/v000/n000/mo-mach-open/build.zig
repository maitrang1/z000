const std = @import("std");
pub fn build(buil: *std.Build) void {
const modu = buil.createModule(.{ .root_source_file = buil.path("mr-main-root.zig"), .target = buil.standardTargetOptions(.{}), .optimize = buil.standardOptimizeOption(.{}), .link_libc = true });
modu.linkSystemLibrary("X11", .{});
buil.installArtifact(buil.addExecutable(.{ .name = "mo-mach-open", .root_module = modu }));
}
