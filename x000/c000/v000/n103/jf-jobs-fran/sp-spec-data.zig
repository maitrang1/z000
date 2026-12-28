pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "jf-jobs-fran"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "jf-jobs-fran <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "France Travail CLIENT_ID:CLIENT_SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.francetravail.io/partenaire/offresdemploi/v2/offres/search?motsCles=${1}&range=0-9", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "resultats|intitule,lieuTravail.libelle" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.francetravail.io/partenaire/offresdemploi/v2/referentiel/metiers", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://entreprise.francetravail.fr/connexion/oauth2/access_token?realm=%2Fpartenaire"; pub const tokb = "grant_type=client_credentials&client_id=${usr}&client_secret=${pwd}&scope=api_offresdemploiv2%20o2dsoffre"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = false;
