pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fa-file-adob"; pub const verb = "pdfz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "fa-file-adob <pdfz|stat> <file> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Adobe PDF Services CLIENT_ID:SECRET";
pub const defs = [_][2][]const u8{ .{ "mime", "application/vnd.openxmlformats-officedocument.wordprocessingml.document" }, .{ "keys", "ke-keys.txt" } };
