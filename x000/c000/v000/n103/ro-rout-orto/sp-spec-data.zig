pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ro-rout-orto"; pub const verb = "rout"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ro-rout-orto <rout|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install ortools; file = JSON distance matrix of integers";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import json,sys\nfrom ortools.constraint_solver import pywrapcp\nm=json.load(open(sys.argv[1]))\nx=pywrapcp.RoutingIndexManager(len(m),1,0)\nr=pywrapcp.RoutingModel(x)\nr.SetArcCostEvaluatorOfAllVehicles(r.RegisterTransitCallback(lambda a,b:m[x.IndexToNode(a)][x.IndexToNode(b)]))\ns=r.Solve()\ni=r.Start(0)\nt=[]\nwhile not r.IsEnd(i):\n t.append(x.IndexToNode(i))\n i=s.Value(r.NextVar(i))\nprint(t,s.ObjectiveValue())", "${1}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import ortools" };
