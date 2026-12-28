pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "en-envi-noaa"; pub const verb = "read"; pub const argn: usize = 3; pub const send = false;
pub const usag = "en-envi-noaa <read|stat> <stan> <from> <till> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.ncei.noaa.gov/access/services/data/v1?dataset=daily-summaries&stations=${1}&startDate=${2}&endDate=${3}&format=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.ncei.noaa.gov/access/services/data/v1?dataset=daily-summaries&stations=USW00094728&startDate=2025-01-01&endDate=2025-01-01&format=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
