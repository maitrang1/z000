pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dp-docu-parn"; pub const verb = "pars"; pub const argn: usize = 1; pub const send = false;
pub const usag = "dp-docu-parn <pars|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Parselyze API key; set tmid";
pub const defs = [_][2][]const u8{ .{ "tmid", "" }, .{ "keys", "ke-keys.txt" } };
pub const murl = "https://api.parselyze.com/v1/documents/parse"; pub const surl = "https://api.parselyze.com/v1/templates"; pub const mfld = "file"; pub const mhed = "x-api-key"; pub const mval = "${key}"; pub const xnam = "templateId"; pub const xval = "${tmid}";
pub const smet = "GET";
