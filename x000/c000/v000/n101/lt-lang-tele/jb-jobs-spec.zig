const reqs = @import("rq-reqs-make.zig"); pub const name = "lt-lang-tele"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "envz", .meth = .emit, .help = "appn link", .argn = 2, .body = "export OTEL_SERVICE_NAME=\"{{1}}\"\nexport OTEL_EXPORTER_OTLP_ENDPOINT=\"{{2}}\"\nexport OTEL_EXPORTER_OTLP_HEADERS=\"authorization=Bearer $TELEMETRY_TOKEN\"\n", .kind = .text } };
