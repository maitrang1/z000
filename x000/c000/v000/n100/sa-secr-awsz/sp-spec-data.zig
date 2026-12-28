pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sa-secr-awsz"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sa-secr-awsz <read|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "AWS key as ACCESS_ID:SECRET on one line";
pub const defs = [_][2][]const u8{ .{ "regn", "us-east-1" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://ssm.${regn}.amazonaws.com/", .body = "{\"Name\":\"${1}\",\"WithDecryption\":true}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "AmazonSSM.GetParameter" } }, .pick = "Parameter.Value" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://ssm.${regn}.amazonaws.com/", .body = "{\"MaxResults\":1}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "AmazonSSM.DescribeParameters" } }, .pick = "" };
pub const serv = "ssm"; pub const regn = "${regn}";
