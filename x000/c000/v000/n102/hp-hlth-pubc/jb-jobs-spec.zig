const reqs = @import("rq-reqs-make.zig"); pub const name = "hp-hlth-pubc"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://pubchem.ncbi.nlm.nih.gov/rest/pug/compound/name/water/cids/JSON", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://pubchem.ncbi.nlm.nih.gov/rest/pug/compound/name/{{1}}/property/MolecularFormula,MolecularWeight,IUPACName/JSON", .pick = "PropertyTable.Properties[]" }, .{ .name = "syns", .meth = .get, .help = "name", .argn = 1, .urlz = "https://pubchem.ncbi.nlm.nih.gov/rest/pug/compound/name/{{1}}/synonyms/JSON" } };
