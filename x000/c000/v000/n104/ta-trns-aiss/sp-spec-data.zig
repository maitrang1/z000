pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ta-trns-aiss"; pub const verb = "open"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ta-trns-aiss <open|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install websocat; send your subscribe JSON on stdin";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "websocat", "-n1", "wss://stream.aisstream.io/v0/stream" };
pub const statv = [_][]const u8{ "websocat", "--version" };
