pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wo-weat-open"; pub const verb = "fore"; pub const argn: usize = 2; pub const send = false;
pub const usag = "wo-weat-open <fore|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.open-meteo.com/v1/forecast?latitude=${n1}&longitude=${n2}&current=temperature_2m,weather_code,wind_speed_10m", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "current" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.open-meteo.com/v1/forecast?latitude=0&longitude=0&current=temperature_2m", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
