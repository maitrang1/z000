pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ip-imag-poll"; pub const verb = "draw"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ip-imag-poll <draw|stat> <prompt> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Pollinations key from enter.pollinations.ai";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://gen.pollinations.ai/image/${1}?model=flux", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://gen.pollinations.ai/account/key", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
