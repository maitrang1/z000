pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "am-airq-moen"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "am-airq-moen <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "MOENV Taiwan API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://data.moenv.gov.tw/api/v2/aqx_p_432?api_key=${key}&limit=10&format=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://data.moenv.gov.tw/api/v2/aqx_p_432?api_key=${key}&limit=10&format=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
