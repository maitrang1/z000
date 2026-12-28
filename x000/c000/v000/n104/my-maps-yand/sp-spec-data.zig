pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "my-maps-yand"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "my-maps-yand <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Yandex Geocoder key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://geocode-maps.yandex.ru/v1/?apikey=${key}&geocode=${1}&format=json&results=5", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://geocode-maps.yandex.ru/v1/?apikey=${key}&geocode=moscow&format=json&results=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
