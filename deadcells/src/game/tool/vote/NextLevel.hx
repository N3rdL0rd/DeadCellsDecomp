// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class NextLevel extends tool.TwitchVote {
    public function new() {
        super();
        this.showPct = true;
        this.blinkOnVote = false;
        this.longVoteLabels = true;
        this.locksTwitchDoor = false;
        super.setForcedInitS(99999.0);
        super.setDesc(Lang.t._("Ou voudriez-vous aller ensuite ?"));
        var exits: Array<String> = [];
        for (r in pr.Game.ME.curLevel.map.rooms) {
            if (r.exitLevel != null) {
                exits.push(r.exitLevel);
            } else {
                if (r.rType == "BankEntrance") {
                    exits.push("Bank");
                }
            }
        }
        var i: Int = 1;
        exits.sort(function(a: String, b: String) return Reflect.compare(a, b));
        for (eid in exits) {
            var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic> = Data.level;
            var byId: haxe.ds.StringMap<Dynamic> = dataLevel.byId;
            var get2: Dynamic = byId.get(eid);
            var inf: Data.Level;
            inf = get2;
            var label = "L" + i;
            super.addVoteOption(label, Lang.t.get(inf.name, null), inf.id.toString());
            super.addAlias("l" + i, "L" + i);
            i++;
        }
    }

    public static function isBestLevelId(lid: String): Bool {
        if (pr.Game.ME == null || pr.Game.ME.destroyed) {
            return false;
        }
        var twitchVotes: Array<tool.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (v in twitchVotes) {
            if (!v.isSuspended() && Std.is(v, tool.vote.NextLevel)) {
                for (best in v.getBests()) {
                    if (best.value == lid) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public static function isRunning(): Bool {
        if (pr.Game.ME == null || pr.Game.ME.destroyed) {
            return false;
        }
        var twitchVotes: Array<tool.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (v in twitchVotes) {
            if (!v.isSuspended() && Std.is(v, tool.vote.NextLevel)) {
                return true;
            }
        }
        return false;
    }

    public static function countExits(l: pr.Level): Int {
        var n: Int = 0;
        for (r in l.map.rooms) {
            if (r.exitLevel != null) {
                n++;
            }
        }
        return n;
    }

    public override function isSuspended(): Bool {
        for (e in pr.Game.ME.twitchVotes) {
            if (Std.is(e, tool.vote.BecomeChicken)) {
                return true;
            }
        }
        return super.isSuspended();
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t._("QUEL NIVEAU APRÈS CELUI-CI ?"));
        if (this.firstVoter != null) {
            super.send(Lang.t._("@::user:: a voté en premier.",{ user: this.firstVoter }));
        }
        super.sendChoices();
    }

    public override function renderTime(): Void {
    }
}
