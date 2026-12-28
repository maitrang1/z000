pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sg-scre-gote"; pub const verb = "shot"; pub const argn: usize = 2; pub const send = false;
pub const usag = "sg-scre-gote <shot|stat> <link> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:3000" } };
pub const call: Call = .{ .meth = .POST, .urlz = "${base}/forms/chromium/screenshot/url", .body = "--z000part\r\ncontent-disposition: form-data; name=\"url\"\r\n\r\n${1}\r\n--z000part--\r\n", .ctyp = "multipart/form-data; boundary=z000part", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/health", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
