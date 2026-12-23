const std = @import("std");
pub fn build(bzzz: *std.Build) void { const modz = bzzz.createModule(.{ .root_source_file = bzzz.path("mc-main-cmdz.zig"), .target = bzzz.standardTargetOptions(.{}), .optimize = bzzz.standardOptimizeOption(.{}) }); bzzz.installArtifact(bzzz.addExecutable(.{ .name = "trl-text-read-ligh", .root_module = modz })); }
