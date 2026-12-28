const std = @import("std");
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path("mr-main-root.zig"), .target = targ, .optimize = opti });
buil.installArtifact(buil.addExecutable(.{ .name = "uz-user-zalo", .root_module = modu }));
}
