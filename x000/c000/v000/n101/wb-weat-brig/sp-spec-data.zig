pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wb-weat-brig"; pub const verb = "fore"; pub const argn: usize = 2; pub const send = false;
pub const usag = "wb-weat-brig <fore|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.brightsky.dev/current_weather?lat=${n1}&lon=${n2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "weather" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.brightsky.dev/current_weather?lat=52.5&lon=13.4", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
