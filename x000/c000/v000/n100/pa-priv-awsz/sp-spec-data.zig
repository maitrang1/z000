pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pa-priv-awsz"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pa-priv-awsz <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "AWS key as ACCESS_ID:SECRET on one line";
pub const defs = [_][2][]const u8{ .{ "regn", "us-east-1" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://comprehend.${regn}.amazonaws.com/", .body = "{\"Text\":\"${1}\",\"LanguageCode\":\"en\"}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "Comprehend_20171127.DetectPiiEntities" } }, .pick = "Entities|Type,Score,BeginOffset,EndOffset" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://comprehend.${regn}.amazonaws.com/", .body = "{\"MaxResults\":1}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "Comprehend_20171127.ListEndpoints" } }, .pick = "" };
pub const serv = "comprehend"; pub const regn = "${regn}";
