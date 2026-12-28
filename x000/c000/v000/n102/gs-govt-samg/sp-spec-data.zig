pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gs-govt-samg"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gs-govt-samg <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SAM.gov API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.sam.gov/entity-information/v3/entities?api_key=${key}&legalBusinessName=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "entityData" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.sam.gov/entity-information/v3/entities?api_key=${key}&ueiSAM=ZQGGHJH74DW7", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
