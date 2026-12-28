const std = @import("std");
const CONS = .{ .exez = "vp-vide-publ", .root = "mr-main-root.zig", .fake = "fk-fake-kids.zig" };
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path(CONS.root), .target = targ, .optimize = opti });
const exez = buil.addExecutable(.{ .name = CONS.exez, .root_module = modu }); buil.installArtifact(exez);
const fake = buil.addExecutable(.{ .name = "fk-fake-kids", .root_module = buil.createModule(.{ .root_source_file = buil.path(CONS.fake), .target = targ, .optimize = opti }) });
buil.step("fake", "Build the fake kid").dependOn(&buil.addInstallArtifact(fake, .{}).step);
const tstz = buil.addTest(.{ .root_module = modu });
buil.step("test", "Run unit tests").dependOn(&buil.addRunArtifact(tstz).step);
}
