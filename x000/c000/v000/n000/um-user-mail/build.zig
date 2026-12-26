const std = @import("std");
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const exez = buil.addExecutable(.{ .name = "um-user-mail", .root_module = buil.createModule(.{ .root_source_file = buil.path("mr-main-root.zig"), .target = targ, .optimize = opti }) }); buil.installArtifact(exez);
const test_ = buil.addTest(.{ .root_module = buil.createModule(.{ .root_source_file = buil.path("tp-test-pars.zig"), .target = targ, .optimize = opti }) });
buil.step("test", "Check the parser on saved sample replies").dependOn(&buil.addRunArtifact(test_).step);
}
