pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "qq-qrco-qrco"; pub const verb = "make"; pub const argn: usize = 2; pub const send = false;
pub const usag = "qq-qrco-qrco <make|stat> <text> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "QR Code Generator access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.qr-code-generator.com/v1/create?access-token=${key}&qr_code_text=${1}&image_format=SVG", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.qr-code-generator.com/v1/create?access-token=${key}&qr_code_text=hi&image_format=SVG", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
