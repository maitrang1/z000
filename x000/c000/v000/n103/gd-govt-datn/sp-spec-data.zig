pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gd-govt-datn"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gd-govt-datn <read|stat> <path> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "data.go.kr service key; path from the dataset page";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.odcloud.kr/api/${r1}?serviceKey=${key}&page=1&perPage=5", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.odcloud.kr/api/15077756/v1/vaccine-stat?serviceKey=${key}&perPage=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
