pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ms-mail-smtp"; pub const verb = "send"; pub const argn: usize = 3; pub const send = true;
pub const usag = "ms-mail-smtp <send|stat> <addr> <subj> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SMTP2GO API key; set from";
pub const defs = [_][2][]const u8{ .{ "from", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.smtp2go.com/v3/email/send", .body = "{\"sender\":\"${from}\",\"to\":[\"${1}\"],\"subject\":\"${2}\",\"text_body\":\"${3}\"}", .ctyp = "application/json", .heds = &.{ .{ "X-Smtp2go-Api-Key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.smtp2go.com/v3/stats/email_summary", .body = "{}", .ctyp = "application/json", .heds = &.{ .{ "X-Smtp2go-Api-Key", "${key}" } }, .pick = "" };
