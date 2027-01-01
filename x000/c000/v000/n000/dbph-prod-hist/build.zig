const std = @import("std");
const CONS = .{ .exez = "dbph-prod-hist", .root = "mr-main-root.zig", .sqld = "../ve-vend", .sqlf = @as([]const []const u8, &.{ "-DSQLITE_THREADSAFE=1", "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_DQS=0" }) };
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.option(std.builtin.Optimize, "optimize", "default safe") orelse .safe;
const modu = buil.createModule(.{ .root_source_file = buil.path(CONS.root), .target = targ, .optimize = opti, .link_libc = true });
modu.addCSourceFile(.{ .file = buil.path(CONS.sqld ++ "/sqlite3.c"), .flags = CONS.sqlf });
const exez = buil.addExecutable(.{ .name = CONS.exez, .root_module = modu }); buil.installArtifact(exez);
const runz = buil.addRunArtifact(exez); runz.step.dependOn(buil.getInstallStep()); runz.addPassthruArgs();
buil.step("run", "Build and run dbph-prod-hist").dependOn(&runz.step);
const tstz = buil.step("test", "Run tests"); for ([_][]const u8{ "pm-phon-mask.zig", "dh-dash-hash.zig" }) |file| tstz.dependOn(&buil.addRunArtifact(buil.addTest(.{ .root_module = buil.createModule(.{ .root_source_file = buil.path(file), .target = targ, .optimize = opti }) })).step);
}
