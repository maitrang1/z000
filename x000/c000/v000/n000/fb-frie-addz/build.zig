const std = @import("std");
const CF = .{ .exez = "fb-frie-addz", .root = "mr-main-root.zig", .sqld = "../ve-vend", .sqlf = @as([]const []const u8, &.{ "-DSQLITE_THREADSAFE=1", "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_DQS=0" }) };
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path(CF.root), .target = targ, .optimize = opti, .link_libc = true });
modu.addCSourceFile(.{ .file = buil.path(CF.sqld ++ "/sqlite3.c"), .flags = CF.sqlf });
const exez = buil.addExecutable(.{ .name = CF.exez, .root_module = modu }); buil.installArtifact(exez);
const runz = buil.addRunArtifact(exez); runz.step.dependOn(buil.getInstallStep()); runz.addPassthruArgs();
buil.step("run", "Build and run fb-frie-addz").dependOn(&runz.step);
}
