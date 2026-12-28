const reqs = @import("rq-reqs-make.zig"); pub const name = "ds-dict-syms"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "python3\n-c\nimport symspellpy;print(symspellpy.__version__)", .kind = .text }, .{ .name = "spel", .meth = .exec, .help = "dict word", .argn = 2, .body = "python3\n-c\nimport sys\nfrom symspellpy import SymSpell,Verbosity\ns=SymSpell();s.load_dictionary(sys.argv[1],0,1)\nfor r in s.lookup(sys.argv[2],Verbosity.CLOSEST,max_edit_distance=2): print(r.term)\n{{1}}\n{{2}}", .kind = .text } };
