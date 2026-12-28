const reqs = @import("rq-reqs-make.zig"); pub const name = "dd-docs-dcsr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "name", .argn = 1, .body = "npx create-docusaurus@latest {{1}} classic --typescript\ncd {{1}} && npm run build\n", .kind = .text }, .{ .name = "conf", .meth = .emit, .help = "name link base", .argn = 3, .body = "export default {\n  title: \"{{1}}\",\n  url: \"{{2}}\",\n  baseUrl: \"{{3}}\",\n  presets: [[\"classic\", { blog: false }]],\n};\n", .kind = .text } };
