pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "lm-lang-mlfl"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "lm-lang-mlfl <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Databricks token; set host to your workspace";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/api/2.0/mlflow/experiments/search?max_results=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "experiments|experiment_id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/2.0/mlflow/experiments/search?max_results=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
