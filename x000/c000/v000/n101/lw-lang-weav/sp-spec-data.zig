pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "lw-lang-weav"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "lw-lang-weav <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "W&B key as api:KEY; set prjc to entity/project";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://trace.wandb.ai/calls/stream_query", .body = "{\"project_id\":\"${prjc}\",\"limit\":10}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://trace.wandb.ai/server_info", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
