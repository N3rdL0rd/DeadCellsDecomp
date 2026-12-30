// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class NextLevel extends tool.Cooldown.TwitchVote {
    public function new() {
        super();
        this.showPct = true;
        this.blinkOnVote = false;
        this.longVoteLabels = true;
        this.locksTwitchDoor = false;
        super.setForcedInitS(99999.0);
        super.setDesc(GetText.inlineL113(Lang.t, "Ou voudriez-vous aller ensuite ?", null));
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
            var byId2: haxe.ds.StringMap<Dynamic> = dataLevel.byId;
            var get2: Dynamic = byId2.get(eid);
            var inf: Rows.LevelRow2;
            inf = get2;
            var label = "L" + i;
            super.addVoteOption(label, Lang.t.get(inf.name, null), inf.id);
            super.addAlias("l" + i, "L" + i);
            i++;
        }
    }

    public static function isBestLevelId(lid: String): Bool {
        if (pr.Game.ME == null || pr.Game.ME.destroyed) {
            return false;
        }
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (v in twitchVotes2) {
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
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (v in twitchVotes2) {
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
        super.send(GetText.inlineL113(Lang.t, "QUEL NIVEAU APRÈS CELUI-CI ?", null));
        if (this.firstVoter != null) {
            super.send(GetText.inlineL113(Lang.t, "@::user:: a voté en premier.", { _user: this.firstVoter }));
        }
        super.sendChoices();
    }

    public override function renderTime(): Void {
    }

    public static function __anon_6724(var0: ((String, String) -> Int), var1: Dynamic, var2: Dynamic): Int {
        var var3: String = (var1 == null ? null : Std.string(var1));
        var var4: String = (var2 == null ? null : Std.string(var2));
        return var0(var3, var4);
    }
}
