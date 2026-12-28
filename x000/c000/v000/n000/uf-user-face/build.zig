const std = @import("std");
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path("mr-main-root.zig"), .target = targ, .optimize = opti, .link_libc = true });
const exez = buil.addExecutable(.{ .name = "uf-user-face", .root_module = modu }); buil.installArtifact(exez);
const runz = buil.addRunArtifact(exez); runz.step.dependOn(buil.getInstallStep()); runz.addPassthruArgs();
buil.step("run", "Build and run uf-user-face").dependOn(&runz.step);
}
