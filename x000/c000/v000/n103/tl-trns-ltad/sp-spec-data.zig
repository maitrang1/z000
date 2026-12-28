pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tl-trns-ltad"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tl-trns-ltad <read|stat> <stop> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "LTA DataMall account key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://datamall2.mytransport.sg/ltaodataservice/v3/BusArrival?BusStopCode=${n1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "AccountKey", "${key}" } }, .pick = "Services|ServiceNo,NextBus.EstimatedArrival" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://datamall2.mytransport.sg/ltaodataservice/v3/BusArrival?BusStopCode=83139", .body = "", .ctyp = "application/json", .heds = &.{ .{ "AccountKey", "${key}" } }, .pick = "" };
