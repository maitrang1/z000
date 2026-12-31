const std = @import("std");
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path("mr-main-root.zig"), .target = targ, .optimize = opti, .link_libc = true });
modu.addCSourceFile(.{ .file = buil.path("../ve-vend/sqlite3.c"), .flags = &.{ "-DSQLITE_THREADSAFE=1", "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_DQS=0" } });
const exez = buil.addExecutable(.{ .name = "accm-cars-matc", .root_module = modu }); buil.installArtifact(exez);
const test_runz = buil.addRunArtifact(buil.addTest(.{ .root_module = modu }));
buil.step("test", "Run unit tests").dependOn(&test_runz.step);
}
