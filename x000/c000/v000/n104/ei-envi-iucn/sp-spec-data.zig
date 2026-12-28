pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ei-envi-iucn"; pub const verb = "find"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ei-envi-iucn <find|stat> <genu> <spec> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "IUCN Red List API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.iucnredlist.org/api/v4/taxa/scientific_name?genus_name=${1}&species_name=${2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.iucnredlist.org/api/v4/information/api_version", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };
