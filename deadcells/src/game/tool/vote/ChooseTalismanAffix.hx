// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class ChooseTalismanAffix extends tool.TwitchVote {
    @:s public var affixes: Array<Data.Affix>;
    @:s public var type: tool.vote.VoteAffixType;

    public function new(type: tool.vote.VoteAffixType) {
        super();
        this.type = type;
        this.showPct = false;
        this.longVoteLabels = true;
        super.setDesc(Lang.t._("Amélioration permanente du joueur :"));
        this.affixes = ([] : Array<Data.Affix>);
        var talisman: tool.InventItem = pr.Game.ME.hero.inventory.getTalisman();
        var i: Int;
        var a: Data.Affix;
        switch (type) {
            case Affix:
                var affixes: Array<Data.Affix> = ([] : Array<Data.Affix>);
                var n: Int = 0;
                var affixAll: Array<Data.Affix> = ((Data.affix.all));
                while (true) {
                    if (n >= affixAll.length) {
                        break;
                    }
                    var affixAll2: Data.Affix = affixAll[n];
                    n++;
                    if (affixAll2.pickForTwitch && talisman.canReceiveAffix(affixAll2.id.toString())) {
                        affixes.push(affixAll2);
                    }
                }
                var pool: Array<Data.Affix> = affixes;
                i = 0;
                while (i < Std.int(cast Const.value0("TwitchTalismanOptions"))) {
                    if (pool.length <= 0) {
                        break;
                    }
                    a = pool.splice(Std.random(pool.length), 1)[0];
                    this.affixes.push(a);
                    var string: String;
                    string = Std.string(i + 1);
                    super.addVoteOption(string, talisman.getAffixDesc(a.id.toString()), null);
                    i++;
                }
            case Tier:
                i = 0;
                var k: String = "BrutalityUp";
                a = Data.affix.byId.get(k);
                this.affixes.push(a);
                super.addVoteOption(Std.string(i + 1), talisman.getAffixDesc(a.id.toString()), null);
                i++;
                k = "TacticUp";
                a = Data.affix.byId.get(k);
                this.affixes.push(a);
                super.addVoteOption(Std.string(i + 1), talisman.getAffixDesc(a.id.toString()), null);
                i++;
                k = "SurvivalUp";
                a = Data.affix.byId.get(k);
                this.affixes.push(a);
                super.addVoteOption(Std.string(i + 1), talisman.getAffixDesc(a.id.toString()), null);
                i++;
        }
        super.setForcedInitS(99999.0);
    }

    public override function isSuspended(): Bool {
        for (e in pr.Game.ME.twitchVotes) {
            if (Std.is(e, tool.vote.ChooseTalismanAffix)) {
                return e != this;
            }
        }
        return super.isSuspended();
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t._("QUEL SERA LE PROCHAIN BONUS PERMANENT ACCORDÉ AU JOUEUR ?"));
        if (this.firstVoter != null) {
            super.send(Lang.t._("@::user:: a voté en premier.",{ user: this.firstVoter }));
        }
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function onExpire(): Void {
        super.onExpire();
        var v1: Int = super.getVoteCount("1");
        var v2: Int = super.getVoteCount("2");
        var v3: Int = super.getVoteCount("3");
        var result: Int = (v2 < v1 && v3 < v1 ? 1 : (v1 < v2 && v3 < v2 ? 2 : (v1 < v3 && v2 < v3 ? 3 : -1)));
        if (result < 0) {
            if (v1 == v2 && v2 == v3) {
                result = 1 + Std.random(3);
            } else {
                if (v1 == v2) {
                    result = 1 + Std.random(2);
                } else {
                    if (v2 == v3) {
                        result = 2 + Std.random(2);
                    } else {
                        result = (Std.random(2) == 0 ? 1 : 3);
                    }
                }
            }
        }
        var a: Data.Affix = this.affixes[result - 1];
        var talisman: tool.InventItem = pr.Game.ME.hero.inventory.getTalisman();
        talisman.addAffix(a.id.toString(), true);
        pr.Game.ME.log.twitch(talisman.getAffixDesc(a.id.toString()), Lang.t._("Votre talisman a été amélioré :"), 11255493, Assets.getItem("TwitchTalisman"));
        pr.Game.ME.hero.onEquipedItemsChange(true);
    }
}
