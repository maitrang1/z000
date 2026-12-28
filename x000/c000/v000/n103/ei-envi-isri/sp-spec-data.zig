pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ei-envi-isri"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ei-envi-isri <read|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://rest.isric.org/soilgrids/v2.0/properties/query?lat=${n1}&lon=${n2}&property=phh2o&depth=0-5cm&value=mean", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://rest.isric.org/soilgrids/v2.0/properties/layers", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
