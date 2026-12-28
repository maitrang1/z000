pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dg-docu-goog"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "dg-docu-goog <read|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google Cloud API key (Vision API on)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://vision.googleapis.com/v1/images:annotate?key=${key}", .body = "{\"requests\":[{\"image\":{\"content\":\"${f1}\"},\"features\":[{\"type\":\"DOCUMENT_TEXT_DETECTION\"}]}]}", .ctyp = "application/json", .heds = &.{}, .pick = "responses.0.fullTextAnnotation.text" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://vision.googleapis.com/$discovery/rest?version=v1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
