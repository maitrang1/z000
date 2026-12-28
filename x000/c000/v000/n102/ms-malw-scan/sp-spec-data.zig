pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ms-malw-scan"; pub const verb = "scan"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ms-malw-scan <scan|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Scanii KEY:SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const murl = "https://api-us1.scanii.com/v2.2/files"; pub const surl = "https://api-us1.scanii.com/v2.2/ping"; pub const mfld = "file"; pub const mhed = "authorization"; pub const mval = "Basic ${basic}"; pub const xnam = ""; pub const xval = "";
pub const smet = "GET";
