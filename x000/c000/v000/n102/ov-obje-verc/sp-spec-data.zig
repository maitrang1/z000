pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ov-obje-verc"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ov-obje-verc <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Vercel Blob read-write token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://blob.vercel-storage.com/?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "x-api-version", "7" } }, .pick = "blobs|pathname,url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://blob.vercel-storage.com/?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "x-api-version", "7" } }, .pick = "" };
