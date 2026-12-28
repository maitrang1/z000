pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "os-obje-supa"; pub const verb = "pull"; pub const argn: usize = 2; pub const send = false;
pub const usag = "os-obje-supa <pull|stat> <path> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Supabase service key from the project API settings; set prjc";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "buck", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${prjc}.supabase.co/storage/v1/object/${buck}/${r1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" }, .{ "authorization", "Bearer ${key}" } }, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${prjc}.supabase.co/storage/v1/bucket", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" }, .{ "authorization", "Bearer ${key}" } }, .pick = "" };
