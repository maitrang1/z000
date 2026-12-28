pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "en-envi-noan"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "en-envi-noan <read|stat> <stan> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.tidesandcurrents.noaa.gov/api/prod/datagetter?station=${1}&product=water_level&datum=MLLW&time_zone=gmt&units=metric&format=json&date=latest", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data|t,v" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.tidesandcurrents.noaa.gov/api/prod/datagetter?station=9414290&product=water_level&datum=MLLW&time_zone=gmt&units=metric&format=json&date=latest", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
