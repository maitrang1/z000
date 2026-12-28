pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fs-food-swis"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fs-food-swis <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.webapp.prod.blv.foodcase-services.com/BLV_WebApp_WS/webresources/BLV-api/foods?search=${1}&lang=en&limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|id,foodName" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.webapp.prod.blv.foodcase-services.com/BLV_WebApp_WS/webresources/BLV-api/foods?search=milk&lang=en&limit=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
