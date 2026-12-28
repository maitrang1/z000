pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ss-serv-supa"; pub const verb = "call"; pub const argn: usize = 2; pub const send = true;
pub const usag = "ss-serv-supa <call|stat> <func> <json> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Supabase service key from the project API settings; set prjc";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${prjc}.supabase.co/functions/v1/${1}", .body = "^2", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" }, .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${prjc}.supabase.co/auth/v1/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" }, .{ "authorization", "Bearer ${key}" } }, .pick = "" };
