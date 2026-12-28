const std = @import("std");
const CONS = .{ .exez = "vy-vide-yout", .root = "mr-main-root.zig", .fake = "fy-fake-yout.zig", .sqld = "../ve-vend", .sqlf = @as([]const []const u8, &.{ "-DSQLITE_THREADSAFE=1", "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_DQS=0" }) };
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path(CONS.root), .target = targ, .optimize = opti, .link_libc = true });
modu.addCSourceFile(.{ .file = buil.path(CONS.sqld ++ "/sqlite3.c"), .flags = CONS.sqlf });
const exez = buil.addExecutable(.{ .name = CONS.exez, .root_module = modu }); buil.installArtifact(exez);
const fakm = buil.createModule(.{ .root_source_file = buil.path(CONS.fake), .target = targ, .optimize = opti });
const fake = buil.addExecutable(.{ .name = "fy-fake-yout", .root_module = fakm });
buil.step("fake", "Build the fake YouTube server").dependOn(&buil.addInstallArtifact(fake, .{}).step);
const tstz = buil.addTest(.{ .root_module = modu });
buil.step("test", "Run unit tests").dependOn(&buil.addRunArtifact(tstz).step);
}
