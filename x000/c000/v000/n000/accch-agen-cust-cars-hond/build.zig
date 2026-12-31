const std = @import("std");
pub fn build(buil: *std.Build) void {
const targ = buil.standardTargetOptions(.{});
const opti = buil.standardOptimizeOption(.{});
const modu = buil.createModule(.{ .root_source_file = buil.path("mr-main-root.zig"), .target = targ, .optimize = opti, .link_libc = false });
const exez = buil.addExecutable(.{ .name = "accch-agen-cust-cars-hond", .root_module = modu }); buil.installArtifact(exez);
const test_runz = buil.addRunArtifact(buil.addTest(.{ .root_module = modu }));
buil.step("test", "Run unit tests").dependOn(&test_runz.step);
}
