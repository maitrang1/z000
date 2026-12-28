pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "em-educ-mood"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "em-educ-mood <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Moodle web service token; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/webservice/rest/server.php?wstoken=${key}&wsfunction=core_course_get_courses&moodlewsrestformat=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|id,fullname" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/webservice/rest/server.php?wstoken=${key}&wsfunction=core_webservice_get_site_info&moodlewsrestformat=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
