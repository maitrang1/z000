const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "rp-rank-pine";
pub const host = "api.pinecone.io";
pub const auth = "head|api-key";
pub const heds: []const [2][]const u8 = &.{ .{ "x-pinecone-api-version", "2025-10" } };
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "rank", .argn = 2, .helpz = "qury docs", .meth = "POST", .path = "/rerank", .body = "{\"model\":\"bge-reranker-v2-m3\",\"query\":\"{1}\",\"documents\":{+2}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };
