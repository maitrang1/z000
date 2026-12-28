const reqs = @import("rq-reqs-make.zig"); pub const name = "tn-time-noda"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "zone", .argn = 1, .body = "using NodaTime;\nvar zone = DateTimeZoneProviders.Tzdb[\"{{1}}\"];\nSystem.Console.WriteLine(SystemClock.Instance.GetCurrentInstant().InZone(zone));\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .body = "dotnet new console && dotnet add package NodaTime && dotnet run\n", .kind = .text } };
