const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mp-memo-pine";
pub const host = "";
pub const auth = "head|api-key";
pub const heds: []const [2][]const u8 = &.{ .{ "x-pinecone-api-version", "2025-10" } };
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 2, .helpz = "nspc text", .meth = "POST", .path = "/records/namespaces/{1}/search", .body = "{\"query\":{\"inputs\":{\"text\":\"{2}\"},\"top_k\":5}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "save", .argn = 3, .helpz = "nspc iden text", .meth = "POST", .path = "/records/namespaces/{1}/upsert", .body = "{\"_id\":\"{2}\",\"chunk_text\":\"{3}\"}\n", .ctyp = "application/x-ndjson", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };
