pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ec-econ-comt"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ec-econ-comt <read|stat> <ctry> <year> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "UN Comtrade subscription key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://comtradeapi.un.org/data/v1/get/C/A/HS?reporterCode=${n1}&period=${n2}&cmdCode=TOTAL&flowCode=X&partnerCode=0", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" } }, .pick = "data|period,primaryValue" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://comtradeapi.un.org/data/v1/get/C/A/HS?reporterCode=704&period=2023&cmdCode=TOTAL&flowCode=X&partnerCode=0", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" } }, .pick = "" };
