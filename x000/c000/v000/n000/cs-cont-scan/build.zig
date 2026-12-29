const std = @import("std");
const CONS = .{ .exez = "cs-cont-scan", .root = "mr-main-root.zig", .sqld = "../ve-vend", .sqlf = @as([]const []const u8, &.{ "-DSQLITE_THREADSAFE=1", "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_DQS=0" }) };
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path(CONS.root), .target = targ, .optimize = opti, .link_libc = true });
modu.addCSourceFile(.{ .file = buil.path(CONS.sqld ++ "/sqlite3.c"), .flags = CONS.sqlf });
const exez = buil.addExecutable(.{ .name = CONS.exez, .root_module = modu }); buil.installArtifact(exez);
const runz = buil.addRunArtifact(exez); runz.step.dependOn(buil.getInstallStep()); runz.addPassthruArgs();
buil.step("run", "Build and run cs-cont-scan").dependOn(&runz.step);
const tstp = buil.step("test", "Run unit tests"); for ([_][]const u8{ "br-brid-runz.zig", "cl-conf-load.zig", "je-jobs-enqu.zig", "jf-jobs-flip.zig", "jg-jobs-gate.zig", "jp-jobs-push.zig", "jt-jobs-take.zig", "rh-rule-phot.zig", "rp-rule-pric.zig", "rt-rule-text.zig" }) |file| { const tmod = buil.createModule(.{ .root_source_file = buil.path(file), .target = targ, .optimize = opti, .link_libc = true }); tmod.addCSourceFile(.{ .file = buil.path(CONS.sqld ++ "/sqlite3.c"), .flags = CONS.sqlf }); tstp.dependOn(&buil.addRunArtifact(buil.addTest(.{ .root_module = tmod })).step); }
}
