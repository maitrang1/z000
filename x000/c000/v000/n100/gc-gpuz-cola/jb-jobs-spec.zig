const reqs = @import("rq-reqs-make.zig"); pub const name = "gc-gpuz-cola"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "command", .argn = 1, .body = "{\"nbformat\":4,\"nbformat_minor\":5,\"metadata\":{\"accelerator\":\"GPU\"},\"cells\":[{\"cell_type\":\"code\",\"metadata\":{},\"execution_count\":null,\"outputs\":[],\"source\":[\"!nvidia-smi\\n\",\"!{{1}}\"]}]}", .kind = .text } };
