pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ta-time-awsz"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ta-time-awsz <list|stat> <nspc> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "AWS key as ACCESS_ID:SECRET on one line";
pub const defs = [_][2][]const u8{ .{ "regn", "us-east-1" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://monitoring.${regn}.amazonaws.com/", .body = "Action=ListMetrics&Version=2010-08-01&Namespace=${1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://monitoring.${regn}.amazonaws.com/", .body = "Action=ListMetrics&Version=2010-08-01", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "" };
pub const serv = "monitoring"; pub const regn = "${regn}";
