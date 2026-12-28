pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "qg-qrco-goog"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "qg-qrco-goog <read|stat> <isbn> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google Books API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.googleapis.com/books/v1/volumes?q=isbn:${n1}&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "items|volumeInfo.title,volumeInfo.authors.0" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.googleapis.com/books/v1/volumes?q=isbn:9780140328721&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
