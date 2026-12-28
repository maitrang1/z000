pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ee-envi-embe"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ee-envi-embe <read|stat> <ctry> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Ember API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.ember-energy.org/v1/electricity-generation/yearly?entity_code=${1}&start_date=2024&api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data|date,series,generation_twh" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.ember-energy.org/v1/electricity-generation/yearly?entity_code=VNM&start_date=2024&api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
