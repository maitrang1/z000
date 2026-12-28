pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dsg-data-sync-goog"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "dsg-data-sync-goog <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token; set prjc";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "regn", "us-central1" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://dataform.googleapis.com/v1beta1/projects/${prjc}/locations/${regn}/repositories", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "repositories|name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://dataform.googleapis.com/v1beta1/projects/${prjc}/locations/${regn}/repositories", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
