const std = @import("std");
const CONS = .{ .exez = "dbbh-blac-hist", .root = "mr-main-root.zig", .sqld = "../ve-vend", .sqlf = @as([]const []const u8, &.{ "-DSQLITE_THREADSAFE=1", "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_DQS=0" }) };
fn make(buil: *std.Build, root: []const u8, targ: std.Build.ResolvedTarget, opti: std.builtin.Optimize) *std.Build.Module {
const modu = buil.createModule(.{ .root_source_file = buil.path(root), .target = targ, .optimize = opti, .link_libc = true });
modu.addCSourceFile(.{ .file = buil.path(CONS.sqld ++ "/sqlite3.c"), .flags = CONS.sqlf }); return modu;
}
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.option(std.builtin.Optimize, "optimize", "default safe") orelse .safe;
const exez = buil.addExecutable(.{ .name = CONS.exez, .root_module = make(buil, CONS.root, targ, opti) }); buil.installArtifact(exez);
const runz = buil.addRunArtifact(exez); runz.step.dependOn(buil.getInstallStep()); runz.addPassthruArgs();
buil.step("run", "Build and run dbbh-blac-hist").dependOn(&runz.step);
const tests = buil.step("test", "Run unit tests"); for ([_][]const u8{ "pn-phon-norm.zig", "mc-matc-calc.zig", "wc-warn-cmdz.zig" }) |root| tests.dependOn(&buil.addRunArtifact(buil.addTest(.{ .root_module = make(buil, root, targ, opti) })).step);
}
