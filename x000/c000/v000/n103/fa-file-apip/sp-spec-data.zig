pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fa-file-apip"; pub const verb = "conv"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fa-file-apip <conv|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Api2Pdf API key; uses your credit";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://v2.api2pdf.com/chrome/pdf/url", .body = "{\"url\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "FileUrl" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://v2.api2pdf.com/balance", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };
