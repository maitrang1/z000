pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vs-vect-supa"; pub const verb = "find"; pub const argn: usize = 2; pub const send = false;
pub const usag = "vs-vect-supa <find|stat> <func> <json> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Supabase service key from the project API settings; set prjc";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${prjc}.supabase.co/rest/v1/rpc/${1}", .body = "^2", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" }, .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${prjc}.supabase.co/rest/v1/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" }, .{ "authorization", "Bearer ${key}" } }, .pick = "" };
