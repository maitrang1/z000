pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rg-rout-geoa"; pub const verb = "rout"; pub const argn: usize = 2; pub const send = false;
pub const usag = "rg-rout-geoa <rout|stat> <from> <dest> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Geoapify API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.geoapify.com/v1/routing?waypoints=${r1}%7C${r2}&mode=drive&apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "features.0.properties|distance,time" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.geoapify.com/v1/routing?waypoints=21.0,105.8%7C21.1,105.9&mode=drive&apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
