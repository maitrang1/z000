pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "va-virt-awsz"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "va-virt-awsz <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "AWS key as ACCESS_ID:SECRET on one line";
pub const defs = [_][2][]const u8{ .{ "regn", "us-east-1" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://ec2.${regn}.amazonaws.com/?Action=DescribeInstances&Version=2016-11-15", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://ec2.${regn}.amazonaws.com/?Action=DescribeRegions&Version=2016-11-15", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const serv = "ec2"; pub const regn = "${regn}";
