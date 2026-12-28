pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ua-user-awsz"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ua-user-awsz <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "AWS key as ACCESS_ID:SECRET on one line";
pub const defs = [_][2][]const u8{ .{ "regn", "us-east-1" }, .{ "pool", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://cognito-idp.${regn}.amazonaws.com/", .body = "{\"UserPoolId\":\"${pool}\",\"Limit\":20}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "AWSCognitoIdentityProviderService.ListUsers" } }, .pick = "Users|Username,UserStatus" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://cognito-idp.${regn}.amazonaws.com/", .body = "{\"MaxResults\":1}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "AWSCognitoIdentityProviderService.ListUserPools" } }, .pick = "" };
pub const serv = "cognito-idp"; pub const regn = "${regn}";
