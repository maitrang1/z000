pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ss-subd-supa"; pub const verb = "chek"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ss-subd-supa <chek|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Supabase anon key; set prjc";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${prjc}.supabase.co/auth/v1/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${prjc}.supabase.co/auth/v1/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" } }, .pick = "" };
