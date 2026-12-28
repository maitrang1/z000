pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "uz-urls-zero"; pub const verb = "make"; pub const argn: usize = 1; pub const send = true;
pub const usag = "uz-urls-zero <make|stat> <link> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://0x0.st/", .body = "--z000part\r\ncontent-disposition: form-data; name=\"shorten\"\r\n\r\n${1}\r\n--z000part--\r\n", .ctyp = "multipart/form-data; boundary=z000part", .heds = &.{ .{ "user-agent", "z000-urls" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://0x0.st/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-urls" } }, .pick = "" };
