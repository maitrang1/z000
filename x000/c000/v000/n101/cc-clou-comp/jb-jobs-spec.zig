const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-clou-comp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "name clas", .argn = 2, .body = "class {{2}} extends HTMLElement {\n  connectedCallback() { this.attachShadow({mode: \"open\"}).innerHTML = \"<slot></slot>\"; }\n}\ncustomElements.define(\"{{1}}\", {{2}});\n", .kind = .text }, .{ .name = "link", .meth = .emit, .body = "https://components.studio/\n", .kind = .text } };
