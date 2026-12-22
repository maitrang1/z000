const std = @import("std");
const CONS = .{ .exez = "cs-clou-sync", .root = "mr-main-root.zig", .sqld = "../ve-vend", .sqlf = @as([]const []const u8, &.{ "-DSQLITE_THREADSAFE=1", "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_DQS=0" }) };
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path(CONS.root), .target = targ, .optimize = opti, .link_libc = true });
modu.addCSourceFile(.{ .file = buil.path(CONS.sqld ++ "/sqlite3.c"), .flags = CONS.sqlf });
const exez = buil.addExecutable(.{ .name = CONS.exez, .root_module = modu }); buil.installArtifact(exez);
const test_step = buil.step("test", "Run unit tests");
for ([_][]const u8{ "pp-priv-plan-test.zig", "pg-publ-gate-test.zig" }) |file| test_step.dependOn(&buil.addRunArtifact(buil.addTest(.{ .root_module = buil.createModule(.{ .root_source_file = buil.path(file), .target = targ, .optimize = opti }) })).step);
}
