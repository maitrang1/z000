pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ic-imag-clon"; pub const verb = "push"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ic-imag-clon <push|stat> <file> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set cldn and an unsigned upload preset in pres";
pub const defs = [_][2][]const u8{ .{ "cldn", "" }, .{ "pres", "" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.cloudinary.com/v1_1/${cldn}/image/upload", .body = "upload_preset=${pres}&file=data%3Aimage%2Fpng%3Bbase64%2C${f1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "secure_url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://res.cloudinary.com/${cldn}/image/upload/sample.jpg", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
