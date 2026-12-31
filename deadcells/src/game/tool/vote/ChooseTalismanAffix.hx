// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class ChooseTalismanAffix extends tool.Cooldown.TwitchVote {
    @:s public var affixes: Array<{ var allowStacking: Bool; var bonusItem: Array<{ var item: String; }>; var chance: Int; var color: Null<Int>; var commonProps: { var isBadAffix: Null<Bool>; var isDmgAffix: Null<Bool>; var notInScoring: Null<Bool>; var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; var desc: String; var forbiddenAffixes: Array<{ var affix: String; }>; var forbiddenItem: Array<{ var item: String; }>; var forbiddenTags: Array<{ var tag: String; }>; var group: Int; var icon: { var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; var props: { var aoeDuration: Null<Float>; var coolDown: Null<Float>; var count: Null<Int>; var dps: Null<Int>; var duration: Null<Float>; var duration2: Null<Float>; var item: String; var multiplier: Null<Float>; var power: Dynamic; var power2: Dynamic; var prct: Null<Float>; var prct2: Null<Float>; var radius: Null<Float>; }; var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; var synergy: Array<{ var tag: String; var trigger: Bool; }>; }>;
    @:s public var type: tool.vote.VoteAffixType;

    public function new(type: tool.vote.VoteAffixType) {
        super();
        this.type = type;
        this.showPct = false;
        this.longVoteLabels = true;
        super.setDesc(GetText.inlineL113(Lang.t, "Amélioration permanente du joueur :", null));
        this.affixes = ([] : Array<Rows.AffixRow2>);
        var talisman: tool.InventItem = pr.Game.ME.hero.inventory.getTalisman();
        var i: Int;
        var a: Rows.AffixRow2;
        switch (type) {
            case Affix:
                var affixes: Array<Rows.AffixRow2> = ([] : Array<Rows.AffixRow2>);
                var n: Int = 0;
                var affixAll: Array<Rows.AffixRow2> = (cast (Data.affix.all));
                while (true) {
                    if (n >= affixAll.length) {
                        break;
                    }
                    var affixAll2: Rows.AffixRow2;
                    affixAll2 = affixAll[n];
                    n++;
                    if (affixAll2.pickForTwitch && talisman.canReceiveAffix(affixAll2.id)) {
                        affixes.push(affixAll2);
                    }
                }
                var pool: Array<Rows.AffixRow2> = affixes;
                i = 0;
                while (i < Std.int(cast 0)) {
                    if (pool.length <= 0) {
                        break;
                    }
                    a = pool.splice(Std.random(pool.length), 1)[0];
                    this.affixes.push(a);
                    var string: String;
                    string = Std.string(i + 1);
                    super.addVoteOption(string, talisman.getAffixDesc(a.id), null);
                    i++;
                }
            case Tier:
                i = 0;
                var k: String = "BrutalityUp";
                a = Data.affix.byId.get(k);
                this.affixes.push(a);
                super.addVoteOption(Std.string(i + 1), talisman.getAffixDesc(a.id), null);
                i++;
                k = "TacticUp";
                a = Data.affix.byId.get(k);
                this.affixes.push(a);
                super.addVoteOption(Std.string(i + 1), talisman.getAffixDesc(a.id), null);
                i++;
                k = "SurvivalUp";
                a = Data.affix.byId.get(k);
                this.affixes.push(a);
                super.addVoteOption(Std.string(i + 1), talisman.getAffixDesc(a.id), null);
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
        super.send(GetText.inlineL113(Lang.t, "QUEL SERA LE PROCHAIN BONUS PERMANENT ACCORDÉ AU JOUEUR ?", null));
        if (this.firstVoter != null) {
            super.send(GetText.inlineL113(Lang.t, "@::user:: a voté en premier.", { _user: this.firstVoter }));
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
        var a: Rows.AffixRow2 = this.affixes[result - 1];
        var talisman: tool.InventItem = pr.Game.ME.hero.inventory.getTalisman();
        talisman.addAffix(a.id, true);
        pr.Game.ME.log.twitch(talisman.getAffixDesc(a.id), GetText.inlineL113(Lang.t, "Votre talisman a été amélioré :", null), 11255493, Assets.getItem("TwitchTalisman"));
        pr.Game.ME.hero.onEquipedItemsChange(true);
    }
}
