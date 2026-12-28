pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "st-smsz-text"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "st-smsz-text <send|stat> <phon> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Textbelt key (textbelt for the 1 free daily text)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://textbelt.com/text", .body = "phone=${1}&message=${2}&key=${key}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://textbelt.com/quota/${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
