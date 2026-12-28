const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "vt-vect-turs";
pub const host = "";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "near", .argn = 2, .helpz = "tabl vect", .meth = "POST", .path = "/v2/pipeline", .body = "{\"requests\":[{\"type\":\"execute\",\"stmt\":{\"sql\":\"SELECT *, vector_distance_cos(embedding, vector32(?)) AS dist FROM {+1} ORDER BY dist LIMIT 10\",\"args\":[{\"type\":\"text\",\"value\":\"{2}\"}]}},{\"type\":\"close\"}]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };
