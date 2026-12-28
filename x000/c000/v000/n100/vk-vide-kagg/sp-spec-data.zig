pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vk-vide-kagg"; pub const verb = "stts"; pub const argn: usize = 2; pub const send = false;
pub const usag = "vk-vide-kagg <stts|stat> <user> <slug> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Kaggle USERNAME:KEY from kaggle.com settings";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.kaggle.com/api/v1/kernels/status?userName=${1}&kernelSlug=${2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.kaggle.com/api/v1/kernels/list?pageSize=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
