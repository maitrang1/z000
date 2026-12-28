pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tma-text-mine-azur"; pub const verb = "mine"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tma-text-mine-azur <mine|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Azure Language resource key; set host in ac-conf.json";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/language/:analyze-text?api-version=2023-04-01", .body = "{\"kind\":\"KeyPhraseExtraction\",\"analysisInput\":{\"documents\":[{\"id\":\"1\",\"language\":\"en\",\"text\":\"${1}\"}]}}", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" } }, .pick = "results.documents.0.keyPhrases" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/language/analyze-text/jobs?api-version=2023-04-01", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" } }, .pick = "" };
