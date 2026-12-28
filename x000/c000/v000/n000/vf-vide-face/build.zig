const std = @import("std");
const CONS = .{ .exez = "vf-vide-face", .root = "mr-main-root.zig", .test_root = "tf-test-fake.zig", .sqld = "../ve-vend", .sqlf = @as([]const []const u8, &.{ "-DSQLITE_THREADSAFE=1", "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_DQS=0" }) };
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path(CONS.root), .target = targ, .optimize = opti, .link_libc = true });
modu.addCSourceFile(.{ .file = buil.path(CONS.sqld ++ "/sqlite3.c"), .flags = CONS.sqlf });
const exez = buil.addExecutable(.{ .name = CONS.exez, .root_module = modu }); buil.installArtifact(exez);
const runz = buil.addRunArtifact(exez); runz.step.dependOn(buil.getInstallStep()); runz.addPassthruArgs(); buil.step("run", "Build and run vf-vide-face").dependOn(&runz.step);
const fake = buil.addExecutable(.{ .name = "tf-test-fake", .root_module = buil.createModule(.{ .root_source_file = buil.path(CONS.test_root), .target = targ, .optimize = opti }) });
const test_runz = buil.addRunArtifact(fake); test_runz.addArtifactArg(exez); buil.step("test", "Full flow against a fake local server").dependOn(&test_runz.step);
}
