pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fd-file-docr"; pub const verb = "conv"; pub const argn: usize = 2; pub const send = false;
pub const usag = "fd-file-docr <conv|stat> <link> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "DocRaptor API key; makes test (watermarked) PDFs";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.docraptor.com/docs", .body = "{\"test\":true,\"type\":\"pdf\",\"document_url\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.docraptor.com/doc_logs.json?per_page=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "" };
