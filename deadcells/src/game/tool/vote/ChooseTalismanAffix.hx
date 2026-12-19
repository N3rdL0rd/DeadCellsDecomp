// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class ChooseTalismanAffix extends tool.Cooldown.TwitchVote {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.ChooseTalismanAffix);

    public var affixes: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }>;
    public var type: tool.vote.VoteAffixType;

    public function new(type: tool.vote.VoteAffixType) {
        super();
        this.type = type;
        this.showPct = false;
        this.longVoteLabels = true;
        super.setDesc(GetText.inlineL113(Lang.t, "Amélioration permanente du joueur :", null));
        this.affixes = ([] : Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }>);
        var talisman: tool.InventItem = pr.Game.ME.hero.inventory.getTalisman();
        var i: Int;
        var a: { var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; };
        switch (type) {
            case Affix:
                var var36: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }> = ([] : Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }>);
                var var37: Int = 0;
                var affixAll: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }> = (cast (Data.affix.all));
                while (true) {
                    if (var37 >= affixAll.length) {
                        break;
                    }
                    var var24: { var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; };
                    var24 = affixAll[var37];
                    var37++;
                    if (var24.pickForTwitch && talisman.canReceiveAffix(var24.id)) {
                        var36.push(var24);
                    }
                }
                var pool: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }> = var36;
                i = 0;
                while (i < Std.int(cast 0)) {
                    if (pool.length <= 0) {
                        break;
                    }
                    a = pool.splice(Std.random(pool.length), 1)[0];
                    this.affixes.push(a);
                    var string2: String;
                    string2 = Std.string(i + 1);
                    super.addVoteOption(string2, talisman.getAffixDesc(a.id), null);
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
        var a: { var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; } = this.affixes[result - 1];
        var talisman: tool.InventItem = pr.Game.ME.hero.inventory.getTalisman();
        talisman.addAffix(a.id, true);
        pr.Game.ME.log.twitch(talisman.getAffixDesc(a.id), GetText.inlineL113(Lang.t, "Votre talisman a été amélioré :", null), 11255493, Assets.getItem("TwitchTalisman"));
        pr.Game.ME.hero.onEquipedItemsChange(true);
    }

    public override function getCLID(): Int {
        return tool.vote.ChooseTalismanAffix.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var affixes2: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }> = cast this.affixes;
        if (affixes2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var44: Int = affixes2.length + 1;
            if (var44 >= 0 && var44 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var44;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var44);
                @:privateAccess out5.pos += 4;
            }
            for (var12 in affixes2) {
                if (var12 == null) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var var86: Int;
                    var86 = 0;
                    if (var12.bonusItem != null) {
                        var86 = var86 | 1;
                    }
                    if (var12.color != null) {
                        var86 = var86 | 2;
                    }
                    if (var12.commonProps != null) {
                        var86 = var86 | 4;
                    }
                    if (var12.desc != null) {
                        var86 = var86 | 8;
                    }
                    if (var12.forbiddenAffixes != null) {
                        var86 = var86 | 16;
                    }
                    if (var12.forbiddenItem != null) {
                        var86 = var86 | 32;
                    }
                    if (var12.forbiddenTags != null) {
                        var86 = var86 | 64;
                    }
                    if (var12.icon != null) {
                        var86 = var86 | 128;
                    }
                    if (var12.id != null) {
                        var86 = var86 | 256;
                    }
                    if (var12.itemRestriction != null) {
                        var86 = var86 | 512;
                    }
                    if (var12.props != null) {
                        var86 = var86 | 1024;
                    }
                    if (var12.requiredTags != null) {
                        var86 = var86 | 2048;
                    }
                    if (var12.synergy != null) {
                        var86 = var86 | 4096;
                    }
                    var var121: Int;
                    var121 = var86 + 1;
                    if (var86 + 1 >= 0 && var86 + 1 < 128) {
                        var out7: haxe.io.BytesBuffer;
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        var b6: hl.Bytes;
                        b6 = (@:privateAccess out7.b);
                        var pos6: Int;
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var121;
                    } else {
                        var out8: haxe.io.BytesBuffer;
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        var b7: hl.Bytes;
                        b7 = (@:privateAccess out8.b);
                        var pos7: Int;
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        var out9: haxe.io.BytesBuffer;
                        out9 = __ctx.out;
                        var pos8: Int;
                        pos8 = (@:privateAccess out9.pos);
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        var b8: hl.Bytes;
                        b8 = (@:privateAccess out9.b);
                        var pos9: Int;
                        pos9 = (@:privateAccess out9.pos);
                        b8.setI32((@:privateAccess out9.pos), var121);
                        var pos10: Int;
                        pos10 = (@:privateAccess out9.pos);
                        @:privateAccess out9.pos += 4;
                    }
                    var var150: Int;
                    var150 = (var12.allowStacking ? 1 : 0);
                    var out10: haxe.io.BytesBuffer;
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    var b9: hl.Bytes;
                    b9 = (@:privateAccess out10.b);
                    var pos11: Int;
                    pos11 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos11 + 1;
                    b9[pos11] = var150;
                    if (var86 & 1 != 0) {
                        var bonusItem2: Array<{ var item: String; }>;
                        bonusItem2 = cast var12.bonusItem;
                        if (bonusItem2 == null) {
                            var out11: haxe.io.BytesBuffer;
                            out11 = __ctx.out;
                            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                                (@:privateAccess out11.__expand(0));
                            }
                            var b10: hl.Bytes;
                            b10 = (@:privateAccess out11.b);
                            var pos12: Int;
                            pos12 = (@:privateAccess out11.pos);
                            @:privateAccess out11.pos = pos12 + 1;
                            b10[pos12] = 0;
                        } else {
                            var length2: Int;
                            length2 = bonusItem2.length;
                            var var174: Int;
                            var174 = bonusItem2.length + 1;
                            if (var174 >= 0 && var174 < 128) {
                                var out12: haxe.io.BytesBuffer;
                                out12 = __ctx.out;
                                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                                    (@:privateAccess out12.__expand(0));
                                }
                                var b11: hl.Bytes;
                                b11 = (@:privateAccess out12.b);
                                var pos13: Int;
                                pos13 = (@:privateAccess out12.pos);
                                @:privateAccess out12.pos = pos13 + 1;
                                b11[pos13] = var174;
                            } else {
                                var out13: haxe.io.BytesBuffer;
                                out13 = __ctx.out;
                                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                                    (@:privateAccess out13.__expand(0));
                                }
                                var b12: hl.Bytes;
                                b12 = (@:privateAccess out13.b);
                                var pos14: Int;
                                pos14 = (@:privateAccess out13.pos);
                                @:privateAccess out13.pos = pos14 + 1;
                                b12[pos14] = 128;
                                var out14: haxe.io.BytesBuffer;
                                out14 = __ctx.out;
                                var pos15: Int;
                                pos15 = (@:privateAccess out14.pos);
                                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                                    (@:privateAccess out14.__expand(0));
                                }
                                var b13: hl.Bytes;
                                b13 = (@:privateAccess out14.b);
                                var pos16: Int;
                                pos16 = (@:privateAccess out14.pos);
                                b13.setI32((@:privateAccess out14.pos), var174);
                                var pos17: Int;
                                pos17 = (@:privateAccess out14.pos);
                                @:privateAccess out14.pos += 4;
                            }
                            for (var24 in bonusItem2) {
                                if (var24 == null) {
                                    var out15: haxe.io.BytesBuffer;
                                    out15 = __ctx.out;
                                    if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                                        (@:privateAccess out15.__expand(0));
                                    }
                                    var b14: hl.Bytes;
                                    b14 = (@:privateAccess out15.b);
                                    var pos18: Int;
                                    pos18 = (@:privateAccess out15.pos);
                                    @:privateAccess out15.pos = pos18 + 1;
                                    b14[pos18] = 0;
                                } else {
                                    var var219: Int;
                                    var219 = 0;
                                    if (var24.item != null) {
                                        var219 = var219 | 1;
                                    }
                                    var var224: Int;
                                    var224 = var219 + 1;
                                    if (var219 + 1 >= 0 && var219 + 1 < 128) {
                                        var out16: haxe.io.BytesBuffer;
                                        out16 = __ctx.out;
                                        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                                            (@:privateAccess out16.__expand(0));
                                        }
                                        var b15: hl.Bytes;
                                        b15 = (@:privateAccess out16.b);
                                        var pos19: Int;
                                        pos19 = (@:privateAccess out16.pos);
                                        @:privateAccess out16.pos = pos19 + 1;
                                        b15[pos19] = var224;
                                    } else {
                                        var out17: haxe.io.BytesBuffer;
                                        out17 = __ctx.out;
                                        if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                                            (@:privateAccess out17.__expand(0));
                                        }
                                        var b16: hl.Bytes;
                                        b16 = (@:privateAccess out17.b);
                                        var pos20: Int;
                                        pos20 = (@:privateAccess out17.pos);
                                        @:privateAccess out17.pos = pos20 + 1;
                                        b16[pos20] = 128;
                                        var out18: haxe.io.BytesBuffer;
                                        out18 = __ctx.out;
                                        var pos21: Int;
                                        pos21 = (@:privateAccess out18.pos);
                                        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                                            (@:privateAccess out18.__expand(0));
                                        }
                                        var b17: hl.Bytes;
                                        b17 = (@:privateAccess out18.b);
                                        var pos22: Int;
                                        pos22 = (@:privateAccess out18.pos);
                                        b17.setI32((@:privateAccess out18.pos), var224);
                                        var pos23: Int;
                                        pos23 = (@:privateAccess out18.pos);
                                        @:privateAccess out18.pos += 4;
                                    }
                                    if (var219 & 1 != 0) {
                                        var item2: String;
                                        item2 = var24.item;
                                        if (item2 == null) {
                                            var out19: haxe.io.BytesBuffer;
                                            out19 = __ctx.out;
                                            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                                                (@:privateAccess out19.__expand(0));
                                            }
                                            var b18: hl.Bytes;
                                            b18 = (@:privateAccess out19.b);
                                            var pos24: Int;
                                            pos24 = (@:privateAccess out19.pos);
                                            @:privateAccess out19.pos = pos24 + 1;
                                            b18[pos24] = 0;
                                        } else {
                                            var ofString2: haxe.io.Bytes;
                                            ofString2 = haxe.io.Bytes.ofString(item2, null);
                                            var length3: Int;
                                            length3 = ofString2.length;
                                            var var268: Int;
                                            var268 = ofString2.length + 1;
                                            if (var268 >= 0 && var268 < 128) {
                                                var out20: haxe.io.BytesBuffer;
                                                out20 = __ctx.out;
                                                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                                                    (@:privateAccess out20.__expand(0));
                                                }
                                                var b19: hl.Bytes;
                                                b19 = (@:privateAccess out20.b);
                                                var pos25: Int;
                                                pos25 = (@:privateAccess out20.pos);
                                                @:privateAccess out20.pos = pos25 + 1;
                                                b19[pos25] = var268;
                                            } else {
                                                var out21: haxe.io.BytesBuffer;
                                                out21 = __ctx.out;
                                                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                                                    (@:privateAccess out21.__expand(0));
                                                }
                                                var b20: hl.Bytes;
                                                b20 = (@:privateAccess out21.b);
                                                var pos26: Int;
                                                pos26 = (@:privateAccess out21.pos);
                                                @:privateAccess out21.pos = pos26 + 1;
                                                b20[pos26] = 128;
                                                var out22: haxe.io.BytesBuffer;
                                                out22 = __ctx.out;
                                                var pos27: Int;
                                                pos27 = (@:privateAccess out22.pos);
                                                if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                                                    (@:privateAccess out22.__expand(0));
                                                }
                                                var b21: hl.Bytes;
                                                b21 = (@:privateAccess out22.b);
                                                var pos28: Int;
                                                pos28 = (@:privateAccess out22.pos);
                                                b21.setI32((@:privateAccess out22.pos), var268);
                                                var pos29: Int;
                                                pos29 = (@:privateAccess out22.pos);
                                                @:privateAccess out22.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                                        }
                                    }
                                }
                            }
                        }
                    }
                    var chance2: Int;
                    chance2 = var12.chance;
                    if (chance2 >= 0 && chance2 < 128) {
                        var out23: haxe.io.BytesBuffer;
                        out23 = __ctx.out;
                        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                            (@:privateAccess out23.__expand(0));
                        }
                        var b22: hl.Bytes;
                        b22 = (@:privateAccess out23.b);
                        var pos30: Int;
                        pos30 = (@:privateAccess out23.pos);
                        @:privateAccess out23.pos = pos30 + 1;
                        b22[pos30] = chance2;
                    } else {
                        var out24: haxe.io.BytesBuffer;
                        out24 = __ctx.out;
                        if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                            (@:privateAccess out24.__expand(0));
                        }
                        var b23: hl.Bytes;
                        b23 = (@:privateAccess out24.b);
                        var pos31: Int;
                        pos31 = (@:privateAccess out24.pos);
                        @:privateAccess out24.pos = pos31 + 1;
                        b23[pos31] = 128;
                        var out25: haxe.io.BytesBuffer;
                        out25 = __ctx.out;
                        var pos32: Int;
                        pos32 = (@:privateAccess out25.pos);
                        if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                            (@:privateAccess out25.__expand(0));
                        }
                        var b24: hl.Bytes;
                        b24 = (@:privateAccess out25.b);
                        var pos33: Int;
                        pos33 = (@:privateAccess out25.pos);
                        b24.setI32((@:privateAccess out25.pos), chance2);
                        var pos34: Int;
                        pos34 = (@:privateAccess out25.pos);
                        @:privateAccess out25.pos += 4;
                    }
                    if (var86 & 2 != 0) {
                        if (var12.color == null) {
                            var out26: haxe.io.BytesBuffer;
                            out26 = __ctx.out;
                            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                                (@:privateAccess out26.__expand(0));
                            }
                            var b25: hl.Bytes;
                            b25 = (@:privateAccess out26.b);
                            var pos35: Int;
                            pos35 = (@:privateAccess out26.pos);
                            @:privateAccess out26.pos = pos35 + 1;
                            b25[pos35] = 0;
                        } else {
                            var out27: haxe.io.BytesBuffer;
                            out27 = __ctx.out;
                            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                                (@:privateAccess out27.__expand(0));
                            }
                            var b26: hl.Bytes;
                            b26 = (@:privateAccess out27.b);
                            var pos36: Int;
                            pos36 = (@:privateAccess out27.pos);
                            @:privateAccess out27.pos = pos36 + 1;
                            b26[pos36] = 1;
                            var color2: Null<Int>;
                            color2 = var12.color;
                            var color3: Int;
                            color3 = cast(var12.color, Int);
                            if (color3 >= 0 && color3 < 128) {
                                var out28: haxe.io.BytesBuffer;
                                out28 = __ctx.out;
                                if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                                    (@:privateAccess out28.__expand(0));
                                }
                                var b27: hl.Bytes;
                                b27 = (@:privateAccess out28.b);
                                var pos37: Int;
                                pos37 = (@:privateAccess out28.pos);
                                @:privateAccess out28.pos = pos37 + 1;
                                b27[pos37] = color3;
                            } else {
                                var out29: haxe.io.BytesBuffer;
                                out29 = __ctx.out;
                                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                    (@:privateAccess out29.__expand(0));
                                }
                                var b28: hl.Bytes;
                                b28 = (@:privateAccess out29.b);
                                var pos38: Int;
                                pos38 = (@:privateAccess out29.pos);
                                @:privateAccess out29.pos = pos38 + 1;
                                b28[pos38] = 128;
                                var out30: haxe.io.BytesBuffer;
                                out30 = __ctx.out;
                                var pos39: Int;
                                pos39 = (@:privateAccess out30.pos);
                                if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                                    (@:privateAccess out30.__expand(0));
                                }
                                var b29: hl.Bytes;
                                b29 = (@:privateAccess out30.b);
                                var pos40: Int;
                                pos40 = (@:privateAccess out30.pos);
                                b29.setI32((@:privateAccess out30.pos), color3);
                                var pos41: Int;
                                pos41 = (@:privateAccess out30.pos);
                                @:privateAccess out30.pos += 4;
                            }
                        }
                    }
                    if (var86 & 4 != 0) {
                        var commonProps2: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; };
                        commonProps2 = var12.commonProps;
                        if (commonProps2 == null) {
                            var out31: haxe.io.BytesBuffer;
                            out31 = __ctx.out;
                            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                                (@:privateAccess out31.__expand(0));
                            }
                            var b30: hl.Bytes;
                            b30 = (@:privateAccess out31.b);
                            var pos42: Int;
                            pos42 = (@:privateAccess out31.pos);
                            @:privateAccess out31.pos = pos42 + 1;
                            b30[pos42] = 0;
                        } else {
                            var var401: Int;
                            var401 = 0;
                            if (commonProps2.isBadAffix != null) {
                                var401 = var401 | 1;
                            }
                            if (commonProps2.isDmgAffix != null) {
                                var401 = var401 | 2;
                            }
                            if (commonProps2.notInScoring != null) {
                                var401 = var401 | 4;
                            }
                            if (commonProps2.syncBetweenPairedItems != null) {
                                var401 = var401 | 8;
                            }
                            var var414: Int;
                            var414 = var401 + 1;
                            if (var401 + 1 >= 0 && var401 + 1 < 128) {
                                var out32: haxe.io.BytesBuffer;
                                out32 = __ctx.out;
                                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                                    (@:privateAccess out32.__expand(0));
                                }
                                var b31: hl.Bytes;
                                b31 = (@:privateAccess out32.b);
                                var pos43: Int;
                                pos43 = (@:privateAccess out32.pos);
                                @:privateAccess out32.pos = pos43 + 1;
                                b31[pos43] = var414;
                            } else {
                                var out33: haxe.io.BytesBuffer;
                                out33 = __ctx.out;
                                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                                    (@:privateAccess out33.__expand(0));
                                }
                                var b32: hl.Bytes;
                                b32 = (@:privateAccess out33.b);
                                var pos44: Int;
                                pos44 = (@:privateAccess out33.pos);
                                @:privateAccess out33.pos = pos44 + 1;
                                b32[pos44] = 128;
                                var out34: haxe.io.BytesBuffer;
                                out34 = __ctx.out;
                                var pos45: Int;
                                pos45 = (@:privateAccess out34.pos);
                                if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                                    (@:privateAccess out34.__expand(0));
                                }
                                var b33: hl.Bytes;
                                b33 = (@:privateAccess out34.b);
                                var pos46: Int;
                                pos46 = (@:privateAccess out34.pos);
                                b33.setI32((@:privateAccess out34.pos), var414);
                                var pos47: Int;
                                pos47 = (@:privateAccess out34.pos);
                                @:privateAccess out34.pos += 4;
                            }
                            if (var401 & 1 != 0) {
                                if (commonProps2.isBadAffix == null) {
                                    var out35: haxe.io.BytesBuffer;
                                    out35 = __ctx.out;
                                    if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                                        (@:privateAccess out35.__expand(0));
                                    }
                                    var b34: hl.Bytes;
                                    b34 = (@:privateAccess out35.b);
                                    var pos48: Int;
                                    pos48 = (@:privateAccess out35.pos);
                                    @:privateAccess out35.pos = pos48 + 1;
                                    b34[pos48] = 0;
                                } else {
                                    var out36: haxe.io.BytesBuffer;
                                    out36 = __ctx.out;
                                    if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                                        (@:privateAccess out36.__expand(0));
                                    }
                                    var b35: hl.Bytes;
                                    b35 = (@:privateAccess out36.b);
                                    var pos49: Int;
                                    pos49 = (@:privateAccess out36.pos);
                                    @:privateAccess out36.pos = pos49 + 1;
                                    b35[pos49] = 1;
                                    var isBadAffix2: Null<Bool>;
                                    isBadAffix2 = commonProps2.isBadAffix;
                                    var var469: Int;
                                    var469 = (cast(commonProps2.isBadAffix, Bool) ? 1 : 0);
                                    var out37: haxe.io.BytesBuffer;
                                    out37 = __ctx.out;
                                    if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                                        (@:privateAccess out37.__expand(0));
                                    }
                                    var b36: hl.Bytes;
                                    b36 = (@:privateAccess out37.b);
                                    var pos50: Int;
                                    pos50 = (@:privateAccess out37.pos);
                                    @:privateAccess out37.pos = pos50 + 1;
                                    b36[pos50] = var469;
                                }
                            }
                            if (var401 & 2 != 0) {
                                if (commonProps2.isDmgAffix == null) {
                                    var out38: haxe.io.BytesBuffer;
                                    out38 = __ctx.out;
                                    if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                                        (@:privateAccess out38.__expand(0));
                                    }
                                    var b37: hl.Bytes;
                                    b37 = (@:privateAccess out38.b);
                                    var pos51: Int;
                                    pos51 = (@:privateAccess out38.pos);
                                    @:privateAccess out38.pos = pos51 + 1;
                                    b37[pos51] = 0;
                                } else {
                                    var out39: haxe.io.BytesBuffer;
                                    out39 = __ctx.out;
                                    if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                                        (@:privateAccess out39.__expand(0));
                                    }
                                    var b38: hl.Bytes;
                                    b38 = (@:privateAccess out39.b);
                                    var pos52: Int;
                                    pos52 = (@:privateAccess out39.pos);
                                    @:privateAccess out39.pos = pos52 + 1;
                                    b38[pos52] = 1;
                                    var isDmgAffix2: Null<Bool>;
                                    isDmgAffix2 = commonProps2.isDmgAffix;
                                    var var502: Int;
                                    var502 = (cast(commonProps2.isDmgAffix, Bool) ? 1 : 0);
                                    var out40: haxe.io.BytesBuffer;
                                    out40 = __ctx.out;
                                    if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                                        (@:privateAccess out40.__expand(0));
                                    }
                                    var b39: hl.Bytes;
                                    b39 = (@:privateAccess out40.b);
                                    var pos53: Int;
                                    pos53 = (@:privateAccess out40.pos);
                                    @:privateAccess out40.pos = pos53 + 1;
                                    b39[pos53] = var502;
                                }
                            }
                            if (var401 & 4 != 0) {
                                if (commonProps2.notInScoring == null) {
                                    var out41: haxe.io.BytesBuffer;
                                    out41 = __ctx.out;
                                    if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                                        (@:privateAccess out41.__expand(0));
                                    }
                                    var b40: hl.Bytes;
                                    b40 = (@:privateAccess out41.b);
                                    var pos54: Int;
                                    pos54 = (@:privateAccess out41.pos);
                                    @:privateAccess out41.pos = pos54 + 1;
                                    b40[pos54] = 0;
                                } else {
                                    var out42: haxe.io.BytesBuffer;
                                    out42 = __ctx.out;
                                    if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                                        (@:privateAccess out42.__expand(0));
                                    }
                                    var b41: hl.Bytes;
                                    b41 = (@:privateAccess out42.b);
                                    var pos55: Int;
                                    pos55 = (@:privateAccess out42.pos);
                                    @:privateAccess out42.pos = pos55 + 1;
                                    b41[pos55] = 1;
                                    var notInScoring2: Null<Bool>;
                                    notInScoring2 = commonProps2.notInScoring;
                                    var var535: Int;
                                    var535 = (cast(commonProps2.notInScoring, Bool) ? 1 : 0);
                                    var out43: haxe.io.BytesBuffer;
                                    out43 = __ctx.out;
                                    if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                                        (@:privateAccess out43.__expand(0));
                                    }
                                    var b42: hl.Bytes;
                                    b42 = (@:privateAccess out43.b);
                                    var pos56: Int;
                                    pos56 = (@:privateAccess out43.pos);
                                    @:privateAccess out43.pos = pos56 + 1;
                                    b42[pos56] = var535;
                                }
                            }
                            if (var401 & 8 != 0) {
                                if (commonProps2.syncBetweenPairedItems == null) {
                                    var out44: haxe.io.BytesBuffer;
                                    out44 = __ctx.out;
                                    if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                                        (@:privateAccess out44.__expand(0));
                                    }
                                    var b43: hl.Bytes;
                                    b43 = (@:privateAccess out44.b);
                                    var pos57: Int;
                                    pos57 = (@:privateAccess out44.pos);
                                    @:privateAccess out44.pos = pos57 + 1;
                                    b43[pos57] = 0;
                                } else {
                                    var out45: haxe.io.BytesBuffer;
                                    out45 = __ctx.out;
                                    if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                                        (@:privateAccess out45.__expand(0));
                                    }
                                    var b44: hl.Bytes;
                                    b44 = (@:privateAccess out45.b);
                                    var pos58: Int;
                                    pos58 = (@:privateAccess out45.pos);
                                    @:privateAccess out45.pos = pos58 + 1;
                                    b44[pos58] = 1;
                                    var syncBetweenPairedItems2: Null<Bool>;
                                    syncBetweenPairedItems2 = commonProps2.syncBetweenPairedItems;
                                    var var568: Int;
                                    var568 = (cast(commonProps2.syncBetweenPairedItems, Bool) ? 1 : 0);
                                    var out46: haxe.io.BytesBuffer;
                                    out46 = __ctx.out;
                                    if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                                        (@:privateAccess out46.__expand(0));
                                    }
                                    var b45: hl.Bytes;
                                    b45 = (@:privateAccess out46.b);
                                    var pos59: Int;
                                    pos59 = (@:privateAccess out46.pos);
                                    @:privateAccess out46.pos = pos59 + 1;
                                    b45[pos59] = var568;
                                }
                            }
                        }
                    }
                    var costImpact2: Float;
                    costImpact2 = var12.costImpact;
                    var out47: haxe.io.BytesBuffer;
                    out47 = __ctx.out;
                    var pos60: Int;
                    pos60 = (@:privateAccess out47.pos);
                    if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                        (@:privateAccess out47.__expand(0));
                    }
                    var pos61: Int;
                    pos61 = (@:privateAccess out47.pos);
                    if ((@:privateAccess out47.pos) & 3 == 0) {
                        (@:privateAccess out47.b).setF32((@:privateAccess out47.pos), costImpact2);
                    } else {
                        var bytesAlignBuffer: hl.Bytes;
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        var var591: Single;
                        var591 = costImpact2;
                        bytesAlignBuffer.setF32(0, var591);
                        ((@:privateAccess out47.b)).blit((@:privateAccess out47.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    var pos62: Int;
                    pos62 = (@:privateAccess out47.pos);
                    var var599: Int;
                    var599 = (@:privateAccess out47.pos) + 4;
                    @:privateAccess out47.pos = var599;
                    if (var86 & 8 != 0) {
                        var desc2: String;
                        desc2 = var12.desc;
                        if (desc2 == null) {
                            var out48: haxe.io.BytesBuffer;
                            out48 = __ctx.out;
                            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                (@:privateAccess out48.__expand(0));
                            }
                            var b46: hl.Bytes;
                            b46 = (@:privateAccess out48.b);
                            var pos63: Int;
                            pos63 = (@:privateAccess out48.pos);
                            @:privateAccess out48.pos = pos63 + 1;
                            b46[pos63] = 0;
                        } else {
                            var ofString3: haxe.io.Bytes;
                            ofString3 = haxe.io.Bytes.ofString(desc2, null);
                            var length4: Int;
                            length4 = ofString3.length;
                            var var617: Int;
                            var617 = ofString3.length + 1;
                            if (var617 >= 0 && var617 < 128) {
                                var out49: haxe.io.BytesBuffer;
                                out49 = __ctx.out;
                                if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                    (@:privateAccess out49.__expand(0));
                                }
                                var b47: hl.Bytes;
                                b47 = (@:privateAccess out49.b);
                                var pos64: Int;
                                pos64 = (@:privateAccess out49.pos);
                                @:privateAccess out49.pos = pos64 + 1;
                                b47[pos64] = var617;
                            } else {
                                var out50: haxe.io.BytesBuffer;
                                out50 = __ctx.out;
                                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                    (@:privateAccess out50.__expand(0));
                                }
                                var b48: hl.Bytes;
                                b48 = (@:privateAccess out50.b);
                                var pos65: Int;
                                pos65 = (@:privateAccess out50.pos);
                                @:privateAccess out50.pos = pos65 + 1;
                                b48[pos65] = 128;
                                var out51: haxe.io.BytesBuffer;
                                out51 = __ctx.out;
                                var pos66: Int;
                                pos66 = (@:privateAccess out51.pos);
                                if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                                    (@:privateAccess out51.__expand(0));
                                }
                                var b49: hl.Bytes;
                                b49 = (@:privateAccess out51.b);
                                var pos67: Int;
                                pos67 = (@:privateAccess out51.pos);
                                b49.setI32((@:privateAccess out51.pos), var617);
                                var pos68: Int;
                                pos68 = (@:privateAccess out51.pos);
                                @:privateAccess out51.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    if (var86 & 16 != 0) {
                        var forbiddenAffixes2: Array<{ var affix: String; }>;
                        forbiddenAffixes2 = cast var12.forbiddenAffixes;
                        if (forbiddenAffixes2 == null) {
                            var out52: haxe.io.BytesBuffer;
                            out52 = __ctx.out;
                            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                                (@:privateAccess out52.__expand(0));
                            }
                            var b50: hl.Bytes;
                            b50 = (@:privateAccess out52.b);
                            var pos69: Int;
                            pos69 = (@:privateAccess out52.pos);
                            @:privateAccess out52.pos = pos69 + 1;
                            b50[pos69] = 0;
                        } else {
                            var length5: Int;
                            length5 = forbiddenAffixes2.length;
                            var var667: Int;
                            var667 = forbiddenAffixes2.length + 1;
                            if (var667 >= 0 && var667 < 128) {
                                var out53: haxe.io.BytesBuffer;
                                out53 = __ctx.out;
                                if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                    (@:privateAccess out53.__expand(0));
                                }
                                var b51: hl.Bytes;
                                b51 = (@:privateAccess out53.b);
                                var pos70: Int;
                                pos70 = (@:privateAccess out53.pos);
                                @:privateAccess out53.pos = pos70 + 1;
                                b51[pos70] = var667;
                            } else {
                                var out54: haxe.io.BytesBuffer;
                                out54 = __ctx.out;
                                if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                                    (@:privateAccess out54.__expand(0));
                                }
                                var b52: hl.Bytes;
                                b52 = (@:privateAccess out54.b);
                                var pos71: Int;
                                pos71 = (@:privateAccess out54.pos);
                                @:privateAccess out54.pos = pos71 + 1;
                                b52[pos71] = 128;
                                var out55: haxe.io.BytesBuffer;
                                out55 = __ctx.out;
                                var pos72: Int;
                                pos72 = (@:privateAccess out55.pos);
                                if ((@:privateAccess out55.size) < (@:privateAccess out55.pos) + 4) {
                                    (@:privateAccess out55.__expand(0));
                                }
                                var b53: hl.Bytes;
                                b53 = (@:privateAccess out55.b);
                                var pos73: Int;
                                pos73 = (@:privateAccess out55.pos);
                                b53.setI32((@:privateAccess out55.pos), var667);
                                var pos74: Int;
                                pos74 = (@:privateAccess out55.pos);
                                @:privateAccess out55.pos += 4;
                            }
                            for (var33 in forbiddenAffixes2) {
                                if (var33 == null) {
                                    var out56: haxe.io.BytesBuffer;
                                    out56 = __ctx.out;
                                    if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                        (@:privateAccess out56.__expand(0));
                                    }
                                    var b54: hl.Bytes;
                                    b54 = (@:privateAccess out56.b);
                                    var pos75: Int;
                                    pos75 = (@:privateAccess out56.pos);
                                    @:privateAccess out56.pos = pos75 + 1;
                                    b54[pos75] = 0;
                                } else {
                                    var var712: Int;
                                    var712 = 0;
                                    if (var33.affix != null) {
                                        var712 = var712 | 1;
                                    }
                                    var var717: Int;
                                    var717 = var712 + 1;
                                    if (var712 + 1 >= 0 && var712 + 1 < 128) {
                                        var out57: haxe.io.BytesBuffer;
                                        out57 = __ctx.out;
                                        if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                            (@:privateAccess out57.__expand(0));
                                        }
                                        var b55: hl.Bytes;
                                        b55 = (@:privateAccess out57.b);
                                        var pos76: Int;
                                        pos76 = (@:privateAccess out57.pos);
                                        @:privateAccess out57.pos = pos76 + 1;
                                        b55[pos76] = var717;
                                    } else {
                                        var out58: haxe.io.BytesBuffer;
                                        out58 = __ctx.out;
                                        if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                                            (@:privateAccess out58.__expand(0));
                                        }
                                        var b56: hl.Bytes;
                                        b56 = (@:privateAccess out58.b);
                                        var pos77: Int;
                                        pos77 = (@:privateAccess out58.pos);
                                        @:privateAccess out58.pos = pos77 + 1;
                                        b56[pos77] = 128;
                                        var out59: haxe.io.BytesBuffer;
                                        out59 = __ctx.out;
                                        var pos78: Int;
                                        pos78 = (@:privateAccess out59.pos);
                                        if ((@:privateAccess out59.size) < (@:privateAccess out59.pos) + 4) {
                                            (@:privateAccess out59.__expand(0));
                                        }
                                        var b57: hl.Bytes;
                                        b57 = (@:privateAccess out59.b);
                                        var pos79: Int;
                                        pos79 = (@:privateAccess out59.pos);
                                        b57.setI32((@:privateAccess out59.pos), var717);
                                        var pos80: Int;
                                        pos80 = (@:privateAccess out59.pos);
                                        @:privateAccess out59.pos += 4;
                                    }
                                    if (var712 & 1 != 0) {
                                        var affix2: String;
                                        affix2 = var33.affix;
                                        if (affix2 == null) {
                                            var out60: haxe.io.BytesBuffer;
                                            out60 = __ctx.out;
                                            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                                (@:privateAccess out60.__expand(0));
                                            }
                                            var b58: hl.Bytes;
                                            b58 = (@:privateAccess out60.b);
                                            var pos81: Int;
                                            pos81 = (@:privateAccess out60.pos);
                                            @:privateAccess out60.pos = pos81 + 1;
                                            b58[pos81] = 0;
                                        } else {
                                            var ofString4: haxe.io.Bytes;
                                            ofString4 = haxe.io.Bytes.ofString(affix2, null);
                                            var length6: Int;
                                            length6 = ofString4.length;
                                            var var765: Int;
                                            var765 = ofString4.length + 1;
                                            if (var765 >= 0 && var765 < 128) {
                                                var out61: haxe.io.BytesBuffer;
                                                out61 = __ctx.out;
                                                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                                                    (@:privateAccess out61.__expand(0));
                                                }
                                                var b59: hl.Bytes;
                                                b59 = (@:privateAccess out61.b);
                                                var pos82: Int;
                                                pos82 = (@:privateAccess out61.pos);
                                                @:privateAccess out61.pos = pos82 + 1;
                                                b59[pos82] = var765;
                                            } else {
                                                var out62: haxe.io.BytesBuffer;
                                                out62 = __ctx.out;
                                                if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                                    (@:privateAccess out62.__expand(0));
                                                }
                                                var b60: hl.Bytes;
                                                b60 = (@:privateAccess out62.b);
                                                var pos83: Int;
                                                pos83 = (@:privateAccess out62.pos);
                                                @:privateAccess out62.pos = pos83 + 1;
                                                b60[pos83] = 128;
                                                var out63: haxe.io.BytesBuffer;
                                                out63 = __ctx.out;
                                                var pos84: Int;
                                                pos84 = (@:privateAccess out63.pos);
                                                if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                                                    (@:privateAccess out63.__expand(0));
                                                }
                                                var b61: hl.Bytes;
                                                b61 = (@:privateAccess out63.b);
                                                var pos85: Int;
                                                pos85 = (@:privateAccess out63.pos);
                                                b61.setI32((@:privateAccess out63.pos), var765);
                                                var pos86: Int;
                                                pos86 = (@:privateAccess out63.pos);
                                                @:privateAccess out63.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                                        }
                                    }
                                }
                            }
                        }
                    }
                    if (var86 & 32 != 0) {
                        var forbiddenItem2: Array<{ var item: String; }>;
                        forbiddenItem2 = cast var12.forbiddenItem;
                        if (forbiddenItem2 == null) {
                            var out64: haxe.io.BytesBuffer;
                            out64 = __ctx.out;
                            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                (@:privateAccess out64.__expand(0));
                            }
                            var b62: hl.Bytes;
                            b62 = (@:privateAccess out64.b);
                            var pos87: Int;
                            pos87 = (@:privateAccess out64.pos);
                            @:privateAccess out64.pos = pos87 + 1;
                            b62[pos87] = 0;
                        } else {
                            var length7: Int;
                            length7 = forbiddenItem2.length;
                            var var815: Int;
                            var815 = forbiddenItem2.length + 1;
                            if (var815 >= 0 && var815 < 128) {
                                var out65: haxe.io.BytesBuffer;
                                out65 = __ctx.out;
                                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                    (@:privateAccess out65.__expand(0));
                                }
                                var b63: hl.Bytes;
                                b63 = (@:privateAccess out65.b);
                                var pos88: Int;
                                pos88 = (@:privateAccess out65.pos);
                                @:privateAccess out65.pos = pos88 + 1;
                                b63[pos88] = var815;
                            } else {
                                var out66: haxe.io.BytesBuffer;
                                out66 = __ctx.out;
                                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                                    (@:privateAccess out66.__expand(0));
                                }
                                var b64: hl.Bytes;
                                b64 = (@:privateAccess out66.b);
                                var pos89: Int;
                                pos89 = (@:privateAccess out66.pos);
                                @:privateAccess out66.pos = pos89 + 1;
                                b64[pos89] = 128;
                                var out67: haxe.io.BytesBuffer;
                                out67 = __ctx.out;
                                var pos90: Int;
                                pos90 = (@:privateAccess out67.pos);
                                if ((@:privateAccess out67.size) < (@:privateAccess out67.pos) + 4) {
                                    (@:privateAccess out67.__expand(0));
                                }
                                var b65: hl.Bytes;
                                b65 = (@:privateAccess out67.b);
                                var pos91: Int;
                                pos91 = (@:privateAccess out67.pos);
                                b65.setI32((@:privateAccess out67.pos), var815);
                                var pos92: Int;
                                pos92 = (@:privateAccess out67.pos);
                                @:privateAccess out67.pos += 4;
                            }
                            for (var849 in forbiddenItem2) {
                                if (var849 == null) {
                                    var out68: haxe.io.BytesBuffer;
                                    out68 = __ctx.out;
                                    if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                                        (@:privateAccess out68.__expand(0));
                                    }
                                    var b66: hl.Bytes;
                                    b66 = (@:privateAccess out68.b);
                                    var pos93: Int;
                                    pos93 = (@:privateAccess out68.pos);
                                    @:privateAccess out68.pos = pos93 + 1;
                                    b66[pos93] = 0;
                                } else {
                                    var var861: Int;
                                    var861 = 0;
                                    if (var849.item != null) {
                                        var861 = var861 | 1;
                                    }
                                    var var866: Int;
                                    var866 = var861 + 1;
                                    if (var861 + 1 >= 0 && var861 + 1 < 128) {
                                        var out69: haxe.io.BytesBuffer;
                                        out69 = __ctx.out;
                                        if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                                            (@:privateAccess out69.__expand(0));
                                        }
                                        var b67: hl.Bytes;
                                        b67 = (@:privateAccess out69.b);
                                        var pos94: Int;
                                        pos94 = (@:privateAccess out69.pos);
                                        @:privateAccess out69.pos = pos94 + 1;
                                        b67[pos94] = var866;
                                    } else {
                                        var out70: haxe.io.BytesBuffer;
                                        out70 = __ctx.out;
                                        if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                                            (@:privateAccess out70.__expand(0));
                                        }
                                        var b68: hl.Bytes;
                                        b68 = (@:privateAccess out70.b);
                                        var pos95: Int;
                                        pos95 = (@:privateAccess out70.pos);
                                        @:privateAccess out70.pos = pos95 + 1;
                                        b68[pos95] = 128;
                                        var out71: haxe.io.BytesBuffer;
                                        out71 = __ctx.out;
                                        var pos96: Int;
                                        pos96 = (@:privateAccess out71.pos);
                                        if ((@:privateAccess out71.size) < (@:privateAccess out71.pos) + 4) {
                                            (@:privateAccess out71.__expand(0));
                                        }
                                        var b69: hl.Bytes;
                                        b69 = (@:privateAccess out71.b);
                                        var pos97: Int;
                                        pos97 = (@:privateAccess out71.pos);
                                        b69.setI32((@:privateAccess out71.pos), var866);
                                        var pos98: Int;
                                        pos98 = (@:privateAccess out71.pos);
                                        @:privateAccess out71.pos += 4;
                                    }
                                    if (var861 & 1 != 0) {
                                        var item3: String;
                                        item3 = var849.item;
                                        if (item3 == null) {
                                            var out72: haxe.io.BytesBuffer;
                                            out72 = __ctx.out;
                                            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                                                (@:privateAccess out72.__expand(0));
                                            }
                                            var b70: hl.Bytes;
                                            b70 = (@:privateAccess out72.b);
                                            var pos99: Int;
                                            pos99 = (@:privateAccess out72.pos);
                                            @:privateAccess out72.pos = pos99 + 1;
                                            b70[pos99] = 0;
                                        } else {
                                            var ofString5: haxe.io.Bytes;
                                            ofString5 = haxe.io.Bytes.ofString(item3, null);
                                            var length8: Int;
                                            length8 = ofString5.length;
                                            var var914: Int;
                                            var914 = ofString5.length + 1;
                                            if (var914 >= 0 && var914 < 128) {
                                                var out73: haxe.io.BytesBuffer;
                                                out73 = __ctx.out;
                                                if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                                                    (@:privateAccess out73.__expand(0));
                                                }
                                                var b71: hl.Bytes;
                                                b71 = (@:privateAccess out73.b);
                                                var pos100: Int;
                                                pos100 = (@:privateAccess out73.pos);
                                                @:privateAccess out73.pos = pos100 + 1;
                                                b71[pos100] = var914;
                                            } else {
                                                var out74: haxe.io.BytesBuffer;
                                                out74 = __ctx.out;
                                                if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                                                    (@:privateAccess out74.__expand(0));
                                                }
                                                var b72: hl.Bytes;
                                                b72 = (@:privateAccess out74.b);
                                                var pos101: Int;
                                                pos101 = (@:privateAccess out74.pos);
                                                @:privateAccess out74.pos = pos101 + 1;
                                                b72[pos101] = 128;
                                                var out75: haxe.io.BytesBuffer;
                                                out75 = __ctx.out;
                                                var pos102: Int;
                                                pos102 = (@:privateAccess out75.pos);
                                                if ((@:privateAccess out75.size) < (@:privateAccess out75.pos) + 4) {
                                                    (@:privateAccess out75.__expand(0));
                                                }
                                                var b73: hl.Bytes;
                                                b73 = (@:privateAccess out75.b);
                                                var pos103: Int;
                                                pos103 = (@:privateAccess out75.pos);
                                                b73.setI32((@:privateAccess out75.pos), var914);
                                                var pos104: Int;
                                                pos104 = (@:privateAccess out75.pos);
                                                @:privateAccess out75.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                                        }
                                    }
                                }
                            }
                        }
                    }
                    if (var86 & 64 != 0) {
                        var forbiddenTags2: Array<{ var tag: String; }>;
                        forbiddenTags2 = cast var12.forbiddenTags;
                        if (forbiddenTags2 == null) {
                            var out76: haxe.io.BytesBuffer;
                            out76 = __ctx.out;
                            if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                                (@:privateAccess out76.__expand(0));
                            }
                            var b74: hl.Bytes;
                            b74 = (@:privateAccess out76.b);
                            var pos105: Int;
                            pos105 = (@:privateAccess out76.pos);
                            @:privateAccess out76.pos = pos105 + 1;
                            b74[pos105] = 0;
                        } else {
                            var length9: Int;
                            length9 = forbiddenTags2.length;
                            var var964: Int;
                            var964 = forbiddenTags2.length + 1;
                            if (var964 >= 0 && var964 < 128) {
                                var out77: haxe.io.BytesBuffer;
                                out77 = __ctx.out;
                                if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                                    (@:privateAccess out77.__expand(0));
                                }
                                var b75: hl.Bytes;
                                b75 = (@:privateAccess out77.b);
                                var pos106: Int;
                                pos106 = (@:privateAccess out77.pos);
                                @:privateAccess out77.pos = pos106 + 1;
                                b75[pos106] = var964;
                            } else {
                                var out78: haxe.io.BytesBuffer;
                                out78 = __ctx.out;
                                if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                    (@:privateAccess out78.__expand(0));
                                }
                                var b76: hl.Bytes;
                                b76 = (@:privateAccess out78.b);
                                var pos107: Int;
                                pos107 = (@:privateAccess out78.pos);
                                @:privateAccess out78.pos = pos107 + 1;
                                b76[pos107] = 128;
                                var out79: haxe.io.BytesBuffer;
                                out79 = __ctx.out;
                                var pos108: Int;
                                pos108 = (@:privateAccess out79.pos);
                                if ((@:privateAccess out79.size) < (@:privateAccess out79.pos) + 4) {
                                    (@:privateAccess out79.__expand(0));
                                }
                                var b77: hl.Bytes;
                                b77 = (@:privateAccess out79.b);
                                var pos109: Int;
                                pos109 = (@:privateAccess out79.pos);
                                b77.setI32((@:privateAccess out79.pos), var964);
                                var pos110: Int;
                                pos110 = (@:privateAccess out79.pos);
                                @:privateAccess out79.pos += 4;
                            }
                            for (var34 in forbiddenTags2) {
                                if (var34 == null) {
                                    var out80: haxe.io.BytesBuffer;
                                    out80 = __ctx.out;
                                    if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                                        (@:privateAccess out80.__expand(0));
                                    }
                                    var b78: hl.Bytes;
                                    b78 = (@:privateAccess out80.b);
                                    var pos111: Int;
                                    pos111 = (@:privateAccess out80.pos);
                                    @:privateAccess out80.pos = pos111 + 1;
                                    b78[pos111] = 0;
                                } else {
                                    var var1009: Int;
                                    var1009 = 0;
                                    if (var34.tag != null) {
                                        var1009 = var1009 | 1;
                                    }
                                    var var1014: Int;
                                    var1014 = var1009 + 1;
                                    if (var1009 + 1 >= 0 && var1009 + 1 < 128) {
                                        var out81: haxe.io.BytesBuffer;
                                        out81 = __ctx.out;
                                        if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                                            (@:privateAccess out81.__expand(0));
                                        }
                                        var b79: hl.Bytes;
                                        b79 = (@:privateAccess out81.b);
                                        var pos112: Int;
                                        pos112 = (@:privateAccess out81.pos);
                                        @:privateAccess out81.pos = pos112 + 1;
                                        b79[pos112] = var1014;
                                    } else {
                                        var out82: haxe.io.BytesBuffer;
                                        out82 = __ctx.out;
                                        if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                                            (@:privateAccess out82.__expand(0));
                                        }
                                        var b80: hl.Bytes;
                                        b80 = (@:privateAccess out82.b);
                                        var pos113: Int;
                                        pos113 = (@:privateAccess out82.pos);
                                        @:privateAccess out82.pos = pos113 + 1;
                                        b80[pos113] = 128;
                                        var out83: haxe.io.BytesBuffer;
                                        out83 = __ctx.out;
                                        var pos114: Int;
                                        pos114 = (@:privateAccess out83.pos);
                                        if ((@:privateAccess out83.size) < (@:privateAccess out83.pos) + 4) {
                                            (@:privateAccess out83.__expand(0));
                                        }
                                        var b81: hl.Bytes;
                                        b81 = (@:privateAccess out83.b);
                                        var pos115: Int;
                                        pos115 = (@:privateAccess out83.pos);
                                        b81.setI32((@:privateAccess out83.pos), var1014);
                                        var pos116: Int;
                                        pos116 = (@:privateAccess out83.pos);
                                        @:privateAccess out83.pos += 4;
                                    }
                                    if (var1009 & 1 != 0) {
                                        var tag2: String;
                                        tag2 = var34.tag;
                                        if (tag2 == null) {
                                            var out84: haxe.io.BytesBuffer;
                                            out84 = __ctx.out;
                                            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                                (@:privateAccess out84.__expand(0));
                                            }
                                            var b82: hl.Bytes;
                                            b82 = (@:privateAccess out84.b);
                                            var pos117: Int;
                                            pos117 = (@:privateAccess out84.pos);
                                            @:privateAccess out84.pos = pos117 + 1;
                                            b82[pos117] = 0;
                                        } else {
                                            var ofString6: haxe.io.Bytes;
                                            ofString6 = haxe.io.Bytes.ofString(tag2, null);
                                            var length10: Int;
                                            length10 = ofString6.length;
                                            var var1062: Int;
                                            var1062 = ofString6.length + 1;
                                            if (var1062 >= 0 && var1062 < 128) {
                                                var out85: haxe.io.BytesBuffer;
                                                out85 = __ctx.out;
                                                if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                                                    (@:privateAccess out85.__expand(0));
                                                }
                                                var b83: hl.Bytes;
                                                b83 = (@:privateAccess out85.b);
                                                var pos118: Int;
                                                pos118 = (@:privateAccess out85.pos);
                                                @:privateAccess out85.pos = pos118 + 1;
                                                b83[pos118] = var1062;
                                            } else {
                                                var out86: haxe.io.BytesBuffer;
                                                out86 = __ctx.out;
                                                if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                                                    (@:privateAccess out86.__expand(0));
                                                }
                                                var b84: hl.Bytes;
                                                b84 = (@:privateAccess out86.b);
                                                var pos119: Int;
                                                pos119 = (@:privateAccess out86.pos);
                                                @:privateAccess out86.pos = pos119 + 1;
                                                b84[pos119] = 128;
                                                var out87: haxe.io.BytesBuffer;
                                                out87 = __ctx.out;
                                                var pos120: Int;
                                                pos120 = (@:privateAccess out87.pos);
                                                if ((@:privateAccess out87.size) < (@:privateAccess out87.pos) + 4) {
                                                    (@:privateAccess out87.__expand(0));
                                                }
                                                var b85: hl.Bytes;
                                                b85 = (@:privateAccess out87.b);
                                                var pos121: Int;
                                                pos121 = (@:privateAccess out87.pos);
                                                b85.setI32((@:privateAccess out87.pos), var1062);
                                                var pos122: Int;
                                                pos122 = (@:privateAccess out87.pos);
                                                @:privateAccess out87.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                                        }
                                    }
                                }
                            }
                        }
                    }
                    var group2: Int;
                    group2 = var12.group;
                    if (group2 >= 0 && group2 < 128) {
                        var out88: haxe.io.BytesBuffer;
                        out88 = __ctx.out;
                        if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                            (@:privateAccess out88.__expand(0));
                        }
                        var b86: hl.Bytes;
                        b86 = (@:privateAccess out88.b);
                        var pos123: Int;
                        pos123 = (@:privateAccess out88.pos);
                        @:privateAccess out88.pos = pos123 + 1;
                        b86[pos123] = group2;
                    } else {
                        var out89: haxe.io.BytesBuffer;
                        out89 = __ctx.out;
                        if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                            (@:privateAccess out89.__expand(0));
                        }
                        var b87: hl.Bytes;
                        b87 = (@:privateAccess out89.b);
                        var pos124: Int;
                        pos124 = (@:privateAccess out89.pos);
                        @:privateAccess out89.pos = pos124 + 1;
                        b87[pos124] = 128;
                        var out90: haxe.io.BytesBuffer;
                        out90 = __ctx.out;
                        var pos125: Int;
                        pos125 = (@:privateAccess out90.pos);
                        if ((@:privateAccess out90.size) < (@:privateAccess out90.pos) + 4) {
                            (@:privateAccess out90.__expand(0));
                        }
                        var b88: hl.Bytes;
                        b88 = (@:privateAccess out90.b);
                        var pos126: Int;
                        pos126 = (@:privateAccess out90.pos);
                        b88.setI32((@:privateAccess out90.pos), group2);
                        var pos127: Int;
                        pos127 = (@:privateAccess out90.pos);
                        @:privateAccess out90.pos += 4;
                    }
                    if (var86 & 128 != 0) {
                        var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; };
                        icon2 = var12.icon;
                        if (icon2 == null) {
                            var out91: haxe.io.BytesBuffer;
                            out91 = __ctx.out;
                            if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                                (@:privateAccess out91.__expand(0));
                            }
                            var b89: hl.Bytes;
                            b89 = (@:privateAccess out91.b);
                            var pos128: Int;
                            pos128 = (@:privateAccess out91.pos);
                            @:privateAccess out91.pos = pos128 + 1;
                            b89[pos128] = 0;
                        } else {
                            var var1141: Int;
                            var1141 = 0;
                            if (icon2.file != null) {
                                var1141 = var1141 | 1;
                            }
                            if (icon2.height != null) {
                                var1141 = var1141 | 2;
                            }
                            if (icon2.width != null) {
                                var1141 = var1141 | 4;
                            }
                            var var1152: Int;
                            var1152 = var1141 + 1;
                            if (var1141 + 1 >= 0 && var1141 + 1 < 128) {
                                var out92: haxe.io.BytesBuffer;
                                out92 = __ctx.out;
                                if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                                    (@:privateAccess out92.__expand(0));
                                }
                                var b90: hl.Bytes;
                                b90 = (@:privateAccess out92.b);
                                var pos129: Int;
                                pos129 = (@:privateAccess out92.pos);
                                @:privateAccess out92.pos = pos129 + 1;
                                b90[pos129] = var1152;
                            } else {
                                var out93: haxe.io.BytesBuffer;
                                out93 = __ctx.out;
                                if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                                    (@:privateAccess out93.__expand(0));
                                }
                                var b91: hl.Bytes;
                                b91 = (@:privateAccess out93.b);
                                var pos130: Int;
                                pos130 = (@:privateAccess out93.pos);
                                @:privateAccess out93.pos = pos130 + 1;
                                b91[pos130] = 128;
                                var out94: haxe.io.BytesBuffer;
                                out94 = __ctx.out;
                                var pos131: Int;
                                pos131 = (@:privateAccess out94.pos);
                                if ((@:privateAccess out94.size) < (@:privateAccess out94.pos) + 4) {
                                    (@:privateAccess out94.__expand(0));
                                }
                                var b92: hl.Bytes;
                                b92 = (@:privateAccess out94.b);
                                var pos132: Int;
                                pos132 = (@:privateAccess out94.pos);
                                b92.setI32((@:privateAccess out94.pos), var1152);
                                var pos133: Int;
                                pos133 = (@:privateAccess out94.pos);
                                @:privateAccess out94.pos += 4;
                            }
                            if (var1141 & 1 != 0) {
                                var file2: String;
                                file2 = icon2.file;
                                if (file2 == null) {
                                    var out95: haxe.io.BytesBuffer;
                                    out95 = __ctx.out;
                                    if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                                        (@:privateAccess out95.__expand(0));
                                    }
                                    var b93: hl.Bytes;
                                    b93 = (@:privateAccess out95.b);
                                    var pos134: Int;
                                    pos134 = (@:privateAccess out95.pos);
                                    @:privateAccess out95.pos = pos134 + 1;
                                    b93[pos134] = 0;
                                } else {
                                    var ofString7: haxe.io.Bytes;
                                    ofString7 = haxe.io.Bytes.ofString(file2, null);
                                    var length11: Int;
                                    length11 = ofString7.length;
                                    var var1200: Int;
                                    var1200 = ofString7.length + 1;
                                    if (var1200 >= 0 && var1200 < 128) {
                                        var out96: haxe.io.BytesBuffer;
                                        out96 = __ctx.out;
                                        if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                            (@:privateAccess out96.__expand(0));
                                        }
                                        var b94: hl.Bytes;
                                        b94 = (@:privateAccess out96.b);
                                        var pos135: Int;
                                        pos135 = (@:privateAccess out96.pos);
                                        @:privateAccess out96.pos = pos135 + 1;
                                        b94[pos135] = var1200;
                                    } else {
                                        var out97: haxe.io.BytesBuffer;
                                        out97 = __ctx.out;
                                        if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                                            (@:privateAccess out97.__expand(0));
                                        }
                                        var b95: hl.Bytes;
                                        b95 = (@:privateAccess out97.b);
                                        var pos136: Int;
                                        pos136 = (@:privateAccess out97.pos);
                                        @:privateAccess out97.pos = pos136 + 1;
                                        b95[pos136] = 128;
                                        var out98: haxe.io.BytesBuffer;
                                        out98 = __ctx.out;
                                        var pos137: Int;
                                        pos137 = (@:privateAccess out98.pos);
                                        if ((@:privateAccess out98.size) < (@:privateAccess out98.pos) + 4) {
                                            (@:privateAccess out98.__expand(0));
                                        }
                                        var b96: hl.Bytes;
                                        b96 = (@:privateAccess out98.b);
                                        var pos138: Int;
                                        pos138 = (@:privateAccess out98.pos);
                                        b96.setI32((@:privateAccess out98.pos), var1200);
                                        var pos139: Int;
                                        pos139 = (@:privateAccess out98.pos);
                                        @:privateAccess out98.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                                }
                            }
                            if (var1141 & 2 != 0) {
                                if (icon2.height == null) {
                                    var out99: haxe.io.BytesBuffer;
                                    out99 = __ctx.out;
                                    if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                        (@:privateAccess out99.__expand(0));
                                    }
                                    var b97: hl.Bytes;
                                    b97 = (@:privateAccess out99.b);
                                    var pos140: Int;
                                    pos140 = (@:privateAccess out99.pos);
                                    @:privateAccess out99.pos = pos140 + 1;
                                    b97[pos140] = 0;
                                } else {
                                    var out100: haxe.io.BytesBuffer;
                                    out100 = __ctx.out;
                                    if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                                        (@:privateAccess out100.__expand(0));
                                    }
                                    var b98: hl.Bytes;
                                    b98 = (@:privateAccess out100.b);
                                    var pos141: Int;
                                    pos141 = (@:privateAccess out100.pos);
                                    @:privateAccess out100.pos = pos141 + 1;
                                    b98[pos141] = 1;
                                    var height2: Null<Int>;
                                    height2 = icon2.height;
                                    var height3: Int;
                                    height3 = cast(icon2.height, Int);
                                    if (height3 >= 0 && height3 < 128) {
                                        var out101: haxe.io.BytesBuffer;
                                        out101 = __ctx.out;
                                        if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                            (@:privateAccess out101.__expand(0));
                                        }
                                        var b99: hl.Bytes;
                                        b99 = (@:privateAccess out101.b);
                                        var pos142: Int;
                                        pos142 = (@:privateAccess out101.pos);
                                        @:privateAccess out101.pos = pos142 + 1;
                                        b99[pos142] = height3;
                                    } else {
                                        var out102: haxe.io.BytesBuffer;
                                        out102 = __ctx.out;
                                        if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                                            (@:privateAccess out102.__expand(0));
                                        }
                                        var b100: hl.Bytes;
                                        b100 = (@:privateAccess out102.b);
                                        var pos143: Int;
                                        pos143 = (@:privateAccess out102.pos);
                                        @:privateAccess out102.pos = pos143 + 1;
                                        b100[pos143] = 128;
                                        var out103: haxe.io.BytesBuffer;
                                        out103 = __ctx.out;
                                        var pos144: Int;
                                        pos144 = (@:privateAccess out103.pos);
                                        if ((@:privateAccess out103.size) < (@:privateAccess out103.pos) + 4) {
                                            (@:privateAccess out103.__expand(0));
                                        }
                                        var b101: hl.Bytes;
                                        b101 = (@:privateAccess out103.b);
                                        var pos145: Int;
                                        pos145 = (@:privateAccess out103.pos);
                                        b101.setI32((@:privateAccess out103.pos), height3);
                                        var pos146: Int;
                                        pos146 = (@:privateAccess out103.pos);
                                        @:privateAccess out103.pos += 4;
                                    }
                                }
                            }
                            var size2: Int;
                            size2 = icon2.size;
                            if (size2 >= 0 && size2 < 128) {
                                var out104: haxe.io.BytesBuffer;
                                out104 = __ctx.out;
                                if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                                    (@:privateAccess out104.__expand(0));
                                }
                                var b102: hl.Bytes;
                                b102 = (@:privateAccess out104.b);
                                var pos147: Int;
                                pos147 = (@:privateAccess out104.pos);
                                @:privateAccess out104.pos = pos147 + 1;
                                b102[pos147] = size2;
                            } else {
                                var out105: haxe.io.BytesBuffer;
                                out105 = __ctx.out;
                                if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                                    (@:privateAccess out105.__expand(0));
                                }
                                var b103: hl.Bytes;
                                b103 = (@:privateAccess out105.b);
                                var pos148: Int;
                                pos148 = (@:privateAccess out105.pos);
                                @:privateAccess out105.pos = pos148 + 1;
                                b103[pos148] = 128;
                                var out106: haxe.io.BytesBuffer;
                                out106 = __ctx.out;
                                var pos149: Int;
                                pos149 = (@:privateAccess out106.pos);
                                if ((@:privateAccess out106.size) < (@:privateAccess out106.pos) + 4) {
                                    (@:privateAccess out106.__expand(0));
                                }
                                var b104: hl.Bytes;
                                b104 = (@:privateAccess out106.b);
                                var pos150: Int;
                                pos150 = (@:privateAccess out106.pos);
                                b104.setI32((@:privateAccess out106.pos), size2);
                                var pos151: Int;
                                pos151 = (@:privateAccess out106.pos);
                                @:privateAccess out106.pos += 4;
                            }
                            if (var1141 & 4 != 0) {
                                if (icon2.width == null) {
                                    var out107: haxe.io.BytesBuffer;
                                    out107 = __ctx.out;
                                    if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                                        (@:privateAccess out107.__expand(0));
                                    }
                                    var b105: hl.Bytes;
                                    b105 = (@:privateAccess out107.b);
                                    var pos152: Int;
                                    pos152 = (@:privateAccess out107.pos);
                                    @:privateAccess out107.pos = pos152 + 1;
                                    b105[pos152] = 0;
                                } else {
                                    var out108: haxe.io.BytesBuffer;
                                    out108 = __ctx.out;
                                    if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                        (@:privateAccess out108.__expand(0));
                                    }
                                    var b106: hl.Bytes;
                                    b106 = (@:privateAccess out108.b);
                                    var pos153: Int;
                                    pos153 = (@:privateAccess out108.pos);
                                    @:privateAccess out108.pos = pos153 + 1;
                                    b106[pos153] = 1;
                                    var width2: Null<Int>;
                                    width2 = icon2.width;
                                    var width3: Int;
                                    width3 = cast(icon2.width, Int);
                                    if (width3 >= 0 && width3 < 128) {
                                        var out109: haxe.io.BytesBuffer;
                                        out109 = __ctx.out;
                                        if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                                            (@:privateAccess out109.__expand(0));
                                        }
                                        var b107: hl.Bytes;
                                        b107 = (@:privateAccess out109.b);
                                        var pos154: Int;
                                        pos154 = (@:privateAccess out109.pos);
                                        @:privateAccess out109.pos = pos154 + 1;
                                        b107[pos154] = width3;
                                    } else {
                                        var out110: haxe.io.BytesBuffer;
                                        out110 = __ctx.out;
                                        if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                                            (@:privateAccess out110.__expand(0));
                                        }
                                        var b108: hl.Bytes;
                                        b108 = (@:privateAccess out110.b);
                                        var pos155: Int;
                                        pos155 = (@:privateAccess out110.pos);
                                        @:privateAccess out110.pos = pos155 + 1;
                                        b108[pos155] = 128;
                                        var out111: haxe.io.BytesBuffer;
                                        out111 = __ctx.out;
                                        var pos156: Int;
                                        pos156 = (@:privateAccess out111.pos);
                                        if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                                            (@:privateAccess out111.__expand(0));
                                        }
                                        var b109: hl.Bytes;
                                        b109 = (@:privateAccess out111.b);
                                        var pos157: Int;
                                        pos157 = (@:privateAccess out111.pos);
                                        b109.setI32((@:privateAccess out111.pos), width3);
                                        var pos158: Int;
                                        pos158 = (@:privateAccess out111.pos);
                                        @:privateAccess out111.pos += 4;
                                    }
                                }
                            }
                            var x2: Int;
                            x2 = icon2.x;
                            if (x2 >= 0 && x2 < 128) {
                                var out112: haxe.io.BytesBuffer;
                                out112 = __ctx.out;
                                if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                                    (@:privateAccess out112.__expand(0));
                                }
                                var b110: hl.Bytes;
                                b110 = (@:privateAccess out112.b);
                                var pos159: Int;
                                pos159 = (@:privateAccess out112.pos);
                                @:privateAccess out112.pos = pos159 + 1;
                                b110[pos159] = x2;
                            } else {
                                var out113: haxe.io.BytesBuffer;
                                out113 = __ctx.out;
                                if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                    (@:privateAccess out113.__expand(0));
                                }
                                var b111: hl.Bytes;
                                b111 = (@:privateAccess out113.b);
                                var pos160: Int;
                                pos160 = (@:privateAccess out113.pos);
                                @:privateAccess out113.pos = pos160 + 1;
                                b111[pos160] = 128;
                                var out114: haxe.io.BytesBuffer;
                                out114 = __ctx.out;
                                var pos161: Int;
                                pos161 = (@:privateAccess out114.pos);
                                if ((@:privateAccess out114.size) < (@:privateAccess out114.pos) + 4) {
                                    (@:privateAccess out114.__expand(0));
                                }
                                var b112: hl.Bytes;
                                b112 = (@:privateAccess out114.b);
                                var pos162: Int;
                                pos162 = (@:privateAccess out114.pos);
                                b112.setI32((@:privateAccess out114.pos), x2);
                                var pos163: Int;
                                pos163 = (@:privateAccess out114.pos);
                                @:privateAccess out114.pos += 4;
                            }
                            var y2: Int;
                            y2 = icon2.y;
                            if (y2 >= 0 && y2 < 128) {
                                var out115: haxe.io.BytesBuffer;
                                out115 = __ctx.out;
                                if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                                    (@:privateAccess out115.__expand(0));
                                }
                                var b113: hl.Bytes;
                                b113 = (@:privateAccess out115.b);
                                var pos164: Int;
                                pos164 = (@:privateAccess out115.pos);
                                @:privateAccess out115.pos = pos164 + 1;
                                b113[pos164] = y2;
                            } else {
                                var out116: haxe.io.BytesBuffer;
                                out116 = __ctx.out;
                                if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                                    (@:privateAccess out116.__expand(0));
                                }
                                var b114: hl.Bytes;
                                b114 = (@:privateAccess out116.b);
                                var pos165: Int;
                                pos165 = (@:privateAccess out116.pos);
                                @:privateAccess out116.pos = pos165 + 1;
                                b114[pos165] = 128;
                                var out117: haxe.io.BytesBuffer;
                                out117 = __ctx.out;
                                var pos166: Int;
                                pos166 = (@:privateAccess out117.pos);
                                if ((@:privateAccess out117.size) < (@:privateAccess out117.pos) + 4) {
                                    (@:privateAccess out117.__expand(0));
                                }
                                var b115: hl.Bytes;
                                b115 = (@:privateAccess out117.b);
                                var pos167: Int;
                                pos167 = (@:privateAccess out117.pos);
                                b115.setI32((@:privateAccess out117.pos), y2);
                                var pos168: Int;
                                pos168 = (@:privateAccess out117.pos);
                                @:privateAccess out117.pos += 4;
                            }
                        }
                    }
                    if (var86 & 256 != 0) {
                        var id2: String;
                        id2 = var12.id;
                        if (id2 == null) {
                            var out118: haxe.io.BytesBuffer;
                            out118 = __ctx.out;
                            if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                                (@:privateAccess out118.__expand(0));
                            }
                            var b116: hl.Bytes;
                            b116 = (@:privateAccess out118.b);
                            var pos169: Int;
                            pos169 = (@:privateAccess out118.pos);
                            @:privateAccess out118.pos = pos169 + 1;
                            b116[pos169] = 0;
                        } else {
                            var ofString8: haxe.io.Bytes;
                            ofString8 = haxe.io.Bytes.ofString(id2, null);
                            var length12: Int;
                            length12 = ofString8.length;
                            var var1453: Int;
                            var1453 = ofString8.length + 1;
                            if (var1453 >= 0 && var1453 < 128) {
                                var out119: haxe.io.BytesBuffer;
                                out119 = __ctx.out;
                                if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                    (@:privateAccess out119.__expand(0));
                                }
                                var b117: hl.Bytes;
                                b117 = (@:privateAccess out119.b);
                                var pos170: Int;
                                pos170 = (@:privateAccess out119.pos);
                                @:privateAccess out119.pos = pos170 + 1;
                                b117[pos170] = var1453;
                            } else {
                                var out120: haxe.io.BytesBuffer;
                                out120 = __ctx.out;
                                if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                                    (@:privateAccess out120.__expand(0));
                                }
                                var b118: hl.Bytes;
                                b118 = (@:privateAccess out120.b);
                                var pos171: Int;
                                pos171 = (@:privateAccess out120.pos);
                                @:privateAccess out120.pos = pos171 + 1;
                                b118[pos171] = 128;
                                var out121: haxe.io.BytesBuffer;
                                out121 = __ctx.out;
                                var pos172: Int;
                                pos172 = (@:privateAccess out121.pos);
                                if ((@:privateAccess out121.size) < (@:privateAccess out121.pos) + 4) {
                                    (@:privateAccess out121.__expand(0));
                                }
                                var b119: hl.Bytes;
                                b119 = (@:privateAccess out121.b);
                                var pos173: Int;
                                pos173 = (@:privateAccess out121.pos);
                                b119.setI32((@:privateAccess out121.pos), var1453);
                                var pos174: Int;
                                pos174 = (@:privateAccess out121.pos);
                                @:privateAccess out121.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                        }
                    }
                    var index2: Int;
                    index2 = var12.index;
                    if (index2 >= 0 && index2 < 128) {
                        var out122: haxe.io.BytesBuffer;
                        out122 = __ctx.out;
                        if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                            (@:privateAccess out122.__expand(0));
                        }
                        var b120: hl.Bytes;
                        b120 = (@:privateAccess out122.b);
                        var pos175: Int;
                        pos175 = (@:privateAccess out122.pos);
                        @:privateAccess out122.pos = pos175 + 1;
                        b120[pos175] = index2;
                    } else {
                        var out123: haxe.io.BytesBuffer;
                        out123 = __ctx.out;
                        if ((@:privateAccess out123.pos) == (@:privateAccess out123.size)) {
                            (@:privateAccess out123.__expand(0));
                        }
                        var b121: hl.Bytes;
                        b121 = (@:privateAccess out123.b);
                        var pos176: Int;
                        pos176 = (@:privateAccess out123.pos);
                        @:privateAccess out123.pos = pos176 + 1;
                        b121[pos176] = 128;
                        var out124: haxe.io.BytesBuffer;
                        out124 = __ctx.out;
                        var pos177: Int;
                        pos177 = (@:privateAccess out124.pos);
                        if ((@:privateAccess out124.size) < (@:privateAccess out124.pos) + 4) {
                            (@:privateAccess out124.__expand(0));
                        }
                        var b122: hl.Bytes;
                        b122 = (@:privateAccess out124.b);
                        var pos178: Int;
                        pos178 = (@:privateAccess out124.pos);
                        b122.setI32((@:privateAccess out124.pos), index2);
                        var pos179: Int;
                        pos179 = (@:privateAccess out124.pos);
                        @:privateAccess out124.pos += 4;
                    }
                    if (var86 & 512 != 0) {
                        if (var12.itemRestriction == null) {
                            var out125: haxe.io.BytesBuffer;
                            out125 = __ctx.out;
                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                (@:privateAccess out125.__expand(0));
                            }
                            var b123: hl.Bytes;
                            b123 = (@:privateAccess out125.b);
                            var pos180: Int;
                            pos180 = (@:privateAccess out125.pos);
                            @:privateAccess out125.pos = pos180 + 1;
                            b123[pos180] = 0;
                        } else {
                            var out126: haxe.io.BytesBuffer;
                            out126 = __ctx.out;
                            if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                                (@:privateAccess out126.__expand(0));
                            }
                            var b124: hl.Bytes;
                            b124 = (@:privateAccess out126.b);
                            var pos181: Int;
                            pos181 = (@:privateAccess out126.pos);
                            @:privateAccess out126.pos = pos181 + 1;
                            b124[pos181] = 1;
                            var itemRestriction2: Null<Int>;
                            itemRestriction2 = var12.itemRestriction;
                            var itemRestriction3: Int;
                            itemRestriction3 = cast(var12.itemRestriction, Int);
                            if (itemRestriction3 >= 0 && itemRestriction3 < 128) {
                                var out127: haxe.io.BytesBuffer;
                                out127 = __ctx.out;
                                if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                                    (@:privateAccess out127.__expand(0));
                                }
                                var b125: hl.Bytes;
                                b125 = (@:privateAccess out127.b);
                                var pos182: Int;
                                pos182 = (@:privateAccess out127.pos);
                                @:privateAccess out127.pos = pos182 + 1;
                                b125[pos182] = itemRestriction3;
                            } else {
                                var out128: haxe.io.BytesBuffer;
                                out128 = __ctx.out;
                                if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                    (@:privateAccess out128.__expand(0));
                                }
                                var b126: hl.Bytes;
                                b126 = (@:privateAccess out128.b);
                                var pos183: Int;
                                pos183 = (@:privateAccess out128.pos);
                                @:privateAccess out128.pos = pos183 + 1;
                                b126[pos183] = 128;
                                var out129: haxe.io.BytesBuffer;
                                out129 = __ctx.out;
                                var pos184: Int;
                                pos184 = (@:privateAccess out129.pos);
                                if ((@:privateAccess out129.size) < (@:privateAccess out129.pos) + 4) {
                                    (@:privateAccess out129.__expand(0));
                                }
                                var b127: hl.Bytes;
                                b127 = (@:privateAccess out129.b);
                                var pos185: Int;
                                pos185 = (@:privateAccess out129.pos);
                                b127.setI32((@:privateAccess out129.pos), itemRestriction3);
                                var pos186: Int;
                                pos186 = (@:privateAccess out129.pos);
                                @:privateAccess out129.pos += 4;
                            }
                        }
                    }
                    var var1574: Int;
                    var1574 = (var12.keepOnReroll ? 1 : 0);
                    var out130: haxe.io.BytesBuffer;
                    out130 = __ctx.out;
                    if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                        (@:privateAccess out130.__expand(0));
                    }
                    var b128: hl.Bytes;
                    b128 = (@:privateAccess out130.b);
                    var pos187: Int;
                    pos187 = (@:privateAccess out130.pos);
                    @:privateAccess out130.pos = pos187 + 1;
                    b128[pos187] = var1574;
                    var var1584: Int;
                    var1584 = (var12.pickForTwitch ? 1 : 0);
                    var out131: haxe.io.BytesBuffer;
                    out131 = __ctx.out;
                    if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                        (@:privateAccess out131.__expand(0));
                    }
                    var b129: hl.Bytes;
                    b129 = (@:privateAccess out131.b);
                    var pos188: Int;
                    pos188 = (@:privateAccess out131.pos);
                    @:privateAccess out131.pos = pos188 + 1;
                    b129[pos188] = var1584;
                    if (var86 & 1024 != 0) {
                        var props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
                        props2 = var12.props;
                        if (props2 == null) {
                            var out132: haxe.io.BytesBuffer;
                            out132 = __ctx.out;
                            if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                                (@:privateAccess out132.__expand(0));
                            }
                            var b130: hl.Bytes;
                            b130 = (@:privateAccess out132.b);
                            var pos189: Int;
                            pos189 = (@:privateAccess out132.pos);
                            @:privateAccess out132.pos = pos189 + 1;
                            b130[pos189] = 0;
                        } else {
                            var var1606: Int;
                            var1606 = 0;
                            if (props2.aoeDuration != null) {
                                var1606 = var1606 | 1;
                            }
                            if (props2.coolDown != null) {
                                var1606 = var1606 | 2;
                            }
                            if (props2.count != null) {
                                var1606 = var1606 | 4;
                            }
                            if (props2.dps != null) {
                                var1606 = var1606 | 8;
                            }
                            if (props2.duration != null) {
                                var1606 = var1606 | 16;
                            }
                            if (props2.duration2 != null) {
                                var1606 = var1606 | 32;
                            }
                            if (props2.item != null) {
                                var1606 = var1606 | 64;
                            }
                            if (props2.multiplier != null) {
                                var1606 = var1606 | 128;
                            }
                            if (props2.power != null) {
                                var1606 = var1606 | 256;
                            }
                            if (props2.power2 != null) {
                                var1606 = var1606 | 512;
                            }
                            if (props2.prct != null) {
                                var1606 = var1606 | 1024;
                            }
                            if (props2.prct2 != null) {
                                var1606 = var1606 | 2048;
                            }
                            if (props2.radius != null) {
                                var1606 = var1606 | 4096;
                            }
                            var var1646: Int;
                            var1646 = var1606 + 1;
                            if (var1606 + 1 >= 0 && var1606 + 1 < 128) {
                                var out133: haxe.io.BytesBuffer;
                                out133 = __ctx.out;
                                if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                                    (@:privateAccess out133.__expand(0));
                                }
                                var b131: hl.Bytes;
                                b131 = (@:privateAccess out133.b);
                                var pos190: Int;
                                pos190 = (@:privateAccess out133.pos);
                                @:privateAccess out133.pos = pos190 + 1;
                                b131[pos190] = var1646;
                            } else {
                                var out134: haxe.io.BytesBuffer;
                                out134 = __ctx.out;
                                if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                    (@:privateAccess out134.__expand(0));
                                }
                                var b132: hl.Bytes;
                                b132 = (@:privateAccess out134.b);
                                var pos191: Int;
                                pos191 = (@:privateAccess out134.pos);
                                @:privateAccess out134.pos = pos191 + 1;
                                b132[pos191] = 128;
                                var out135: haxe.io.BytesBuffer;
                                out135 = __ctx.out;
                                var pos192: Int;
                                pos192 = (@:privateAccess out135.pos);
                                if ((@:privateAccess out135.size) < (@:privateAccess out135.pos) + 4) {
                                    (@:privateAccess out135.__expand(0));
                                }
                                var b133: hl.Bytes;
                                b133 = (@:privateAccess out135.b);
                                var pos193: Int;
                                pos193 = (@:privateAccess out135.pos);
                                b133.setI32((@:privateAccess out135.pos), var1646);
                                var pos194: Int;
                                pos194 = (@:privateAccess out135.pos);
                                @:privateAccess out135.pos += 4;
                            }
                            if (var1606 & 1 != 0) {
                                if (props2.aoeDuration == null) {
                                    var out136: haxe.io.BytesBuffer;
                                    out136 = __ctx.out;
                                    if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                                        (@:privateAccess out136.__expand(0));
                                    }
                                    var b134: hl.Bytes;
                                    b134 = (@:privateAccess out136.b);
                                    var pos195: Int;
                                    pos195 = (@:privateAccess out136.pos);
                                    @:privateAccess out136.pos = pos195 + 1;
                                    b134[pos195] = 0;
                                } else {
                                    var out137: haxe.io.BytesBuffer;
                                    out137 = __ctx.out;
                                    if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                                        (@:privateAccess out137.__expand(0));
                                    }
                                    var b135: hl.Bytes;
                                    b135 = (@:privateAccess out137.b);
                                    var pos196: Int;
                                    pos196 = (@:privateAccess out137.pos);
                                    @:privateAccess out137.pos = pos196 + 1;
                                    b135[pos196] = 1;
                                    var aoeDuration2: Null<Float>;
                                    aoeDuration2 = props2.aoeDuration;
                                    var aoeDuration3: Float;
                                    aoeDuration3 = cast(props2.aoeDuration, Float);
                                    var out138: haxe.io.BytesBuffer;
                                    out138 = __ctx.out;
                                    var pos197: Int;
                                    pos197 = (@:privateAccess out138.pos);
                                    if ((@:privateAccess out138.size) < (@:privateAccess out138.pos) + 4) {
                                        (@:privateAccess out138.__expand(0));
                                    }
                                    var pos198: Int;
                                    pos198 = (@:privateAccess out138.pos);
                                    if ((@:privateAccess out138.pos) & 3 == 0) {
                                        (@:privateAccess out138.b).setF32((@:privateAccess out138.pos), aoeDuration3);
                                    } else {
                                        var bytesAlignBuffer2: hl.Bytes;
                                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var1717: Single;
                                        var1717 = aoeDuration3;
                                        bytesAlignBuffer2.setF32(0, var1717);
                                        ((@:privateAccess out138.b)).blit((@:privateAccess out138.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos199: Int;
                                    pos199 = (@:privateAccess out138.pos);
                                    @:privateAccess out138.pos += 4;
                                }
                            }
                            if (var1606 & 2 != 0) {
                                if (props2.coolDown == null) {
                                    var out139: haxe.io.BytesBuffer;
                                    out139 = __ctx.out;
                                    if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                                        (@:privateAccess out139.__expand(0));
                                    }
                                    var b136: hl.Bytes;
                                    b136 = (@:privateAccess out139.b);
                                    var pos200: Int;
                                    pos200 = (@:privateAccess out139.pos);
                                    @:privateAccess out139.pos = pos200 + 1;
                                    b136[pos200] = 0;
                                } else {
                                    var out140: haxe.io.BytesBuffer;
                                    out140 = __ctx.out;
                                    if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                                        (@:privateAccess out140.__expand(0));
                                    }
                                    var b137: hl.Bytes;
                                    b137 = (@:privateAccess out140.b);
                                    var pos201: Int;
                                    pos201 = (@:privateAccess out140.pos);
                                    @:privateAccess out140.pos = pos201 + 1;
                                    b137[pos201] = 1;
                                    var coolDown2: Null<Float>;
                                    coolDown2 = props2.coolDown;
                                    var coolDown3: Float;
                                    coolDown3 = cast(props2.coolDown, Float);
                                    var out141: haxe.io.BytesBuffer;
                                    out141 = __ctx.out;
                                    var pos202: Int;
                                    pos202 = (@:privateAccess out141.pos);
                                    if ((@:privateAccess out141.size) < (@:privateAccess out141.pos) + 4) {
                                        (@:privateAccess out141.__expand(0));
                                    }
                                    var pos203: Int;
                                    pos203 = (@:privateAccess out141.pos);
                                    if ((@:privateAccess out141.pos) & 3 == 0) {
                                        (@:privateAccess out141.b).setF32((@:privateAccess out141.pos), coolDown3);
                                    } else {
                                        var bytesAlignBuffer3: hl.Bytes;
                                        bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var1767: Single;
                                        var1767 = coolDown3;
                                        bytesAlignBuffer3.setF32(0, var1767);
                                        ((@:privateAccess out141.b)).blit((@:privateAccess out141.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos204: Int;
                                    pos204 = (@:privateAccess out141.pos);
                                    @:privateAccess out141.pos += 4;
                                }
                            }
                            if (var1606 & 4 != 0) {
                                if (props2.count == null) {
                                    var out142: haxe.io.BytesBuffer;
                                    out142 = __ctx.out;
                                    if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                                        (@:privateAccess out142.__expand(0));
                                    }
                                    var b138: hl.Bytes;
                                    b138 = (@:privateAccess out142.b);
                                    var pos205: Int;
                                    pos205 = (@:privateAccess out142.pos);
                                    @:privateAccess out142.pos = pos205 + 1;
                                    b138[pos205] = 0;
                                } else {
                                    var out143: haxe.io.BytesBuffer;
                                    out143 = __ctx.out;
                                    if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                                        (@:privateAccess out143.__expand(0));
                                    }
                                    var b139: hl.Bytes;
                                    b139 = (@:privateAccess out143.b);
                                    var pos206: Int;
                                    pos206 = (@:privateAccess out143.pos);
                                    @:privateAccess out143.pos = pos206 + 1;
                                    b139[pos206] = 1;
                                    var count2: Null<Int>;
                                    count2 = props2.count;
                                    var count3: Int;
                                    count3 = cast(props2.count, Int);
                                    if (count3 >= 0 && count3 < 128) {
                                        var out144: haxe.io.BytesBuffer;
                                        out144 = __ctx.out;
                                        if ((@:privateAccess out144.pos) == (@:privateAccess out144.size)) {
                                            (@:privateAccess out144.__expand(0));
                                        }
                                        var b140: hl.Bytes;
                                        b140 = (@:privateAccess out144.b);
                                        var pos207: Int;
                                        pos207 = (@:privateAccess out144.pos);
                                        @:privateAccess out144.pos = pos207 + 1;
                                        b140[pos207] = count3;
                                    } else {
                                        var out145: haxe.io.BytesBuffer;
                                        out145 = __ctx.out;
                                        if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                                            (@:privateAccess out145.__expand(0));
                                        }
                                        var b141: hl.Bytes;
                                        b141 = (@:privateAccess out145.b);
                                        var pos208: Int;
                                        pos208 = (@:privateAccess out145.pos);
                                        @:privateAccess out145.pos = pos208 + 1;
                                        b141[pos208] = 128;
                                        var out146: haxe.io.BytesBuffer;
                                        out146 = __ctx.out;
                                        var pos209: Int;
                                        pos209 = (@:privateAccess out146.pos);
                                        if ((@:privateAccess out146.size) < (@:privateAccess out146.pos) + 4) {
                                            (@:privateAccess out146.__expand(0));
                                        }
                                        var b142: hl.Bytes;
                                        b142 = (@:privateAccess out146.b);
                                        var pos210: Int;
                                        pos210 = (@:privateAccess out146.pos);
                                        b142.setI32((@:privateAccess out146.pos), count3);
                                        var pos211: Int;
                                        pos211 = (@:privateAccess out146.pos);
                                        @:privateAccess out146.pos += 4;
                                    }
                                }
                            }
                            if (var1606 & 8 != 0) {
                                if (props2.dps == null) {
                                    var out147: haxe.io.BytesBuffer;
                                    out147 = __ctx.out;
                                    if ((@:privateAccess out147.pos) == (@:privateAccess out147.size)) {
                                        (@:privateAccess out147.__expand(0));
                                    }
                                    var b143: hl.Bytes;
                                    b143 = (@:privateAccess out147.b);
                                    var pos212: Int;
                                    pos212 = (@:privateAccess out147.pos);
                                    @:privateAccess out147.pos = pos212 + 1;
                                    b143[pos212] = 0;
                                } else {
                                    var out148: haxe.io.BytesBuffer;
                                    out148 = __ctx.out;
                                    if ((@:privateAccess out148.pos) == (@:privateAccess out148.size)) {
                                        (@:privateAccess out148.__expand(0));
                                    }
                                    var b144: hl.Bytes;
                                    b144 = (@:privateAccess out148.b);
                                    var pos213: Int;
                                    pos213 = (@:privateAccess out148.pos);
                                    @:privateAccess out148.pos = pos213 + 1;
                                    b144[pos213] = 1;
                                    var dps2: Null<Int>;
                                    dps2 = props2.dps;
                                    var dps3: Int;
                                    dps3 = cast(props2.dps, Int);
                                    if (dps3 >= 0 && dps3 < 128) {
                                        var out149: haxe.io.BytesBuffer;
                                        out149 = __ctx.out;
                                        if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                                            (@:privateAccess out149.__expand(0));
                                        }
                                        var b145: hl.Bytes;
                                        b145 = (@:privateAccess out149.b);
                                        var pos214: Int;
                                        pos214 = (@:privateAccess out149.pos);
                                        @:privateAccess out149.pos = pos214 + 1;
                                        b145[pos214] = dps3;
                                    } else {
                                        var out150: haxe.io.BytesBuffer;
                                        out150 = __ctx.out;
                                        if ((@:privateAccess out150.pos) == (@:privateAccess out150.size)) {
                                            (@:privateAccess out150.__expand(0));
                                        }
                                        var b146: hl.Bytes;
                                        b146 = (@:privateAccess out150.b);
                                        var pos215: Int;
                                        pos215 = (@:privateAccess out150.pos);
                                        @:privateAccess out150.pos = pos215 + 1;
                                        b146[pos215] = 128;
                                        var out151: haxe.io.BytesBuffer;
                                        out151 = __ctx.out;
                                        var pos216: Int;
                                        pos216 = (@:privateAccess out151.pos);
                                        if ((@:privateAccess out151.size) < (@:privateAccess out151.pos) + 4) {
                                            (@:privateAccess out151.__expand(0));
                                        }
                                        var b147: hl.Bytes;
                                        b147 = (@:privateAccess out151.b);
                                        var pos217: Int;
                                        pos217 = (@:privateAccess out151.pos);
                                        b147.setI32((@:privateAccess out151.pos), dps3);
                                        var pos218: Int;
                                        pos218 = (@:privateAccess out151.pos);
                                        @:privateAccess out151.pos += 4;
                                    }
                                }
                            }
                            if (var1606 & 16 != 0) {
                                if (props2.duration == null) {
                                    var out152: haxe.io.BytesBuffer;
                                    out152 = __ctx.out;
                                    if ((@:privateAccess out152.pos) == (@:privateAccess out152.size)) {
                                        (@:privateAccess out152.__expand(0));
                                    }
                                    var b148: hl.Bytes;
                                    b148 = (@:privateAccess out152.b);
                                    var pos219: Int;
                                    pos219 = (@:privateAccess out152.pos);
                                    @:privateAccess out152.pos = pos219 + 1;
                                    b148[pos219] = 0;
                                } else {
                                    var out153: haxe.io.BytesBuffer;
                                    out153 = __ctx.out;
                                    if ((@:privateAccess out153.pos) == (@:privateAccess out153.size)) {
                                        (@:privateAccess out153.__expand(0));
                                    }
                                    var b149: hl.Bytes;
                                    b149 = (@:privateAccess out153.b);
                                    var pos220: Int;
                                    pos220 = (@:privateAccess out153.pos);
                                    @:privateAccess out153.pos = pos220 + 1;
                                    b149[pos220] = 1;
                                    var duration3: Null<Float>;
                                    duration3 = props2.duration;
                                    var duration4: Float;
                                    duration4 = cast(props2.duration, Float);
                                    var out154: haxe.io.BytesBuffer;
                                    out154 = __ctx.out;
                                    var pos221: Int;
                                    pos221 = (@:privateAccess out154.pos);
                                    if ((@:privateAccess out154.size) < (@:privateAccess out154.pos) + 4) {
                                        (@:privateAccess out154.__expand(0));
                                    }
                                    var pos222: Int;
                                    pos222 = (@:privateAccess out154.pos);
                                    if ((@:privateAccess out154.pos) & 3 == 0) {
                                        (@:privateAccess out154.b).setF32((@:privateAccess out154.pos), duration4);
                                    } else {
                                        var bytesAlignBuffer4: hl.Bytes;
                                        bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var1925: Single;
                                        var1925 = duration4;
                                        bytesAlignBuffer4.setF32(0, var1925);
                                        ((@:privateAccess out154.b)).blit((@:privateAccess out154.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos223: Int;
                                    pos223 = (@:privateAccess out154.pos);
                                    @:privateAccess out154.pos += 4;
                                }
                            }
                            if (var1606 & 32 != 0) {
                                if (props2.duration2 == null) {
                                    var out155: haxe.io.BytesBuffer;
                                    out155 = __ctx.out;
                                    if ((@:privateAccess out155.pos) == (@:privateAccess out155.size)) {
                                        (@:privateAccess out155.__expand(0));
                                    }
                                    var b150: hl.Bytes;
                                    b150 = (@:privateAccess out155.b);
                                    var pos224: Int;
                                    pos224 = (@:privateAccess out155.pos);
                                    @:privateAccess out155.pos = pos224 + 1;
                                    b150[pos224] = 0;
                                } else {
                                    var out156: haxe.io.BytesBuffer;
                                    out156 = __ctx.out;
                                    if ((@:privateAccess out156.pos) == (@:privateAccess out156.size)) {
                                        (@:privateAccess out156.__expand(0));
                                    }
                                    var b151: hl.Bytes;
                                    b151 = (@:privateAccess out156.b);
                                    var pos225: Int;
                                    pos225 = (@:privateAccess out156.pos);
                                    @:privateAccess out156.pos = pos225 + 1;
                                    b151[pos225] = 1;
                                    var duration22: Null<Float>;
                                    duration22 = props2.duration2;
                                    var duration23: Float;
                                    duration23 = cast(props2.duration2, Float);
                                    var out157: haxe.io.BytesBuffer;
                                    out157 = __ctx.out;
                                    var pos226: Int;
                                    pos226 = (@:privateAccess out157.pos);
                                    if ((@:privateAccess out157.size) < (@:privateAccess out157.pos) + 4) {
                                        (@:privateAccess out157.__expand(0));
                                    }
                                    var pos227: Int;
                                    pos227 = (@:privateAccess out157.pos);
                                    if ((@:privateAccess out157.pos) & 3 == 0) {
                                        (@:privateAccess out157.b).setF32((@:privateAccess out157.pos), duration23);
                                    } else {
                                        var bytesAlignBuffer5: hl.Bytes;
                                        bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var1975: Single;
                                        var1975 = duration23;
                                        bytesAlignBuffer5.setF32(0, var1975);
                                        ((@:privateAccess out157.b)).blit((@:privateAccess out157.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos228: Int;
                                    pos228 = (@:privateAccess out157.pos);
                                    @:privateAccess out157.pos += 4;
                                }
                            }
                            if (var1606 & 64 != 0) {
                                var item4: String;
                                item4 = props2.item;
                                if (item4 == null) {
                                    var out158: haxe.io.BytesBuffer;
                                    out158 = __ctx.out;
                                    if ((@:privateAccess out158.pos) == (@:privateAccess out158.size)) {
                                        (@:privateAccess out158.__expand(0));
                                    }
                                    var b152: hl.Bytes;
                                    b152 = (@:privateAccess out158.b);
                                    var pos229: Int;
                                    pos229 = (@:privateAccess out158.pos);
                                    @:privateAccess out158.pos = pos229 + 1;
                                    b152[pos229] = 0;
                                } else {
                                    var ofString9: haxe.io.Bytes;
                                    ofString9 = haxe.io.Bytes.ofString(item4, null);
                                    var length13: Int;
                                    length13 = ofString9.length;
                                    var var2002: Int;
                                    var2002 = ofString9.length + 1;
                                    if (var2002 >= 0 && var2002 < 128) {
                                        var out159: haxe.io.BytesBuffer;
                                        out159 = __ctx.out;
                                        if ((@:privateAccess out159.pos) == (@:privateAccess out159.size)) {
                                            (@:privateAccess out159.__expand(0));
                                        }
                                        var b153: hl.Bytes;
                                        b153 = (@:privateAccess out159.b);
                                        var pos230: Int;
                                        pos230 = (@:privateAccess out159.pos);
                                        @:privateAccess out159.pos = pos230 + 1;
                                        b153[pos230] = var2002;
                                    } else {
                                        var out160: haxe.io.BytesBuffer;
                                        out160 = __ctx.out;
                                        if ((@:privateAccess out160.pos) == (@:privateAccess out160.size)) {
                                            (@:privateAccess out160.__expand(0));
                                        }
                                        var b154: hl.Bytes;
                                        b154 = (@:privateAccess out160.b);
                                        var pos231: Int;
                                        pos231 = (@:privateAccess out160.pos);
                                        @:privateAccess out160.pos = pos231 + 1;
                                        b154[pos231] = 128;
                                        var out161: haxe.io.BytesBuffer;
                                        out161 = __ctx.out;
                                        var pos232: Int;
                                        pos232 = (@:privateAccess out161.pos);
                                        if ((@:privateAccess out161.size) < (@:privateAccess out161.pos) + 4) {
                                            (@:privateAccess out161.__expand(0));
                                        }
                                        var b155: hl.Bytes;
                                        b155 = (@:privateAccess out161.b);
                                        var pos233: Int;
                                        pos233 = (@:privateAccess out161.pos);
                                        b155.setI32((@:privateAccess out161.pos), var2002);
                                        var pos234: Int;
                                        pos234 = (@:privateAccess out161.pos);
                                        @:privateAccess out161.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                                }
                            }
                            if (var1606 & 128 != 0) {
                                if (props2.multiplier == null) {
                                    var out162: haxe.io.BytesBuffer;
                                    out162 = __ctx.out;
                                    if ((@:privateAccess out162.pos) == (@:privateAccess out162.size)) {
                                        (@:privateAccess out162.__expand(0));
                                    }
                                    var b156: hl.Bytes;
                                    b156 = (@:privateAccess out162.b);
                                    var pos235: Int;
                                    pos235 = (@:privateAccess out162.pos);
                                    @:privateAccess out162.pos = pos235 + 1;
                                    b156[pos235] = 0;
                                } else {
                                    var out163: haxe.io.BytesBuffer;
                                    out163 = __ctx.out;
                                    if ((@:privateAccess out163.pos) == (@:privateAccess out163.size)) {
                                        (@:privateAccess out163.__expand(0));
                                    }
                                    var b157: hl.Bytes;
                                    b157 = (@:privateAccess out163.b);
                                    var pos236: Int;
                                    pos236 = (@:privateAccess out163.pos);
                                    @:privateAccess out163.pos = pos236 + 1;
                                    b157[pos236] = 1;
                                    var multiplier2: Null<Float>;
                                    multiplier2 = props2.multiplier;
                                    var multiplier3: Float;
                                    multiplier3 = cast(props2.multiplier, Float);
                                    var out164: haxe.io.BytesBuffer;
                                    out164 = __ctx.out;
                                    var pos237: Int;
                                    pos237 = (@:privateAccess out164.pos);
                                    if ((@:privateAccess out164.size) < (@:privateAccess out164.pos) + 4) {
                                        (@:privateAccess out164.__expand(0));
                                    }
                                    var pos238: Int;
                                    pos238 = (@:privateAccess out164.pos);
                                    if ((@:privateAccess out164.pos) & 3 == 0) {
                                        (@:privateAccess out164.b).setF32((@:privateAccess out164.pos), multiplier3);
                                    } else {
                                        var bytesAlignBuffer6: hl.Bytes;
                                        bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var2077: Single;
                                        var2077 = multiplier3;
                                        bytesAlignBuffer6.setF32(0, var2077);
                                        ((@:privateAccess out164.b)).blit((@:privateAccess out164.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos239: Int;
                                    pos239 = (@:privateAccess out164.pos);
                                    @:privateAccess out164.pos += 4;
                                }
                            }
                            if (var1606 & 256 != 0) {
                                __ctx.addDynamic(props2.power);
                            }
                            if (var1606 & 512 != 0) {
                                __ctx.addDynamic(props2.power2);
                            }
                            if (var1606 & 1024 != 0) {
                                if (props2.prct == null) {
                                    var out165: haxe.io.BytesBuffer;
                                    out165 = __ctx.out;
                                    if ((@:privateAccess out165.pos) == (@:privateAccess out165.size)) {
                                        (@:privateAccess out165.__expand(0));
                                    }
                                    var b158: hl.Bytes;
                                    b158 = (@:privateAccess out165.b);
                                    var pos240: Int;
                                    pos240 = (@:privateAccess out165.pos);
                                    @:privateAccess out165.pos = pos240 + 1;
                                    b158[pos240] = 0;
                                } else {
                                    var out166: haxe.io.BytesBuffer;
                                    out166 = __ctx.out;
                                    if ((@:privateAccess out166.pos) == (@:privateAccess out166.size)) {
                                        (@:privateAccess out166.__expand(0));
                                    }
                                    var b159: hl.Bytes;
                                    b159 = (@:privateAccess out166.b);
                                    var pos241: Int;
                                    pos241 = (@:privateAccess out166.pos);
                                    @:privateAccess out166.pos = pos241 + 1;
                                    b159[pos241] = 1;
                                    var prct3: Null<Float>;
                                    prct3 = props2.prct;
                                    var prct4: Float;
                                    prct4 = cast(props2.prct, Float);
                                    var out167: haxe.io.BytesBuffer;
                                    out167 = __ctx.out;
                                    var pos242: Int;
                                    pos242 = (@:privateAccess out167.pos);
                                    if ((@:privateAccess out167.size) < (@:privateAccess out167.pos) + 4) {
                                        (@:privateAccess out167.__expand(0));
                                    }
                                    var pos243: Int;
                                    pos243 = (@:privateAccess out167.pos);
                                    if ((@:privateAccess out167.pos) & 3 == 0) {
                                        (@:privateAccess out167.b).setF32((@:privateAccess out167.pos), prct4);
                                    } else {
                                        var bytesAlignBuffer7: hl.Bytes;
                                        bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var2135: Single;
                                        var2135 = prct4;
                                        bytesAlignBuffer7.setF32(0, var2135);
                                        ((@:privateAccess out167.b)).blit((@:privateAccess out167.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos244: Int;
                                    pos244 = (@:privateAccess out167.pos);
                                    @:privateAccess out167.pos += 4;
                                }
                            }
                            if (var1606 & 2048 != 0) {
                                if (props2.prct2 == null) {
                                    var out168: haxe.io.BytesBuffer;
                                    out168 = __ctx.out;
                                    if ((@:privateAccess out168.pos) == (@:privateAccess out168.size)) {
                                        (@:privateAccess out168.__expand(0));
                                    }
                                    var b160: hl.Bytes;
                                    b160 = (@:privateAccess out168.b);
                                    var pos245: Int;
                                    pos245 = (@:privateAccess out168.pos);
                                    @:privateAccess out168.pos = pos245 + 1;
                                    b160[pos245] = 0;
                                } else {
                                    var out169: haxe.io.BytesBuffer;
                                    out169 = __ctx.out;
                                    if ((@:privateAccess out169.pos) == (@:privateAccess out169.size)) {
                                        (@:privateAccess out169.__expand(0));
                                    }
                                    var b161: hl.Bytes;
                                    b161 = (@:privateAccess out169.b);
                                    var pos246: Int;
                                    pos246 = (@:privateAccess out169.pos);
                                    @:privateAccess out169.pos = pos246 + 1;
                                    b161[pos246] = 1;
                                    var prct22: Null<Float>;
                                    prct22 = props2.prct2;
                                    var prct23: Float;
                                    prct23 = cast(props2.prct2, Float);
                                    var out170: haxe.io.BytesBuffer;
                                    out170 = __ctx.out;
                                    var pos247: Int;
                                    pos247 = (@:privateAccess out170.pos);
                                    if ((@:privateAccess out170.size) < (@:privateAccess out170.pos) + 4) {
                                        (@:privateAccess out170.__expand(0));
                                    }
                                    var pos248: Int;
                                    pos248 = (@:privateAccess out170.pos);
                                    if ((@:privateAccess out170.pos) & 3 == 0) {
                                        (@:privateAccess out170.b).setF32((@:privateAccess out170.pos), prct23);
                                    } else {
                                        var bytesAlignBuffer8: hl.Bytes;
                                        bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var2185: Single;
                                        var2185 = prct23;
                                        bytesAlignBuffer8.setF32(0, var2185);
                                        ((@:privateAccess out170.b)).blit((@:privateAccess out170.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos249: Int;
                                    pos249 = (@:privateAccess out170.pos);
                                    @:privateAccess out170.pos += 4;
                                }
                            }
                            if (var1606 & 4096 != 0) {
                                if (props2.radius == null) {
                                    var out171: haxe.io.BytesBuffer;
                                    out171 = __ctx.out;
                                    if ((@:privateAccess out171.pos) == (@:privateAccess out171.size)) {
                                        (@:privateAccess out171.__expand(0));
                                    }
                                    var b162: hl.Bytes;
                                    b162 = (@:privateAccess out171.b);
                                    var pos250: Int;
                                    pos250 = (@:privateAccess out171.pos);
                                    @:privateAccess out171.pos = pos250 + 1;
                                    b162[pos250] = 0;
                                } else {
                                    var out172: haxe.io.BytesBuffer;
                                    out172 = __ctx.out;
                                    if ((@:privateAccess out172.pos) == (@:privateAccess out172.size)) {
                                        (@:privateAccess out172.__expand(0));
                                    }
                                    var b163: hl.Bytes;
                                    b163 = (@:privateAccess out172.b);
                                    var pos251: Int;
                                    pos251 = (@:privateAccess out172.pos);
                                    @:privateAccess out172.pos = pos251 + 1;
                                    b163[pos251] = 1;
                                    var radius2: Null<Float>;
                                    radius2 = props2.radius;
                                    var radius3: Float;
                                    radius3 = cast(props2.radius, Float);
                                    var out173: haxe.io.BytesBuffer;
                                    out173 = __ctx.out;
                                    var pos252: Int;
                                    pos252 = (@:privateAccess out173.pos);
                                    if ((@:privateAccess out173.size) < (@:privateAccess out173.pos) + 4) {
                                        (@:privateAccess out173.__expand(0));
                                    }
                                    var pos253: Int;
                                    pos253 = (@:privateAccess out173.pos);
                                    if ((@:privateAccess out173.pos) & 3 == 0) {
                                        (@:privateAccess out173.b).setF32((@:privateAccess out173.pos), radius3);
                                    } else {
                                        var bytesAlignBuffer9: hl.Bytes;
                                        bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var2235: Single;
                                        var2235 = radius3;
                                        bytesAlignBuffer9.setF32(0, var2235);
                                        ((@:privateAccess out173.b)).blit((@:privateAccess out173.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos254: Int;
                                    pos254 = (@:privateAccess out173.pos);
                                    @:privateAccess out173.pos += 4;
                                }
                            }
                        }
                    }
                    if (var86 & 2048 != 0) {
                        var requiredTags2: Array<{ var tag: String; }>;
                        requiredTags2 = cast var12.requiredTags;
                        if (requiredTags2 == null) {
                            var out174: haxe.io.BytesBuffer;
                            out174 = __ctx.out;
                            if ((@:privateAccess out174.pos) == (@:privateAccess out174.size)) {
                                (@:privateAccess out174.__expand(0));
                            }
                            var b164: hl.Bytes;
                            b164 = (@:privateAccess out174.b);
                            var pos255: Int;
                            pos255 = (@:privateAccess out174.pos);
                            @:privateAccess out174.pos = pos255 + 1;
                            b164[pos255] = 0;
                        } else {
                            var length14: Int;
                            length14 = requiredTags2.length;
                            var var2260: Int;
                            var2260 = requiredTags2.length + 1;
                            if (var2260 >= 0 && var2260 < 128) {
                                var out175: haxe.io.BytesBuffer;
                                out175 = __ctx.out;
                                if ((@:privateAccess out175.pos) == (@:privateAccess out175.size)) {
                                    (@:privateAccess out175.__expand(0));
                                }
                                var b165: hl.Bytes;
                                b165 = (@:privateAccess out175.b);
                                var pos256: Int;
                                pos256 = (@:privateAccess out175.pos);
                                @:privateAccess out175.pos = pos256 + 1;
                                b165[pos256] = var2260;
                            } else {
                                var out176: haxe.io.BytesBuffer;
                                out176 = __ctx.out;
                                if ((@:privateAccess out176.pos) == (@:privateAccess out176.size)) {
                                    (@:privateAccess out176.__expand(0));
                                }
                                var b166: hl.Bytes;
                                b166 = (@:privateAccess out176.b);
                                var pos257: Int;
                                pos257 = (@:privateAccess out176.pos);
                                @:privateAccess out176.pos = pos257 + 1;
                                b166[pos257] = 128;
                                var out177: haxe.io.BytesBuffer;
                                out177 = __ctx.out;
                                var pos258: Int;
                                pos258 = (@:privateAccess out177.pos);
                                if ((@:privateAccess out177.size) < (@:privateAccess out177.pos) + 4) {
                                    (@:privateAccess out177.__expand(0));
                                }
                                var b167: hl.Bytes;
                                b167 = (@:privateAccess out177.b);
                                var pos259: Int;
                                pos259 = (@:privateAccess out177.pos);
                                b167.setI32((@:privateAccess out177.pos), var2260);
                                var pos260: Int;
                                pos260 = (@:privateAccess out177.pos);
                                @:privateAccess out177.pos += 4;
                            }
                            for (var2294 in requiredTags2) {
                                if (var2294 == null) {
                                    var out178: haxe.io.BytesBuffer;
                                    out178 = __ctx.out;
                                    if ((@:privateAccess out178.pos) == (@:privateAccess out178.size)) {
                                        (@:privateAccess out178.__expand(0));
                                    }
                                    var b168: hl.Bytes;
                                    b168 = (@:privateAccess out178.b);
                                    var pos261: Int;
                                    pos261 = (@:privateAccess out178.pos);
                                    @:privateAccess out178.pos = pos261 + 1;
                                    b168[pos261] = 0;
                                } else {
                                    var var2306: Int;
                                    var2306 = 0;
                                    if (var2294.tag != null) {
                                        var2306 = var2306 | 1;
                                    }
                                    var var2311: Int;
                                    var2311 = var2306 + 1;
                                    if (var2306 + 1 >= 0 && var2306 + 1 < 128) {
                                        var out179: haxe.io.BytesBuffer;
                                        out179 = __ctx.out;
                                        if ((@:privateAccess out179.pos) == (@:privateAccess out179.size)) {
                                            (@:privateAccess out179.__expand(0));
                                        }
                                        var b169: hl.Bytes;
                                        b169 = (@:privateAccess out179.b);
                                        var pos262: Int;
                                        pos262 = (@:privateAccess out179.pos);
                                        @:privateAccess out179.pos = pos262 + 1;
                                        b169[pos262] = var2311;
                                    } else {
                                        var out180: haxe.io.BytesBuffer;
                                        out180 = __ctx.out;
                                        if ((@:privateAccess out180.pos) == (@:privateAccess out180.size)) {
                                            (@:privateAccess out180.__expand(0));
                                        }
                                        var b170: hl.Bytes;
                                        b170 = (@:privateAccess out180.b);
                                        var pos263: Int;
                                        pos263 = (@:privateAccess out180.pos);
                                        @:privateAccess out180.pos = pos263 + 1;
                                        b170[pos263] = 128;
                                        var out181: haxe.io.BytesBuffer;
                                        out181 = __ctx.out;
                                        var pos264: Int;
                                        pos264 = (@:privateAccess out181.pos);
                                        if ((@:privateAccess out181.size) < (@:privateAccess out181.pos) + 4) {
                                            (@:privateAccess out181.__expand(0));
                                        }
                                        var b171: hl.Bytes;
                                        b171 = (@:privateAccess out181.b);
                                        var pos265: Int;
                                        pos265 = (@:privateAccess out181.pos);
                                        b171.setI32((@:privateAccess out181.pos), var2311);
                                        var pos266: Int;
                                        pos266 = (@:privateAccess out181.pos);
                                        @:privateAccess out181.pos += 4;
                                    }
                                    if (var2306 & 1 != 0) {
                                        var tag3: String;
                                        tag3 = var2294.tag;
                                        if (tag3 == null) {
                                            var out182: haxe.io.BytesBuffer;
                                            out182 = __ctx.out;
                                            if ((@:privateAccess out182.pos) == (@:privateAccess out182.size)) {
                                                (@:privateAccess out182.__expand(0));
                                            }
                                            var b172: hl.Bytes;
                                            b172 = (@:privateAccess out182.b);
                                            var pos267: Int;
                                            pos267 = (@:privateAccess out182.pos);
                                            @:privateAccess out182.pos = pos267 + 1;
                                            b172[pos267] = 0;
                                        } else {
                                            var ofString10: haxe.io.Bytes;
                                            ofString10 = haxe.io.Bytes.ofString(tag3, null);
                                            var length15: Int;
                                            length15 = ofString10.length;
                                            var var2359: Int;
                                            var2359 = ofString10.length + 1;
                                            if (var2359 >= 0 && var2359 < 128) {
                                                var out183: haxe.io.BytesBuffer;
                                                out183 = __ctx.out;
                                                if ((@:privateAccess out183.pos) == (@:privateAccess out183.size)) {
                                                    (@:privateAccess out183.__expand(0));
                                                }
                                                var b173: hl.Bytes;
                                                b173 = (@:privateAccess out183.b);
                                                var pos268: Int;
                                                pos268 = (@:privateAccess out183.pos);
                                                @:privateAccess out183.pos = pos268 + 1;
                                                b173[pos268] = var2359;
                                            } else {
                                                var out184: haxe.io.BytesBuffer;
                                                out184 = __ctx.out;
                                                if ((@:privateAccess out184.pos) == (@:privateAccess out184.size)) {
                                                    (@:privateAccess out184.__expand(0));
                                                }
                                                var b174: hl.Bytes;
                                                b174 = (@:privateAccess out184.b);
                                                var pos269: Int;
                                                pos269 = (@:privateAccess out184.pos);
                                                @:privateAccess out184.pos = pos269 + 1;
                                                b174[pos269] = 128;
                                                var out185: haxe.io.BytesBuffer;
                                                out185 = __ctx.out;
                                                var pos270: Int;
                                                pos270 = (@:privateAccess out185.pos);
                                                if ((@:privateAccess out185.size) < (@:privateAccess out185.pos) + 4) {
                                                    (@:privateAccess out185.__expand(0));
                                                }
                                                var b175: hl.Bytes;
                                                b175 = (@:privateAccess out185.b);
                                                var pos271: Int;
                                                pos271 = (@:privateAccess out185.pos);
                                                b175.setI32((@:privateAccess out185.pos), var2359);
                                                var pos272: Int;
                                                pos272 = (@:privateAccess out185.pos);
                                                @:privateAccess out185.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString10.b), 0, ofString10.length));
                                        }
                                    }
                                }
                            }
                        }
                    }
                    var sortPriority2: Int;
                    sortPriority2 = var12.sortPriority;
                    if (sortPriority2 >= 0 && sortPriority2 < 128) {
                        var out186: haxe.io.BytesBuffer;
                        out186 = __ctx.out;
                        if ((@:privateAccess out186.pos) == (@:privateAccess out186.size)) {
                            (@:privateAccess out186.__expand(0));
                        }
                        var b176: hl.Bytes;
                        b176 = (@:privateAccess out186.b);
                        var pos273: Int;
                        pos273 = (@:privateAccess out186.pos);
                        @:privateAccess out186.pos = pos273 + 1;
                        b176[pos273] = sortPriority2;
                    } else {
                        var out187: haxe.io.BytesBuffer;
                        out187 = __ctx.out;
                        if ((@:privateAccess out187.pos) == (@:privateAccess out187.size)) {
                            (@:privateAccess out187.__expand(0));
                        }
                        var b177: hl.Bytes;
                        b177 = (@:privateAccess out187.b);
                        var pos274: Int;
                        pos274 = (@:privateAccess out187.pos);
                        @:privateAccess out187.pos = pos274 + 1;
                        b177[pos274] = 128;
                        var out188: haxe.io.BytesBuffer;
                        out188 = __ctx.out;
                        var pos275: Int;
                        pos275 = (@:privateAccess out188.pos);
                        if ((@:privateAccess out188.size) < (@:privateAccess out188.pos) + 4) {
                            (@:privateAccess out188.__expand(0));
                        }
                        var b178: hl.Bytes;
                        b178 = (@:privateAccess out188.b);
                        var pos276: Int;
                        pos276 = (@:privateAccess out188.pos);
                        b178.setI32((@:privateAccess out188.pos), sortPriority2);
                        var pos277: Int;
                        pos277 = (@:privateAccess out188.pos);
                        @:privateAccess out188.pos += 4;
                    }
                    if (var86 & 4096 != 0) {
                        var synergy2: Array<{ var tag: String; var trigger: Bool; }>;
                        synergy2 = cast var12.synergy;
                        if (synergy2 == null) {
                            var out189: haxe.io.BytesBuffer;
                            out189 = __ctx.out;
                            if ((@:privateAccess out189.pos) == (@:privateAccess out189.size)) {
                                (@:privateAccess out189.__expand(0));
                            }
                            var b179: hl.Bytes;
                            b179 = (@:privateAccess out189.b);
                            var pos278: Int;
                            pos278 = (@:privateAccess out189.pos);
                            @:privateAccess out189.pos = pos278 + 1;
                            b179[pos278] = 0;
                        } else {
                            var length16: Int;
                            length16 = synergy2.length;
                            var var2440: Int;
                            var2440 = synergy2.length + 1;
                            if (var2440 >= 0 && var2440 < 128) {
                                var out190: haxe.io.BytesBuffer;
                                out190 = __ctx.out;
                                if ((@:privateAccess out190.pos) == (@:privateAccess out190.size)) {
                                    (@:privateAccess out190.__expand(0));
                                }
                                var b180: hl.Bytes;
                                b180 = (@:privateAccess out190.b);
                                var pos279: Int;
                                pos279 = (@:privateAccess out190.pos);
                                @:privateAccess out190.pos = pos279 + 1;
                                b180[pos279] = var2440;
                            } else {
                                var out191: haxe.io.BytesBuffer;
                                out191 = __ctx.out;
                                if ((@:privateAccess out191.pos) == (@:privateAccess out191.size)) {
                                    (@:privateAccess out191.__expand(0));
                                }
                                var b181: hl.Bytes;
                                b181 = (@:privateAccess out191.b);
                                var pos280: Int;
                                pos280 = (@:privateAccess out191.pos);
                                @:privateAccess out191.pos = pos280 + 1;
                                b181[pos280] = 128;
                                var out192: haxe.io.BytesBuffer;
                                out192 = __ctx.out;
                                var pos281: Int;
                                pos281 = (@:privateAccess out192.pos);
                                if ((@:privateAccess out192.size) < (@:privateAccess out192.pos) + 4) {
                                    (@:privateAccess out192.__expand(0));
                                }
                                var b182: hl.Bytes;
                                b182 = (@:privateAccess out192.b);
                                var pos282: Int;
                                pos282 = (@:privateAccess out192.pos);
                                b182.setI32((@:privateAccess out192.pos), var2440);
                                var pos283: Int;
                                pos283 = (@:privateAccess out192.pos);
                                @:privateAccess out192.pos += 4;
                            }
                            for (var36 in synergy2) {
                                if (var36 == null) {
                                    var out193: haxe.io.BytesBuffer;
                                    out193 = __ctx.out;
                                    if ((@:privateAccess out193.pos) == (@:privateAccess out193.size)) {
                                        (@:privateAccess out193.__expand(0));
                                    }
                                    var b183: hl.Bytes;
                                    b183 = (@:privateAccess out193.b);
                                    var pos284: Int;
                                    pos284 = (@:privateAccess out193.pos);
                                    @:privateAccess out193.pos = pos284 + 1;
                                    b183[pos284] = 0;
                                } else {
                                    var var2485: Int;
                                    var2485 = 0;
                                    if (var36.tag != null) {
                                        var2485 = var2485 | 1;
                                    }
                                    var var2490: Int;
                                    var2490 = var2485 + 1;
                                    if (var2485 + 1 >= 0 && var2485 + 1 < 128) {
                                        var out194: haxe.io.BytesBuffer;
                                        out194 = __ctx.out;
                                        if ((@:privateAccess out194.pos) == (@:privateAccess out194.size)) {
                                            (@:privateAccess out194.__expand(0));
                                        }
                                        var b184: hl.Bytes;
                                        b184 = (@:privateAccess out194.b);
                                        var pos285: Int;
                                        pos285 = (@:privateAccess out194.pos);
                                        @:privateAccess out194.pos = pos285 + 1;
                                        b184[pos285] = var2490;
                                    } else {
                                        var out195: haxe.io.BytesBuffer;
                                        out195 = __ctx.out;
                                        if ((@:privateAccess out195.pos) == (@:privateAccess out195.size)) {
                                            (@:privateAccess out195.__expand(0));
                                        }
                                        var b185: hl.Bytes;
                                        b185 = (@:privateAccess out195.b);
                                        var pos286: Int;
                                        pos286 = (@:privateAccess out195.pos);
                                        @:privateAccess out195.pos = pos286 + 1;
                                        b185[pos286] = 128;
                                        var out196: haxe.io.BytesBuffer;
                                        out196 = __ctx.out;
                                        var pos287: Int;
                                        pos287 = (@:privateAccess out196.pos);
                                        if ((@:privateAccess out196.size) < (@:privateAccess out196.pos) + 4) {
                                            (@:privateAccess out196.__expand(0));
                                        }
                                        var b186: hl.Bytes;
                                        b186 = (@:privateAccess out196.b);
                                        var pos288: Int;
                                        pos288 = (@:privateAccess out196.pos);
                                        b186.setI32((@:privateAccess out196.pos), var2490);
                                        var pos289: Int;
                                        pos289 = (@:privateAccess out196.pos);
                                        @:privateAccess out196.pos += 4;
                                    }
                                    if (var2485 & 1 != 0) {
                                        var tag4: String;
                                        tag4 = var36.tag;
                                        if (tag4 == null) {
                                            var out197: haxe.io.BytesBuffer;
                                            out197 = __ctx.out;
                                            if ((@:privateAccess out197.pos) == (@:privateAccess out197.size)) {
                                                (@:privateAccess out197.__expand(0));
                                            }
                                            var b187: hl.Bytes;
                                            b187 = (@:privateAccess out197.b);
                                            var pos290: Int;
                                            pos290 = (@:privateAccess out197.pos);
                                            @:privateAccess out197.pos = pos290 + 1;
                                            b187[pos290] = 0;
                                        } else {
                                            var ofString11: haxe.io.Bytes;
                                            ofString11 = haxe.io.Bytes.ofString(tag4, null);
                                            var length17: Int;
                                            length17 = ofString11.length;
                                            var var2538: Int;
                                            var2538 = ofString11.length + 1;
                                            if (var2538 >= 0 && var2538 < 128) {
                                                var out198: haxe.io.BytesBuffer;
                                                out198 = __ctx.out;
                                                if ((@:privateAccess out198.pos) == (@:privateAccess out198.size)) {
                                                    (@:privateAccess out198.__expand(0));
                                                }
                                                var b188: hl.Bytes;
                                                b188 = (@:privateAccess out198.b);
                                                var pos291: Int;
                                                pos291 = (@:privateAccess out198.pos);
                                                @:privateAccess out198.pos = pos291 + 1;
                                                b188[pos291] = var2538;
                                            } else {
                                                var out199: haxe.io.BytesBuffer;
                                                out199 = __ctx.out;
                                                if ((@:privateAccess out199.pos) == (@:privateAccess out199.size)) {
                                                    (@:privateAccess out199.__expand(0));
                                                }
                                                var b189: hl.Bytes;
                                                b189 = (@:privateAccess out199.b);
                                                var pos292: Int;
                                                pos292 = (@:privateAccess out199.pos);
                                                @:privateAccess out199.pos = pos292 + 1;
                                                b189[pos292] = 128;
                                                var out200: haxe.io.BytesBuffer;
                                                out200 = __ctx.out;
                                                var pos293: Int;
                                                pos293 = (@:privateAccess out200.pos);
                                                if ((@:privateAccess out200.size) < (@:privateAccess out200.pos) + 4) {
                                                    (@:privateAccess out200.__expand(0));
                                                }
                                                var b190: hl.Bytes;
                                                b190 = (@:privateAccess out200.b);
                                                var pos294: Int;
                                                pos294 = (@:privateAccess out200.pos);
                                                b190.setI32((@:privateAccess out200.pos), var2538);
                                                var pos295: Int;
                                                pos295 = (@:privateAccess out200.pos);
                                                @:privateAccess out200.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString11.b), 0, ofString11.length));
                                        }
                                    }
                                    var var2574: Int;
                                    var2574 = (var36.trigger ? 1 : 0);
                                    var out201: haxe.io.BytesBuffer;
                                    out201 = __ctx.out;
                                    if ((@:privateAccess out201.pos) == (@:privateAccess out201.size)) {
                                        (@:privateAccess out201.__expand(0));
                                    }
                                    var b191: hl.Bytes;
                                    b191 = (@:privateAccess out201.b);
                                    var pos296: Int;
                                    pos296 = (@:privateAccess out201.pos);
                                    @:privateAccess out201.pos = pos296 + 1;
                                    b191[pos296] = var2574;
                                }
                            }
                        }
                    }
                }
            }
        }
        hxbit.enumSer.Macros.Tool_vote_VoteAffixType.doSerialize(__ctx, this.type);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("affixes");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(21);
        var7[0] = cast { name: "allowStacking", opt: false, type: hxbit.PropTypeDesc.PBool };
        var var18: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var18.name = "bonusItem";
        var18.opt = false;
        var var11: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(1);
        var11[0] = cast { name: "item", opt: false, type: hxbit.PropTypeDesc.PString };
        var18.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var11)) : Dynamic));
        var7[1] = var18;
        var7[2] = cast { name: "chance", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[3] = cast { name: "color", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var var41: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var41.name = "commonProps";
        var41.opt = false;
        var var46: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var46[0] = cast { name: "isBadAffix", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var46[1] = cast { name: "isDmgAffix", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var46[2] = cast { name: "notInScoring", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var46[3] = cast { name: "syncBetweenPairedItems", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var41.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var46));
        var7[4] = var41;
        var7[5] = cast { name: "costImpact", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[6] = cast { name: "desc", opt: false, type: hxbit.PropTypeDesc.PString };
        var var84: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var84.name = "forbiddenAffixes";
        var84.opt = false;
        var var89: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(1);
        var89[0] = cast { name: "affix", opt: false, type: hxbit.PropTypeDesc.PString };
        var84.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var89)) : Dynamic));
        var7[7] = var84;
        var var99: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var99.name = "forbiddenItem";
        var99.opt = false;
        var var104: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(1);
        var104[0] = cast { name: "item", opt: false, type: hxbit.PropTypeDesc.PString };
        var99.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var104)) : Dynamic));
        var7[8] = var99;
        var var114: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var114.name = "forbiddenTags";
        var114.opt = false;
        var var119: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(1);
        var119[0] = cast { name: "tag", opt: false, type: hxbit.PropTypeDesc.PString };
        var114.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var119)) : Dynamic));
        var7[9] = var114;
        var7[10] = cast { name: "group", opt: false, type: hxbit.PropTypeDesc.PInt };
        var var134: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var134.name = "icon";
        var134.opt = false;
        var var139: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(6);
        var139[0] = cast { name: "file", opt: false, type: hxbit.PropTypeDesc.PString };
        var139[1] = cast { name: "height", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var139[2] = cast { name: "size", opt: false, type: hxbit.PropTypeDesc.PInt };
        var139[3] = cast { name: "width", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var139[4] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PInt };
        var139[5] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PInt };
        var134.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var139));
        var7[11] = var134;
        var7[12] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[13] = cast { name: "index", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[14] = cast { name: "itemRestriction", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var7[15] = cast { name: "keepOnReroll", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[16] = cast { name: "pickForTwitch", opt: false, type: hxbit.PropTypeDesc.PBool };
        var var201: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var201.name = "props";
        var201.opt = false;
        var var206: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(13);
        var206[0] = cast { name: "aoeDuration", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var206[1] = cast { name: "coolDown", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var206[2] = cast { name: "count", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var206[3] = cast { name: "dps", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var206[4] = cast { name: "duration", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var206[5] = cast { name: "duration2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var206[6] = cast { name: "item", opt: false, type: hxbit.PropTypeDesc.PString };
        var206[7] = cast { name: "multiplier", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var206[8] = cast { name: "power", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        var206[9] = cast { name: "power2", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        var206[10] = cast { name: "prct", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var206[11] = cast { name: "prct2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var206[12] = cast { name: "radius", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var201.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var206));
        var7[17] = var201;
        var var285: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var285.name = "requiredTags";
        var285.opt = false;
        var var290: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(1);
        var290[0] = cast { name: "tag", opt: false, type: hxbit.PropTypeDesc.PString };
        var285.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var290)) : Dynamic));
        var7[18] = var285;
        var7[19] = cast { name: "sortPriority", opt: false, type: hxbit.PropTypeDesc.PInt };
        var var305: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var305.name = "synergy";
        var305.opt = false;
        var var310: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var310[0] = cast { name: "tag", opt: false, type: hxbit.PropTypeDesc.PString };
        var310[1] = cast { name: "trigger", opt: false, type: hxbit.PropTypeDesc.PBool };
        var305.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var310)) : Dynamic));
        var7[20] = var305;
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)) : Dynamic)));
        schema.fieldsNames.push("type");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("tool.vote.VoteAffixType"));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.vote.ChooseTalismanAffix.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var e0: { var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; };
        var get2: Int;
        var var33: Array<{ var item: String; }>;
        var var39: { var item: String; };
        var var44: String;
        var var175: Int;
        var var43: String;
        var var340: Array<{ var affix: String; }>;
        var var56: { var affix: String; };
        var var379: String;
        var var405: Array<{ var item: String; }>;
        var var427: { var item: String; };
        var var447: String;
        var var473: Array<{ var tag: String; }>;
        var var59: { var tag: String; };
        var var514: String;
        var var527: Int;
        var var573: String;
        var var606: Int;
        var var641: Int;
        var var653: Int;
        var var679: String;
        var var690: Int;
        var get11: Int;
        var get12: Int;
        var var885: String;
        var var985: Array<{ var tag: String; }>;
        var var1005: { var tag: String; };
        var var1023: String;
        var var1036: Int;
        var var1062: Array<{ var tag: String; var trigger: Bool; }>;
        var var82: { var tag: String; var trigger: Bool; };
        var var1101: String;
        super.unserialize(__ctx);
                var var88: Int = __ctx.input.get(__ctx.inPos++);
        if (var88 == 128) {
            var88 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }>;
        if (var88 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<DynElem>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<DynElem>; @:optional var forbiddenItem: Array<DynElem>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<DynElem>; var sortPriority: Int; @:optional var synergy: Array<DynElem>; }>);
            var var99: Int = var88 - 1;
            for (var11 in 0...var99) {
                                var var102: Int;
                                var102 = __ctx.input.get(__ctx.inPos++);
                if (var102 == 128) {
                    var inPos5: Int;
                    inPos5 = __ctx.inPos;
                    var int32: Int;
                    int32 = __ctx.input.getInt32(__ctx.inPos);
                    var102 = int32;
                    var inPos6: Int;
                    inPos6 = __ctx.inPos;
                    __ctx.inPos += 4;
                }
                if (var102 == 0) {
                    e0 = null;
                } else {
                    var var110: Int;
                    var110 = var102 - 1;
                    var var17: Array<{ var tag: String; var trigger: Bool; }>;
                    var17 = null;
                    var var18: Array<{ var tag: String; }>;
                    var18 = null;
                    var var19: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
                    var19 = null;
                    var var20: Null<Int>;
                    var20 = null;
                    var var21: String;
                    var21 = null;
                    var var22: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; };
                    var22 = null;
                    var var23: Array<{ var tag: String; }>;
                    var23 = null;
                    var var24: Array<{ var item: String; }>;
                    var24 = null;
                    var var25: Array<{ var affix: String; }>;
                    var25 = null;
                    var var26: String;
                    var26 = null;
                    var var27: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; };
                    var27 = null;
                    var var28: Null<Int>;
                    var28 = null;
                    var var29: Array<{ var item: String; }>;
                    var29 = null;
                                        get2 = __ctx.input.get(__ctx.inPos++);
                    var var30: Bool;
                    var30 = get2 != 0;
                    if (var110 & 1 != 0) {
                                                var var124: Int;
                                                var124 = __ctx.input.get(__ctx.inPos++);
                        if (var124 == 128) {
                            var inPos9: Int;
                            inPos9 = __ctx.inPos;
                            var int322: Int;
                            int322 = __ctx.input.getInt32(__ctx.inPos);
                            var124 = int322;
                            var inPos10: Int;
                            inPos10 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var124 == 0) {
                            var33 = null;
                        } else {
                            var var132: Int;
                            var132 = var124 - 1;
                            var33 = ([] : Array<{ var item: String; }>);
                            for (var34 in 0...var132) {
                                                                var var140: Int;
                                                                var140 = __ctx.input.get(__ctx.inPos++);
                                if (var140 == 128) {
                                    var inPos11: Int;
                                    inPos11 = __ctx.inPos;
                                    var int323: Int;
                                    int323 = __ctx.input.getInt32(__ctx.inPos);
                                    var140 = int323;
                                    var inPos12: Int;
                                    inPos12 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var140 == 0) {
                                    var39 = null;
                                } else {
                                    var var40: String;
                                    var40 = null;
                                    if (var140 - 1 & 1 != 0) {
                                                                                var var156: Int;
                                                                                var156 = __ctx.input.get(__ctx.inPos++);
                                        if (var156 == 128) {
                                            var inPos14: Int;
                                            inPos14 = __ctx.inPos;
                                            var int324: Int;
                                            int324 = __ctx.input.getInt32(__ctx.inPos);
                                            var156 = int324;
                                            var inPos15: Int;
                                            inPos15 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var156 == 0) {
                                            var44 = null;
                                        } else {
                                            var var164: Int;
                                            var164 = var156 - 1;
                                            var inPos16: Int;
                                            inPos16 = __ctx.inPos;
                                            var44 = __ctx.input.getString(__ctx.inPos, var164, null);
                                            __ctx.inPos += var164;
                                        }
                                        var40 = var44;
                                    }
                                    var39 = { item: var40 };
                                }
                                var33[var34] = var39;
                            }
                        }
                        var29 = var33;
                    }
                                        var175 = __ctx.input.get(__ctx.inPos++);
                    if (var175 == 128) {
                        var inPos18: Int;
                        inPos18 = __ctx.inPos;
                        var int325: Int;
                        int325 = __ctx.input.getInt32(__ctx.inPos);
                        var175 = int325;
                        var inPos19: Int;
                        inPos19 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var110 & 2 != 0) {
                                                var get3: Int;
                                                get3 = __ctx.input.get(__ctx.inPos++);
                        if (get3 == 0) {
                            var28 = null;
                        } else {
                                                        var var197: Int;
                                                        var197 = __ctx.input.get(__ctx.inPos++);
                            if (var197 == 128) {
                                var inPos22: Int;
                                inPos22 = __ctx.inPos;
                                var int326: Int;
                                int326 = __ctx.input.getInt32(__ctx.inPos);
                                var197 = int326;
                                var inPos23: Int;
                                inPos23 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            var28 = var197;
                        }
                    }
                    if (var110 & 4 != 0) {
                                                var var213: Int;
                                                var213 = __ctx.input.get(__ctx.inPos++);
                        if (var213 == 128) {
                            var inPos25: Int;
                            inPos25 = __ctx.inPos;
                            var int327: Int;
                            int327 = __ctx.input.getInt32(__ctx.inPos);
                            var213 = int327;
                            var inPos26: Int;
                            inPos26 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var213 == 0) {
                            var27 = null;
                        } else {
                            var var223: Int;
                            var223 = var213 - 1;
                            var var48: Null<Bool>;
                            var48 = null;
                            var var49: Null<Bool>;
                            var49 = null;
                            var var50: Null<Bool>;
                            var50 = null;
                            var var51: Null<Bool>;
                            var51 = null;
                            if (var223 & 1 != 0) {
                                                                var get4: Int;
                                                                get4 = __ctx.input.get(__ctx.inPos++);
                                if (get4 == 0) {
                                    var51 = null;
                                } else {
                                                                        var51 = __ctx.input.get(__ctx.inPos++) != 0;
                                }
                            }
                            if (var223 & 2 != 0) {
                                                                var get5: Int;
                                                                get5 = __ctx.input.get(__ctx.inPos++);
                                if (get5 == 0) {
                                    var50 = null;
                                } else {
                                                                        var50 = __ctx.input.get(__ctx.inPos++) != 0;
                                }
                            }
                            if (var223 & 4 != 0) {
                                                                var get6: Int;
                                                                get6 = __ctx.input.get(__ctx.inPos++);
                                if (get6 == 0) {
                                    var49 = null;
                                } else {
                                                                        var49 = __ctx.input.get(__ctx.inPos++) != 0;
                                }
                            }
                            if (var223 & 8 != 0) {
                                                                var get7: Int;
                                                                get7 = __ctx.input.get(__ctx.inPos++);
                                if (get7 == 0) {
                                    var48 = null;
                                } else {
                                                                        var48 = __ctx.input.get(__ctx.inPos++) != 0;
                                }
                            }
                            var27 = { isBadAffix: var51, isDmgAffix: var50, notInScoring: var49, syncBetweenPairedItems: var48 };
                        }
                    }
                    var inPos35: Int;
                    inPos35 = __ctx.inPos;
                    var float: Float;
                    float = __ctx.input.getFloat(__ctx.inPos);
                    var inPos36: Int;
                    inPos36 = __ctx.inPos;
                    var var299: Int;
                    var299 = __ctx.inPos + 4;
                    __ctx.inPos = var299;
                    if (var110 & 8 != 0) {
                                                var var307: Int;
                                                var307 = __ctx.input.get(__ctx.inPos++);
                        if (var307 == 128) {
                            var inPos38: Int;
                            inPos38 = __ctx.inPos;
                            var int328: Int;
                            int328 = __ctx.input.getInt32(__ctx.inPos);
                            var307 = int328;
                            var inPos39: Int;
                            inPos39 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var307 == 0) {
                            var43 = null;
                        } else {
                            var var317: Int;
                            var317 = var307 - 1;
                            var inPos40: Int;
                            inPos40 = __ctx.inPos;
                            var43 = __ctx.input.getString(__ctx.inPos, var317, null);
                            __ctx.inPos += var317;
                        }
                        var26 = var43;
                    }
                    if (var110 & 16 != 0) {
                                                var var330: Int;
                                                var330 = __ctx.input.get(__ctx.inPos++);
                        if (var330 == 128) {
                            var inPos42: Int;
                            inPos42 = __ctx.inPos;
                            var int329: Int;
                            int329 = __ctx.input.getInt32(__ctx.inPos);
                            var330 = int329;
                            var inPos43: Int;
                            inPos43 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var330 == 0) {
                            var340 = null;
                        } else {
                            var var341: Int;
                            var341 = var330 - 1;
                            var340 = ([] : Array<{ var affix: String; }>);
                            for (var347 in 0...var341) {
                                                                var var352: Int;
                                                                var352 = __ctx.input.get(__ctx.inPos++);
                                if (var352 == 128) {
                                    var inPos45: Int;
                                    inPos45 = __ctx.inPos;
                                    var int3210: Int;
                                    int3210 = __ctx.input.getInt32(__ctx.inPos);
                                    var352 = int3210;
                                    var inPos46: Int;
                                    inPos46 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var352 == 0) {
                                    var56 = null;
                                } else {
                                    var var363: String;
                                    var363 = null;
                                    if (var352 - 1 & 1 != 0) {
                                                                                var var371: Int;
                                                                                var371 = __ctx.input.get(__ctx.inPos++);
                                        if (var371 == 128) {
                                            var inPos48: Int;
                                            inPos48 = __ctx.inPos;
                                            var int3211: Int;
                                            int3211 = __ctx.input.getInt32(__ctx.inPos);
                                            var371 = int3211;
                                            var inPos49: Int;
                                            inPos49 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var371 == 0) {
                                            var379 = null;
                                        } else {
                                            var var380: Int;
                                            var380 = var371 - 1;
                                            var inPos50: Int;
                                            inPos50 = __ctx.inPos;
                                            var379 = __ctx.input.getString(__ctx.inPos, var380, null);
                                            __ctx.inPos += var380;
                                        }
                                        var363 = var379;
                                    }
                                    var56 = { affix: var363 };
                                }
                                var340[var347] = var56;
                            }
                        }
                        var25 = var340;
                    }
                    if (var110 & 32 != 0) {
                                                var var395: Int;
                                                var395 = __ctx.input.get(__ctx.inPos++);
                        if (var395 == 128) {
                            var inPos52: Int;
                            inPos52 = __ctx.inPos;
                            var int3212: Int;
                            int3212 = __ctx.input.getInt32(__ctx.inPos);
                            var395 = int3212;
                            var inPos53: Int;
                            inPos53 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var395 == 0) {
                            var405 = null;
                        } else {
                            var var406: Int;
                            var406 = var395 - 1;
                            var405 = ([] : Array<{ var item: String; }>);
                            for (var412 in 0...var406) {
                                                                var var417: Int;
                                                                var417 = __ctx.input.get(__ctx.inPos++);
                                if (var417 == 128) {
                                    var inPos55: Int;
                                    inPos55 = __ctx.inPos;
                                    var int3213: Int;
                                    int3213 = __ctx.input.getInt32(__ctx.inPos);
                                    var417 = int3213;
                                    var inPos56: Int;
                                    inPos56 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var417 == 0) {
                                    var427 = null;
                                } else {
                                    var var429: String;
                                    var429 = null;
                                    if (var417 - 1 & 1 != 0) {
                                                                                var var437: Int;
                                                                                var437 = __ctx.input.get(__ctx.inPos++);
                                        if (var437 == 128) {
                                            var inPos58: Int;
                                            inPos58 = __ctx.inPos;
                                            var int3214: Int;
                                            int3214 = __ctx.input.getInt32(__ctx.inPos);
                                            var437 = int3214;
                                            var inPos59: Int;
                                            inPos59 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var437 == 0) {
                                            var447 = null;
                                        } else {
                                            var var448: Int;
                                            var448 = var437 - 1;
                                            var inPos60: Int;
                                            inPos60 = __ctx.inPos;
                                            var447 = __ctx.input.getString(__ctx.inPos, var448, null);
                                            __ctx.inPos += var448;
                                        }
                                        var429 = var447;
                                    }
                                    var427 = { item: var429 };
                                }
                                var405[var412] = var427;
                            }
                        }
                        var24 = var405;
                    }
                    if (var110 & 64 != 0) {
                                                var var463: Int;
                                                var463 = __ctx.input.get(__ctx.inPos++);
                        if (var463 == 128) {
                            var inPos62: Int;
                            inPos62 = __ctx.inPos;
                            var int3215: Int;
                            int3215 = __ctx.input.getInt32(__ctx.inPos);
                            var463 = int3215;
                            var inPos63: Int;
                            inPos63 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var463 == 0) {
                            var473 = null;
                        } else {
                            var var474: Int;
                            var474 = var463 - 1;
                            var473 = ([] : Array<{ var tag: String; }>);
                            for (var480 in 0...var474) {
                                                                var var485: Int;
                                                                var485 = __ctx.input.get(__ctx.inPos++);
                                if (var485 == 128) {
                                    var inPos65: Int;
                                    inPos65 = __ctx.inPos;
                                    var int3216: Int;
                                    int3216 = __ctx.input.getInt32(__ctx.inPos);
                                    var485 = int3216;
                                    var inPos66: Int;
                                    inPos66 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var485 == 0) {
                                    var59 = null;
                                } else {
                                    var var496: String;
                                    var496 = null;
                                    if (var485 - 1 & 1 != 0) {
                                                                                var var504: Int;
                                                                                var504 = __ctx.input.get(__ctx.inPos++);
                                        if (var504 == 128) {
                                            var inPos68: Int;
                                            inPos68 = __ctx.inPos;
                                            var int3217: Int;
                                            int3217 = __ctx.input.getInt32(__ctx.inPos);
                                            var504 = int3217;
                                            var inPos69: Int;
                                            inPos69 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var504 == 0) {
                                            var514 = null;
                                        } else {
                                            var var515: Int;
                                            var515 = var504 - 1;
                                            var inPos70: Int;
                                            inPos70 = __ctx.inPos;
                                            var514 = __ctx.input.getString(__ctx.inPos, var515, null);
                                            __ctx.inPos += var515;
                                        }
                                        var496 = var514;
                                    }
                                    var59 = { tag: var496 };
                                }
                                var473[var480] = var59;
                            }
                        }
                        var23 = var473;
                    }
                                        var527 = __ctx.input.get(__ctx.inPos++);
                    if (var527 == 128) {
                        var inPos72: Int;
                        inPos72 = __ctx.inPos;
                        var int3218: Int;
                        int3218 = __ctx.input.getInt32(__ctx.inPos);
                        var527 = int3218;
                        var inPos73: Int;
                        inPos73 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var110 & 128 != 0) {
                                                var var543: Int;
                                                var543 = __ctx.input.get(__ctx.inPos++);
                        if (var543 == 128) {
                            var inPos75: Int;
                            inPos75 = __ctx.inPos;
                            var int3219: Int;
                            int3219 = __ctx.input.getInt32(__ctx.inPos);
                            var543 = int3219;
                            var inPos76: Int;
                            inPos76 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var543 == 0) {
                            var22 = null;
                        } else {
                            var var553: Int;
                            var553 = var543 - 1;
                            var var554: Null<Int>;
                            var554 = null;
                            var var61: Null<Int>;
                            var61 = null;
                            var var555: String;
                            var555 = null;
                            if (var553 & 1 != 0) {
                                                                var var563: Int;
                                                                var563 = __ctx.input.get(__ctx.inPos++);
                                if (var563 == 128) {
                                    var inPos78: Int;
                                    inPos78 = __ctx.inPos;
                                    var int3220: Int;
                                    int3220 = __ctx.input.getInt32(__ctx.inPos);
                                    var563 = int3220;
                                    var inPos79: Int;
                                    inPos79 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var563 == 0) {
                                    var573 = null;
                                } else {
                                    var var574: Int;
                                    var574 = var563 - 1;
                                    var inPos80: Int;
                                    inPos80 = __ctx.inPos;
                                    var573 = __ctx.input.getString(__ctx.inPos, var574, null);
                                    __ctx.inPos += var574;
                                }
                                var555 = var573;
                            }
                            if (var553 & 2 != 0) {
                                                                var get8: Int;
                                                                get8 = __ctx.input.get(__ctx.inPos++);
                                if (get8 == 0) {
                                    var61 = null;
                                } else {
                                                                        var var593: Int;
                                                                        var593 = __ctx.input.get(__ctx.inPos++);
                                    if (var593 == 128) {
                                        var inPos83: Int;
                                        inPos83 = __ctx.inPos;
                                        var int3221: Int;
                                        int3221 = __ctx.input.getInt32(__ctx.inPos);
                                        var593 = int3221;
                                        var inPos84: Int;
                                        inPos84 = __ctx.inPos;
                                        __ctx.inPos += 4;
                                    }
                                    var61 = var593;
                                }
                            }
                                                        var606 = __ctx.input.get(__ctx.inPos++);
                            if (var606 == 128) {
                                var inPos86: Int;
                                inPos86 = __ctx.inPos;
                                var int3222: Int;
                                int3222 = __ctx.input.getInt32(__ctx.inPos);
                                var606 = int3222;
                                var inPos87: Int;
                                inPos87 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            if (var553 & 4 != 0) {
                                                                var get9: Int;
                                                                get9 = __ctx.input.get(__ctx.inPos++);
                                if (get9 == 0) {
                                    var554 = null;
                                } else {
                                                                        var var628: Int;
                                                                        var628 = __ctx.input.get(__ctx.inPos++);
                                    if (var628 == 128) {
                                        var inPos90: Int;
                                        inPos90 = __ctx.inPos;
                                        var int3223: Int;
                                        int3223 = __ctx.input.getInt32(__ctx.inPos);
                                        var628 = int3223;
                                        var inPos91: Int;
                                        inPos91 = __ctx.inPos;
                                        __ctx.inPos += 4;
                                    }
                                    var554 = var628;
                                }
                            }
                                                        var641 = __ctx.input.get(__ctx.inPos++);
                            if (var641 == 128) {
                                var inPos93: Int;
                                inPos93 = __ctx.inPos;
                                var int3224: Int;
                                int3224 = __ctx.input.getInt32(__ctx.inPos);
                                var641 = int3224;
                                var inPos94: Int;
                                inPos94 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                                                        var653 = __ctx.input.get(__ctx.inPos++);
                            if (var653 == 128) {
                                var inPos96: Int;
                                inPos96 = __ctx.inPos;
                                var int3225: Int;
                                int3225 = __ctx.input.getInt32(__ctx.inPos);
                                var653 = int3225;
                                var inPos97: Int;
                                inPos97 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            var22 = { file: var555, height: var61, size: var606, width: var554, x: var641, y: var653 };
                        }
                    }
                    if (var110 & 256 != 0) {
                                                var var669: Int;
                                                var669 = __ctx.input.get(__ctx.inPos++);
                        if (var669 == 128) {
                            var inPos99: Int;
                            inPos99 = __ctx.inPos;
                            var int3226: Int;
                            int3226 = __ctx.input.getInt32(__ctx.inPos);
                            var669 = int3226;
                            var inPos100: Int;
                            inPos100 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var669 == 0) {
                            var679 = null;
                        } else {
                            var var680: Int;
                            var680 = var669 - 1;
                            var inPos101: Int;
                            inPos101 = __ctx.inPos;
                            var679 = __ctx.input.getString(__ctx.inPos, var680, null);
                            __ctx.inPos += var680;
                        }
                        var21 = var679;
                    }
                                        var690 = __ctx.input.get(__ctx.inPos++);
                    if (var690 == 128) {
                        var inPos103: Int;
                        inPos103 = __ctx.inPos;
                        var int3227: Int;
                        int3227 = __ctx.input.getInt32(__ctx.inPos);
                        var690 = int3227;
                        var inPos104: Int;
                        inPos104 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var110 & 512 != 0) {
                                                var get10: Int;
                                                get10 = __ctx.input.get(__ctx.inPos++);
                        if (get10 == 0) {
                            var20 = null;
                        } else {
                                                        var var713: Int;
                                                        var713 = __ctx.input.get(__ctx.inPos++);
                            if (var713 == 128) {
                                var inPos107: Int;
                                inPos107 = __ctx.inPos;
                                var int3228: Int;
                                int3228 = __ctx.input.getInt32(__ctx.inPos);
                                var713 = int3228;
                                var inPos108: Int;
                                inPos108 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            var20 = var713;
                        }
                    }
                                        get11 = __ctx.input.get(__ctx.inPos++);
                    var var728: Bool;
                    var728 = get11 != 0;
                                        get12 = __ctx.input.get(__ctx.inPos++);
                    var var63: Bool;
                    var63 = get12 != 0;
                    if (var110 & 1024 != 0) {
                                                var var742: Int;
                                                var742 = __ctx.input.get(__ctx.inPos++);
                        if (var742 == 128) {
                            var inPos112: Int;
                            inPos112 = __ctx.inPos;
                            var int3229: Int;
                            int3229 = __ctx.input.getInt32(__ctx.inPos);
                            var742 = int3229;
                            var inPos113: Int;
                            inPos113 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var742 == 0) {
                            var19 = null;
                        } else {
                            var var752: Int;
                            var752 = var742 - 1;
                            var var65: Null<Float>;
                            var65 = null;
                            var var66: Null<Float>;
                            var66 = null;
                            var var67: Null<Float>;
                            var67 = null;
                            var var68: Dynamic;
                            var68 = null;
                            var var69: Dynamic;
                            var69 = null;
                            var var70: Null<Float>;
                            var70 = null;
                            var var753: String;
                            var753 = null;
                            var var71: Null<Float>;
                            var71 = null;
                            var var72: Null<Float>;
                            var72 = null;
                            var var754: Null<Int>;
                            var754 = null;
                            var var755: Null<Int>;
                            var755 = null;
                            var var73: Null<Float>;
                            var73 = null;
                            var var74: Null<Float>;
                            var74 = null;
                            if (var752 & 1 != 0) {
                                                                var get13: Int;
                                                                get13 = __ctx.input.get(__ctx.inPos++);
                                if (get13 == 0) {
                                    var74 = null;
                                } else {
                                    var inPos115: Int;
                                    inPos115 = __ctx.inPos;
                                    var float2: Float;
                                    float2 = __ctx.input.getFloat(__ctx.inPos);
                                    var inPos116: Int;
                                    inPos116 = __ctx.inPos;
                                    var var769: Int;
                                    var769 = __ctx.inPos + 4;
                                    __ctx.inPos = var769;
                                    var74 = float2;
                                }
                            }
                            if (var752 & 2 != 0) {
                                                                var get14: Int;
                                                                get14 = __ctx.input.get(__ctx.inPos++);
                                if (get14 == 0) {
                                    var73 = null;
                                } else {
                                    var inPos118: Int;
                                    inPos118 = __ctx.inPos;
                                    var float3: Float;
                                    float3 = __ctx.input.getFloat(__ctx.inPos);
                                    var inPos119: Int;
                                    inPos119 = __ctx.inPos;
                                    var var786: Int;
                                    var786 = __ctx.inPos + 4;
                                    __ctx.inPos = var786;
                                    var73 = float3;
                                }
                            }
                            if (var752 & 4 != 0) {
                                                                var get15: Int;
                                                                get15 = __ctx.input.get(__ctx.inPos++);
                                if (get15 == 0) {
                                    var755 = null;
                                } else {
                                                                        var var802: Int;
                                                                        var802 = __ctx.input.get(__ctx.inPos++);
                                    if (var802 == 128) {
                                        var inPos122: Int;
                                        inPos122 = __ctx.inPos;
                                        var int3230: Int;
                                        int3230 = __ctx.input.getInt32(__ctx.inPos);
                                        var802 = int3230;
                                        var inPos123: Int;
                                        inPos123 = __ctx.inPos;
                                        __ctx.inPos += 4;
                                    }
                                    var755 = var802;
                                }
                            }
                            if (var752 & 8 != 0) {
                                                                var get16: Int;
                                                                get16 = __ctx.input.get(__ctx.inPos++);
                                if (get16 == 0) {
                                    var754 = null;
                                } else {
                                                                        var var825: Int;
                                                                        var825 = __ctx.input.get(__ctx.inPos++);
                                    if (var825 == 128) {
                                        var inPos126: Int;
                                        inPos126 = __ctx.inPos;
                                        var int3231: Int;
                                        int3231 = __ctx.input.getInt32(__ctx.inPos);
                                        var825 = int3231;
                                        var inPos127: Int;
                                        inPos127 = __ctx.inPos;
                                        __ctx.inPos += 4;
                                    }
                                    var754 = var825;
                                }
                            }
                            if (var752 & 16 != 0) {
                                                                var get17: Int;
                                                                get17 = __ctx.input.get(__ctx.inPos++);
                                if (get17 == 0) {
                                    var72 = null;
                                } else {
                                    var inPos129: Int;
                                    inPos129 = __ctx.inPos;
                                    var float4: Float;
                                    float4 = __ctx.input.getFloat(__ctx.inPos);
                                    var inPos130: Int;
                                    inPos130 = __ctx.inPos;
                                    var var849: Int;
                                    var849 = __ctx.inPos + 4;
                                    __ctx.inPos = var849;
                                    var72 = float4;
                                }
                            }
                            if (var752 & 32 != 0) {
                                                                var get18: Int;
                                                                get18 = __ctx.input.get(__ctx.inPos++);
                                if (get18 == 0) {
                                    var71 = null;
                                } else {
                                    var inPos132: Int;
                                    inPos132 = __ctx.inPos;
                                    var float5: Float;
                                    float5 = __ctx.input.getFloat(__ctx.inPos);
                                    var inPos133: Int;
                                    inPos133 = __ctx.inPos;
                                    var var866: Int;
                                    var866 = __ctx.inPos + 4;
                                    __ctx.inPos = var866;
                                    var71 = float5;
                                }
                            }
                            if (var752 & 64 != 0) {
                                                                var var875: Int;
                                                                var875 = __ctx.input.get(__ctx.inPos++);
                                if (var875 == 128) {
                                    var inPos135: Int;
                                    inPos135 = __ctx.inPos;
                                    var int3232: Int;
                                    int3232 = __ctx.input.getInt32(__ctx.inPos);
                                    var875 = int3232;
                                    var inPos136: Int;
                                    inPos136 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var875 == 0) {
                                    var885 = null;
                                } else {
                                    var var886: Int;
                                    var886 = var875 - 1;
                                    var inPos137: Int;
                                    inPos137 = __ctx.inPos;
                                    var885 = __ctx.input.getString(__ctx.inPos, var886, null);
                                    __ctx.inPos += var886;
                                }
                                var753 = var885;
                            }
                            if (var752 & 128 != 0) {
                                                                var get19: Int;
                                                                get19 = __ctx.input.get(__ctx.inPos++);
                                if (get19 == 0) {
                                    var70 = null;
                                } else {
                                    var inPos139: Int;
                                    inPos139 = __ctx.inPos;
                                    var float6: Float;
                                    float6 = __ctx.input.getFloat(__ctx.inPos);
                                    var inPos140: Int;
                                    inPos140 = __ctx.inPos;
                                    var var907: Int;
                                    var907 = __ctx.inPos + 4;
                                    __ctx.inPos = var907;
                                    var70 = float6;
                                }
                            }
                            if (var752 & 256 != 0) {
                                var69 = __ctx.getDynamic();
                            }
                            if (var752 & 512 != 0) {
                                var68 = __ctx.getDynamic();
                            }
                            if (var752 & 1024 != 0) {
                                                                var get20: Int;
                                                                get20 = __ctx.input.get(__ctx.inPos++);
                                if (get20 == 0) {
                                    var67 = null;
                                } else {
                                    var inPos142: Int;
                                    inPos142 = __ctx.inPos;
                                    var float7: Float;
                                    float7 = __ctx.input.getFloat(__ctx.inPos);
                                    var inPos143: Int;
                                    inPos143 = __ctx.inPos;
                                    var var931: Int;
                                    var931 = __ctx.inPos + 4;
                                    __ctx.inPos = var931;
                                    var67 = float7;
                                }
                            }
                            if (var752 & 2048 != 0) {
                                                                var get21: Int;
                                                                get21 = __ctx.input.get(__ctx.inPos++);
                                if (get21 == 0) {
                                    var66 = null;
                                } else {
                                    var inPos145: Int;
                                    inPos145 = __ctx.inPos;
                                    var float8: Float;
                                    float8 = __ctx.input.getFloat(__ctx.inPos);
                                    var inPos146: Int;
                                    inPos146 = __ctx.inPos;
                                    var var948: Int;
                                    var948 = __ctx.inPos + 4;
                                    __ctx.inPos = var948;
                                    var66 = float8;
                                }
                            }
                            if (var752 & 4096 != 0) {
                                                                var get22: Int;
                                                                get22 = __ctx.input.get(__ctx.inPos++);
                                if (get22 == 0) {
                                    var65 = null;
                                } else {
                                    var inPos148: Int;
                                    inPos148 = __ctx.inPos;
                                    var float9: Float;
                                    float9 = __ctx.input.getFloat(__ctx.inPos);
                                    var inPos149: Int;
                                    inPos149 = __ctx.inPos;
                                    var var965: Int;
                                    var965 = __ctx.inPos + 4;
                                    __ctx.inPos = var965;
                                    var65 = float9;
                                }
                            }
                            var19 = { aoeDuration: var74, coolDown: var73, count: var755, dps: var754, duration: var72, duration2: var71, item: var753, multiplier: var70, power: var69, power2: var68, prct: var67, prct2: var66, radius: var65 };
                        }
                    }
                    if (var110 & 2048 != 0) {
                                                var var975: Int;
                                                var975 = __ctx.input.get(__ctx.inPos++);
                        if (var975 == 128) {
                            var inPos151: Int;
                            inPos151 = __ctx.inPos;
                            var int3233: Int;
                            int3233 = __ctx.input.getInt32(__ctx.inPos);
                            var975 = int3233;
                            var inPos152: Int;
                            inPos152 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var975 == 0) {
                            var985 = null;
                        } else {
                            var var986: Int;
                            var986 = var975 - 1;
                            var985 = ([] : Array<{ var tag: String; }>);
                            for (var992 in 0...var986) {
                                                                var var997: Int;
                                                                var997 = __ctx.input.get(__ctx.inPos++);
                                if (var997 == 128) {
                                    var inPos154: Int;
                                    inPos154 = __ctx.inPos;
                                    var int3234: Int;
                                    int3234 = __ctx.input.getInt32(__ctx.inPos);
                                    var997 = int3234;
                                    var inPos155: Int;
                                    inPos155 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var997 == 0) {
                                    var1005 = null;
                                } else {
                                    var var1007: String;
                                    var1007 = null;
                                    if (var997 - 1 & 1 != 0) {
                                                                                var var1015: Int;
                                                                                var1015 = __ctx.input.get(__ctx.inPos++);
                                        if (var1015 == 128) {
                                            var inPos157: Int;
                                            inPos157 = __ctx.inPos;
                                            var int3235: Int;
                                            int3235 = __ctx.input.getInt32(__ctx.inPos);
                                            var1015 = int3235;
                                            var inPos158: Int;
                                            inPos158 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var1015 == 0) {
                                            var1023 = null;
                                        } else {
                                            var var1024: Int;
                                            var1024 = var1015 - 1;
                                            var inPos159: Int;
                                            inPos159 = __ctx.inPos;
                                            var1023 = __ctx.input.getString(__ctx.inPos, var1024, null);
                                            __ctx.inPos += var1024;
                                        }
                                        var1007 = var1023;
                                    }
                                    var1005 = { tag: var1007 };
                                }
                                var985[var992] = var1005;
                            }
                        }
                        var18 = var985;
                    }
                                        var1036 = __ctx.input.get(__ctx.inPos++);
                    if (var1036 == 128) {
                        var inPos161: Int;
                        inPos161 = __ctx.inPos;
                        var int3236: Int;
                        int3236 = __ctx.input.getInt32(__ctx.inPos);
                        var1036 = int3236;
                        var inPos162: Int;
                        inPos162 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var110 & 4096 != 0) {
                                                var var1052: Int;
                                                var1052 = __ctx.input.get(__ctx.inPos++);
                        if (var1052 == 128) {
                            var inPos164: Int;
                            inPos164 = __ctx.inPos;
                            var int3237: Int;
                            int3237 = __ctx.input.getInt32(__ctx.inPos);
                            var1052 = int3237;
                            var inPos165: Int;
                            inPos165 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var1052 == 0) {
                            var1062 = null;
                        } else {
                            var var1063: Int;
                            var1063 = var1052 - 1;
                            var1062 = ([] : Array<{ var tag: String; var trigger: Bool; }>);
                            for (var1069 in 0...var1063) {
                                                                var var1074: Int;
                                                                var1074 = __ctx.input.get(__ctx.inPos++);
                                if (var1074 == 128) {
                                    var inPos167: Int;
                                    inPos167 = __ctx.inPos;
                                    var int3238: Int;
                                    int3238 = __ctx.input.getInt32(__ctx.inPos);
                                    var1074 = int3238;
                                    var inPos168: Int;
                                    inPos168 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var1074 == 0) {
                                    var82 = null;
                                } else {
                                    var var1085: String;
                                    var1085 = null;
                                    if (var1074 - 1 & 1 != 0) {
                                                                                var var1093: Int;
                                                                                var1093 = __ctx.input.get(__ctx.inPos++);
                                        if (var1093 == 128) {
                                            var inPos170: Int;
                                            inPos170 = __ctx.inPos;
                                            var int3239: Int;
                                            int3239 = __ctx.input.getInt32(__ctx.inPos);
                                            var1093 = int3239;
                                            var inPos171: Int;
                                            inPos171 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var1093 == 0) {
                                            var1101 = null;
                                        } else {
                                            var var1102: Int;
                                            var1102 = var1093 - 1;
                                            var inPos172: Int;
                                            inPos172 = __ctx.inPos;
                                            var1101 = __ctx.input.getString(__ctx.inPos, var1102, null);
                                            __ctx.inPos += var1102;
                                        }
                                        var1085 = var1101;
                                    }
                                                                        var82 = { tag: var1085, trigger: __ctx.input.get(__ctx.inPos++) != 0 };
                                }
                                var1062[var1069] = var82;
                            }
                        }
                        var17 = var1062;
                    }
                    e0 = { allowStacking: var30, bonusItem: (cast var29), chance: var175, color: var28, commonProps: var27, costImpact: float, desc: var26, forbiddenAffixes: (cast var25), forbiddenItem: (cast var24), forbiddenTags: (cast var23), group: var527, icon: var22, id: var21, index: var690, itemRestriction: var20, keepOnReroll: var728, pickForTwitch: var63, props: var19, requiredTags: (cast var18), sortPriority: var1036, synergy: (cast var17) };
                }
                var8[var11] = e0;
            }
        }
        this.affixes = var8;
        var __e: tool.vote.VoteAffixType = hxbit.enumSer.Macros.Tool_vote_VoteAffixType.doUnserialize(__ctx);
        this.type = __e;
    }
}
