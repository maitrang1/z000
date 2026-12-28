pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fm-food-meal"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fm-food-meal <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.themealdb.com/api/json/v1/1/search.php?s=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "meals|strMeal,strArea" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.themealdb.com/api/json/v1/1/categories.php", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
