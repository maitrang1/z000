const reqs = @import("rq-reqs-make.zig"); pub const name = "po-plat-ownk"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "yaml", .meth = .emit, .help = "name imag port", .argn = 3, .body = "apiVersion: apps/v1\nkind: Deployment\nmetadata: {name: {{1}}}\nspec:\n  selector: {matchLabels: {app: {{1}}}}\n  template:\n    metadata: {labels: {app: {{1}}}}\n    spec:\n      containers:\n        - {name: {{1}}, image: \"{{2}}\", ports: [{containerPort: {{3}}}]}\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "file", .argn = 1, .body = "kubectl apply -f {{1}}\n", .kind = .text } };
