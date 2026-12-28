const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ca-cert-awsz";
pub const host = "acm.{regn}.amazonaws.com";
pub const auth = "awsz|acm";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "POST", .path = "/", .body = "{}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "CertificateManager.ListCertificates" } }, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "show", .argn = 1, .helpz = "carn", .meth = "POST", .path = "/", .body = "{\"CertificateArn\":\"{1}\"}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "CertificateManager.DescribeCertificate" } }, .argv = &.{}, .need = &.{}, .anon = false } };
