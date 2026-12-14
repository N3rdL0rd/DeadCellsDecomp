// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class ChooseTalismanAffix extends tool.Cooldown.TwitchVote {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.ChooseTalismanAffix);

    public var affixes: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }>;
    public var type: tool.vote.VoteAffixType;

    public function new(type: tool.vote.VoteAffixType) {
        var var24: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var i: Int;
        var a: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var string2: String;
        super();
        this.type = type;
        this.showPct = false;
        this.longVoteLabels = true;
        super.setDesc(GetText.inlineL113(Lang.t, "Amélioration permanente du joueur :", null));
        this.affixes = ([] : Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }>);
        var talisman: tool.InventItem = pr.Game.ME.hero.inventory.getTalisman();
        switch (type) {
            case Affix:
                var var36: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }> = ([] : Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }>);
                var var37: Int = 0;
                var affixAll: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }> = (cast (Data.affix.all));
                while (true) {
                    if (var37 >= affixAll.length) {
                        break;
                    }
                    var24 = affixAll[var37];
                    var37++;
                    if (var24.pickForTwitch && talisman.canReceiveAffix(var24.id)) {
                        var36.push(var24);
                    }
                }
                var pool: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }> = var36;
                i = 0;
                while (i < Std.int(cast 0)) {
                    if (pool.length <= 0) {
                        break;
                    }
                    a = pool.splice(Std.random(pool.length), 1)[0];
                    this.affixes.push(a);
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
        var a: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = this.affixes[result - 1];
        var talisman: tool.InventItem = pr.Game.ME.hero.inventory.getTalisman();
        talisman.addAffix(a.id, true);
        pr.Game.ME.log.twitch(talisman.getAffixDesc(a.id), GetText.inlineL113(Lang.t, "Votre talisman a été amélioré :", null), 11255493, Assets.getItem("TwitchTalisman"));
        pr.Game.ME.hero.onEquipedItemsChange(true);
    }

    public override function getCLID(): Int {
        return tool.vote.ChooseTalismanAffix.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var var86: Int;
        var var121: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var pos8: Int;
        var b8: hl.Bytes;
        var pos9: Int;
        var pos10: Int;
        var var150: Int;
        var out10: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos11: Int;
        var bonusItem2: Array<{ var item: String; }>;
        var out11: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos12: Int;
        var length2: Int;
        var var174: Int;
        var out12: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos13: Int;
        var out13: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos14: Int;
        var out14: haxe.io.BytesBuffer;
        var pos15: Int;
        var b13: hl.Bytes;
        var pos16: Int;
        var pos17: Int;
        var out15: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos18: Int;
        var var219: Int;
        var var224: Int;
        var out16: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos19: Int;
        var out17: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos20: Int;
        var out18: haxe.io.BytesBuffer;
        var pos21: Int;
        var b17: hl.Bytes;
        var pos22: Int;
        var pos23: Int;
        var item2: String;
        var out19: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos24: Int;
        var ofString2: haxe.io.Bytes;
        var length3: Int;
        var var268: Int;
        var out20: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos25: Int;
        var out21: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos26: Int;
        var out22: haxe.io.BytesBuffer;
        var pos27: Int;
        var b21: hl.Bytes;
        var pos28: Int;
        var pos29: Int;
        var chance2: Int;
        var out23: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos30: Int;
        var out24: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos31: Int;
        var out25: haxe.io.BytesBuffer;
        var pos32: Int;
        var b24: hl.Bytes;
        var pos33: Int;
        var pos34: Int;
        var out26: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos35: Int;
        var out27: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos36: Int;
        var color2: Null<Int>;
        var color3: Int;
        var out28: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos37: Int;
        var out29: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos38: Int;
        var out30: haxe.io.BytesBuffer;
        var pos39: Int;
        var b29: hl.Bytes;
        var pos40: Int;
        var pos41: Int;
        var commonProps2: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; };
        var out31: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos42: Int;
        var var401: Int;
        var var414: Int;
        var out32: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos43: Int;
        var out33: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos44: Int;
        var out34: haxe.io.BytesBuffer;
        var pos45: Int;
        var b33: hl.Bytes;
        var pos46: Int;
        var pos47: Int;
        var out35: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos48: Int;
        var out36: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos49: Int;
        var isBadAffix2: Null<Bool>;
        var var469: Int;
        var out37: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos50: Int;
        var out38: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos51: Int;
        var out39: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos52: Int;
        var isDmgAffix2: Null<Bool>;
        var var502: Int;
        var out40: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos53: Int;
        var out41: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos54: Int;
        var out42: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos55: Int;
        var notInScoring2: Null<Bool>;
        var var535: Int;
        var out43: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos56: Int;
        var out44: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos57: Int;
        var out45: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos58: Int;
        var syncBetweenPairedItems2: Null<Bool>;
        var var568: Int;
        var out46: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos59: Int;
        var costImpact2: Float;
        var out47: haxe.io.BytesBuffer;
        var pos60: Int;
        var pos61: Int;
        var bytesAlignBuffer: hl.Bytes;
        var var591: Single;
        var pos62: Int;
        var var599: Int;
        var desc2: String;
        var out48: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos63: Int;
        var ofString3: haxe.io.Bytes;
        var length4: Int;
        var var617: Int;
        var out49: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos64: Int;
        var out50: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos65: Int;
        var out51: haxe.io.BytesBuffer;
        var pos66: Int;
        var b49: hl.Bytes;
        var pos67: Int;
        var pos68: Int;
        var forbiddenAffixes2: Array<{ var affix: String; }>;
        var out52: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos69: Int;
        var length5: Int;
        var var667: Int;
        var out53: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos70: Int;
        var out54: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos71: Int;
        var out55: haxe.io.BytesBuffer;
        var pos72: Int;
        var b53: hl.Bytes;
        var pos73: Int;
        var pos74: Int;
        var out56: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos75: Int;
        var var712: Int;
        var var717: Int;
        var out57: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos76: Int;
        var out58: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos77: Int;
        var out59: haxe.io.BytesBuffer;
        var pos78: Int;
        var b57: hl.Bytes;
        var pos79: Int;
        var pos80: Int;
        var affix2: String;
        var out60: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos81: Int;
        var ofString4: haxe.io.Bytes;
        var length6: Int;
        var var765: Int;
        var out61: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos82: Int;
        var out62: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos83: Int;
        var out63: haxe.io.BytesBuffer;
        var pos84: Int;
        var b61: hl.Bytes;
        var pos85: Int;
        var pos86: Int;
        var forbiddenItem2: Array<{ var item: String; }>;
        var out64: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos87: Int;
        var length7: Int;
        var var815: Int;
        var out65: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos88: Int;
        var out66: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos89: Int;
        var out67: haxe.io.BytesBuffer;
        var pos90: Int;
        var b65: hl.Bytes;
        var pos91: Int;
        var pos92: Int;
        var out68: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos93: Int;
        var var861: Int;
        var var866: Int;
        var out69: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos94: Int;
        var out70: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos95: Int;
        var out71: haxe.io.BytesBuffer;
        var pos96: Int;
        var b69: hl.Bytes;
        var pos97: Int;
        var pos98: Int;
        var item3: String;
        var out72: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos99: Int;
        var ofString5: haxe.io.Bytes;
        var length8: Int;
        var var914: Int;
        var out73: haxe.io.BytesBuffer;
        var b71: hl.Bytes;
        var pos100: Int;
        var out74: haxe.io.BytesBuffer;
        var b72: hl.Bytes;
        var pos101: Int;
        var out75: haxe.io.BytesBuffer;
        var pos102: Int;
        var b73: hl.Bytes;
        var pos103: Int;
        var pos104: Int;
        var forbiddenTags2: Array<{ var tag: String; }>;
        var out76: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos105: Int;
        var length9: Int;
        var var964: Int;
        var out77: haxe.io.BytesBuffer;
        var b75: hl.Bytes;
        var pos106: Int;
        var out78: haxe.io.BytesBuffer;
        var b76: hl.Bytes;
        var pos107: Int;
        var out79: haxe.io.BytesBuffer;
        var pos108: Int;
        var b77: hl.Bytes;
        var pos109: Int;
        var pos110: Int;
        var out80: haxe.io.BytesBuffer;
        var b78: hl.Bytes;
        var pos111: Int;
        var var1009: Int;
        var var1014: Int;
        var out81: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos112: Int;
        var out82: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos113: Int;
        var out83: haxe.io.BytesBuffer;
        var pos114: Int;
        var b81: hl.Bytes;
        var pos115: Int;
        var pos116: Int;
        var tag2: String;
        var out84: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos117: Int;
        var ofString6: haxe.io.Bytes;
        var length10: Int;
        var var1062: Int;
        var out85: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos118: Int;
        var out86: haxe.io.BytesBuffer;
        var b84: hl.Bytes;
        var pos119: Int;
        var out87: haxe.io.BytesBuffer;
        var pos120: Int;
        var b85: hl.Bytes;
        var pos121: Int;
        var pos122: Int;
        var group2: Int;
        var out88: haxe.io.BytesBuffer;
        var b86: hl.Bytes;
        var pos123: Int;
        var out89: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos124: Int;
        var out90: haxe.io.BytesBuffer;
        var pos125: Int;
        var b88: hl.Bytes;
        var pos126: Int;
        var pos127: Int;
        var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; };
        var out91: haxe.io.BytesBuffer;
        var b89: hl.Bytes;
        var pos128: Int;
        var var1141: Int;
        var var1152: Int;
        var out92: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos129: Int;
        var out93: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos130: Int;
        var out94: haxe.io.BytesBuffer;
        var pos131: Int;
        var b92: hl.Bytes;
        var pos132: Int;
        var pos133: Int;
        var file2: String;
        var out95: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos134: Int;
        var ofString7: haxe.io.Bytes;
        var length11: Int;
        var var1200: Int;
        var out96: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos135: Int;
        var out97: haxe.io.BytesBuffer;
        var b95: hl.Bytes;
        var pos136: Int;
        var out98: haxe.io.BytesBuffer;
        var pos137: Int;
        var b96: hl.Bytes;
        var pos138: Int;
        var pos139: Int;
        var out99: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos140: Int;
        var out100: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos141: Int;
        var height2: Null<Int>;
        var height3: Int;
        var out101: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos142: Int;
        var out102: haxe.io.BytesBuffer;
        var b100: hl.Bytes;
        var pos143: Int;
        var out103: haxe.io.BytesBuffer;
        var pos144: Int;
        var b101: hl.Bytes;
        var pos145: Int;
        var pos146: Int;
        var size2: Int;
        var out104: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos147: Int;
        var out105: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos148: Int;
        var out106: haxe.io.BytesBuffer;
        var pos149: Int;
        var b104: hl.Bytes;
        var pos150: Int;
        var pos151: Int;
        var out107: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos152: Int;
        var out108: haxe.io.BytesBuffer;
        var b106: hl.Bytes;
        var pos153: Int;
        var width2: Null<Int>;
        var width3: Int;
        var out109: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos154: Int;
        var out110: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos155: Int;
        var out111: haxe.io.BytesBuffer;
        var pos156: Int;
        var b109: hl.Bytes;
        var pos157: Int;
        var pos158: Int;
        var x2: Int;
        var out112: haxe.io.BytesBuffer;
        var b110: hl.Bytes;
        var pos159: Int;
        var out113: haxe.io.BytesBuffer;
        var b111: hl.Bytes;
        var pos160: Int;
        var out114: haxe.io.BytesBuffer;
        var pos161: Int;
        var b112: hl.Bytes;
        var pos162: Int;
        var pos163: Int;
        var y2: Int;
        var out115: haxe.io.BytesBuffer;
        var b113: hl.Bytes;
        var pos164: Int;
        var out116: haxe.io.BytesBuffer;
        var b114: hl.Bytes;
        var pos165: Int;
        var out117: haxe.io.BytesBuffer;
        var pos166: Int;
        var b115: hl.Bytes;
        var pos167: Int;
        var pos168: Int;
        var id2: String;
        var out118: haxe.io.BytesBuffer;
        var b116: hl.Bytes;
        var pos169: Int;
        var ofString8: haxe.io.Bytes;
        var length12: Int;
        var var1453: Int;
        var out119: haxe.io.BytesBuffer;
        var b117: hl.Bytes;
        var pos170: Int;
        var out120: haxe.io.BytesBuffer;
        var b118: hl.Bytes;
        var pos171: Int;
        var out121: haxe.io.BytesBuffer;
        var pos172: Int;
        var b119: hl.Bytes;
        var pos173: Int;
        var pos174: Int;
        var index2: Int;
        var out122: haxe.io.BytesBuffer;
        var b120: hl.Bytes;
        var pos175: Int;
        var out123: haxe.io.BytesBuffer;
        var b121: hl.Bytes;
        var pos176: Int;
        var out124: haxe.io.BytesBuffer;
        var pos177: Int;
        var b122: hl.Bytes;
        var pos178: Int;
        var pos179: Int;
        var out125: haxe.io.BytesBuffer;
        var b123: hl.Bytes;
        var pos180: Int;
        var out126: haxe.io.BytesBuffer;
        var b124: hl.Bytes;
        var pos181: Int;
        var itemRestriction2: Null<Int>;
        var itemRestriction3: Int;
        var out127: haxe.io.BytesBuffer;
        var b125: hl.Bytes;
        var pos182: Int;
        var out128: haxe.io.BytesBuffer;
        var b126: hl.Bytes;
        var pos183: Int;
        var out129: haxe.io.BytesBuffer;
        var pos184: Int;
        var b127: hl.Bytes;
        var pos185: Int;
        var pos186: Int;
        var var1574: Int;
        var out130: haxe.io.BytesBuffer;
        var b128: hl.Bytes;
        var pos187: Int;
        var var1584: Int;
        var out131: haxe.io.BytesBuffer;
        var b129: hl.Bytes;
        var pos188: Int;
        var props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var out132: haxe.io.BytesBuffer;
        var b130: hl.Bytes;
        var pos189: Int;
        var var1606: Int;
        var var1646: Int;
        var out133: haxe.io.BytesBuffer;
        var b131: hl.Bytes;
        var pos190: Int;
        var out134: haxe.io.BytesBuffer;
        var b132: hl.Bytes;
        var pos191: Int;
        var out135: haxe.io.BytesBuffer;
        var pos192: Int;
        var b133: hl.Bytes;
        var pos193: Int;
        var pos194: Int;
        var out136: haxe.io.BytesBuffer;
        var b134: hl.Bytes;
        var pos195: Int;
        var out137: haxe.io.BytesBuffer;
        var b135: hl.Bytes;
        var pos196: Int;
        var aoeDuration2: Null<Float>;
        var aoeDuration3: Float;
        var out138: haxe.io.BytesBuffer;
        var pos197: Int;
        var pos198: Int;
        var bytesAlignBuffer2: hl.Bytes;
        var var1717: Single;
        var pos199: Int;
        var out139: haxe.io.BytesBuffer;
        var b136: hl.Bytes;
        var pos200: Int;
        var out140: haxe.io.BytesBuffer;
        var b137: hl.Bytes;
        var pos201: Int;
        var coolDown2: Null<Float>;
        var coolDown3: Float;
        var out141: haxe.io.BytesBuffer;
        var pos202: Int;
        var pos203: Int;
        var bytesAlignBuffer3: hl.Bytes;
        var var1767: Single;
        var pos204: Int;
        var out142: haxe.io.BytesBuffer;
        var b138: hl.Bytes;
        var pos205: Int;
        var out143: haxe.io.BytesBuffer;
        var b139: hl.Bytes;
        var pos206: Int;
        var count2: Null<Int>;
        var count3: Int;
        var out144: haxe.io.BytesBuffer;
        var b140: hl.Bytes;
        var pos207: Int;
        var out145: haxe.io.BytesBuffer;
        var b141: hl.Bytes;
        var pos208: Int;
        var out146: haxe.io.BytesBuffer;
        var pos209: Int;
        var b142: hl.Bytes;
        var pos210: Int;
        var pos211: Int;
        var out147: haxe.io.BytesBuffer;
        var b143: hl.Bytes;
        var pos212: Int;
        var out148: haxe.io.BytesBuffer;
        var b144: hl.Bytes;
        var pos213: Int;
        var dps2: Null<Int>;
        var dps3: Int;
        var out149: haxe.io.BytesBuffer;
        var b145: hl.Bytes;
        var pos214: Int;
        var out150: haxe.io.BytesBuffer;
        var b146: hl.Bytes;
        var pos215: Int;
        var out151: haxe.io.BytesBuffer;
        var pos216: Int;
        var b147: hl.Bytes;
        var pos217: Int;
        var pos218: Int;
        var out152: haxe.io.BytesBuffer;
        var b148: hl.Bytes;
        var pos219: Int;
        var out153: haxe.io.BytesBuffer;
        var b149: hl.Bytes;
        var pos220: Int;
        var duration3: Null<Float>;
        var duration4: Float;
        var out154: haxe.io.BytesBuffer;
        var pos221: Int;
        var pos222: Int;
        var bytesAlignBuffer4: hl.Bytes;
        var var1925: Single;
        var pos223: Int;
        var out155: haxe.io.BytesBuffer;
        var b150: hl.Bytes;
        var pos224: Int;
        var out156: haxe.io.BytesBuffer;
        var b151: hl.Bytes;
        var pos225: Int;
        var duration22: Null<Float>;
        var duration23: Float;
        var out157: haxe.io.BytesBuffer;
        var pos226: Int;
        var pos227: Int;
        var bytesAlignBuffer5: hl.Bytes;
        var var1975: Single;
        var pos228: Int;
        var item4: String;
        var out158: haxe.io.BytesBuffer;
        var b152: hl.Bytes;
        var pos229: Int;
        var ofString9: haxe.io.Bytes;
        var length13: Int;
        var var2002: Int;
        var out159: haxe.io.BytesBuffer;
        var b153: hl.Bytes;
        var pos230: Int;
        var out160: haxe.io.BytesBuffer;
        var b154: hl.Bytes;
        var pos231: Int;
        var out161: haxe.io.BytesBuffer;
        var pos232: Int;
        var b155: hl.Bytes;
        var pos233: Int;
        var pos234: Int;
        var out162: haxe.io.BytesBuffer;
        var b156: hl.Bytes;
        var pos235: Int;
        var out163: haxe.io.BytesBuffer;
        var b157: hl.Bytes;
        var pos236: Int;
        var multiplier2: Null<Float>;
        var multiplier3: Float;
        var out164: haxe.io.BytesBuffer;
        var pos237: Int;
        var pos238: Int;
        var bytesAlignBuffer6: hl.Bytes;
        var var2077: Single;
        var pos239: Int;
        var out165: haxe.io.BytesBuffer;
        var b158: hl.Bytes;
        var pos240: Int;
        var out166: haxe.io.BytesBuffer;
        var b159: hl.Bytes;
        var pos241: Int;
        var prct3: Null<Float>;
        var prct4: Float;
        var out167: haxe.io.BytesBuffer;
        var pos242: Int;
        var pos243: Int;
        var bytesAlignBuffer7: hl.Bytes;
        var var2135: Single;
        var pos244: Int;
        var out168: haxe.io.BytesBuffer;
        var b160: hl.Bytes;
        var pos245: Int;
        var out169: haxe.io.BytesBuffer;
        var b161: hl.Bytes;
        var pos246: Int;
        var prct22: Null<Float>;
        var prct23: Float;
        var out170: haxe.io.BytesBuffer;
        var pos247: Int;
        var pos248: Int;
        var bytesAlignBuffer8: hl.Bytes;
        var var2185: Single;
        var pos249: Int;
        var out171: haxe.io.BytesBuffer;
        var b162: hl.Bytes;
        var pos250: Int;
        var out172: haxe.io.BytesBuffer;
        var b163: hl.Bytes;
        var pos251: Int;
        var radius2: Null<Float>;
        var radius3: Float;
        var out173: haxe.io.BytesBuffer;
        var pos252: Int;
        var pos253: Int;
        var bytesAlignBuffer9: hl.Bytes;
        var var2235: Single;
        var pos254: Int;
        var requiredTags2: Array<{ var tag: String; }>;
        var out174: haxe.io.BytesBuffer;
        var b164: hl.Bytes;
        var pos255: Int;
        var length14: Int;
        var var2260: Int;
        var out175: haxe.io.BytesBuffer;
        var b165: hl.Bytes;
        var pos256: Int;
        var out176: haxe.io.BytesBuffer;
        var b166: hl.Bytes;
        var pos257: Int;
        var out177: haxe.io.BytesBuffer;
        var pos258: Int;
        var b167: hl.Bytes;
        var pos259: Int;
        var pos260: Int;
        var out178: haxe.io.BytesBuffer;
        var b168: hl.Bytes;
        var pos261: Int;
        var var2306: Int;
        var var2311: Int;
        var out179: haxe.io.BytesBuffer;
        var b169: hl.Bytes;
        var pos262: Int;
        var out180: haxe.io.BytesBuffer;
        var b170: hl.Bytes;
        var pos263: Int;
        var out181: haxe.io.BytesBuffer;
        var pos264: Int;
        var b171: hl.Bytes;
        var pos265: Int;
        var pos266: Int;
        var tag3: String;
        var out182: haxe.io.BytesBuffer;
        var b172: hl.Bytes;
        var pos267: Int;
        var ofString10: haxe.io.Bytes;
        var length15: Int;
        var var2359: Int;
        var out183: haxe.io.BytesBuffer;
        var b173: hl.Bytes;
        var pos268: Int;
        var out184: haxe.io.BytesBuffer;
        var b174: hl.Bytes;
        var pos269: Int;
        var out185: haxe.io.BytesBuffer;
        var pos270: Int;
        var b175: hl.Bytes;
        var pos271: Int;
        var pos272: Int;
        var sortPriority2: Int;
        var out186: haxe.io.BytesBuffer;
        var b176: hl.Bytes;
        var pos273: Int;
        var out187: haxe.io.BytesBuffer;
        var b177: hl.Bytes;
        var pos274: Int;
        var out188: haxe.io.BytesBuffer;
        var pos275: Int;
        var b178: hl.Bytes;
        var pos276: Int;
        var pos277: Int;
        var synergy2: Array<{ var tag: String; var trigger: Bool; }>;
        var out189: haxe.io.BytesBuffer;
        var b179: hl.Bytes;
        var pos278: Int;
        var length16: Int;
        var var2440: Int;
        var out190: haxe.io.BytesBuffer;
        var b180: hl.Bytes;
        var pos279: Int;
        var out191: haxe.io.BytesBuffer;
        var b181: hl.Bytes;
        var pos280: Int;
        var out192: haxe.io.BytesBuffer;
        var pos281: Int;
        var b182: hl.Bytes;
        var pos282: Int;
        var pos283: Int;
        var out193: haxe.io.BytesBuffer;
        var b183: hl.Bytes;
        var pos284: Int;
        var var2485: Int;
        var var2490: Int;
        var out194: haxe.io.BytesBuffer;
        var b184: hl.Bytes;
        var pos285: Int;
        var out195: haxe.io.BytesBuffer;
        var b185: hl.Bytes;
        var pos286: Int;
        var out196: haxe.io.BytesBuffer;
        var pos287: Int;
        var b186: hl.Bytes;
        var pos288: Int;
        var pos289: Int;
        var tag4: String;
        var out197: haxe.io.BytesBuffer;
        var b187: hl.Bytes;
        var pos290: Int;
        var ofString11: haxe.io.Bytes;
        var length17: Int;
        var var2538: Int;
        var out198: haxe.io.BytesBuffer;
        var b188: hl.Bytes;
        var pos291: Int;
        var out199: haxe.io.BytesBuffer;
        var b189: hl.Bytes;
        var pos292: Int;
        var out200: haxe.io.BytesBuffer;
        var pos293: Int;
        var b190: hl.Bytes;
        var pos294: Int;
        var pos295: Int;
        var var2574: Int;
        var out201: haxe.io.BytesBuffer;
        var b191: hl.Bytes;
        var pos296: Int;
        super.serialize(__ctx);
        var affixes2: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }> = cast this.affixes;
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
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var44;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var44);
                @:privateAccess out5.pos += 4;
            }
            for (var12 in affixes2) {
                if (var12 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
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
                    var121 = var86 + 1;
                    if (var86 + 1 >= 0 && var86 + 1 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var121;
                    } else {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b7 = (@:privateAccess out8.b);
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out9 = __ctx.out;
                        pos8 = (@:privateAccess out9.pos);
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        b8 = (@:privateAccess out9.b);
                        pos9 = (@:privateAccess out9.pos);
                        b8.setI32((@:privateAccess out9.pos), var121);
                        pos10 = (@:privateAccess out9.pos);
                        @:privateAccess out9.pos += 4;
                    }
                    var150 = (var12.allowStacking ? 1 : 0);
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b9 = (@:privateAccess out10.b);
                    pos11 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos11 + 1;
                    b9[pos11] = var150;
                    if (var86 & 1 != 0) {
                        bonusItem2 = cast var12.bonusItem;
                        if (bonusItem2 == null) {
                            out11 = __ctx.out;
                            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                                (@:privateAccess out11.__expand(0));
                            }
                            b10 = (@:privateAccess out11.b);
                            pos12 = (@:privateAccess out11.pos);
                            @:privateAccess out11.pos = pos12 + 1;
                            b10[pos12] = 0;
                        } else {
                            length2 = bonusItem2.length;
                            var174 = bonusItem2.length + 1;
                            if (var174 >= 0 && var174 < 128) {
                                out12 = __ctx.out;
                                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                                    (@:privateAccess out12.__expand(0));
                                }
                                b11 = (@:privateAccess out12.b);
                                pos13 = (@:privateAccess out12.pos);
                                @:privateAccess out12.pos = pos13 + 1;
                                b11[pos13] = var174;
                            } else {
                                out13 = __ctx.out;
                                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                                    (@:privateAccess out13.__expand(0));
                                }
                                b12 = (@:privateAccess out13.b);
                                pos14 = (@:privateAccess out13.pos);
                                @:privateAccess out13.pos = pos14 + 1;
                                b12[pos14] = 128;
                                out14 = __ctx.out;
                                pos15 = (@:privateAccess out14.pos);
                                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                                    (@:privateAccess out14.__expand(0));
                                }
                                b13 = (@:privateAccess out14.b);
                                pos16 = (@:privateAccess out14.pos);
                                b13.setI32((@:privateAccess out14.pos), var174);
                                pos17 = (@:privateAccess out14.pos);
                                @:privateAccess out14.pos += 4;
                            }
                            for (var24 in bonusItem2) {
                                if (var24 == null) {
                                    out15 = __ctx.out;
                                    if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                                        (@:privateAccess out15.__expand(0));
                                    }
                                    b14 = (@:privateAccess out15.b);
                                    pos18 = (@:privateAccess out15.pos);
                                    @:privateAccess out15.pos = pos18 + 1;
                                    b14[pos18] = 0;
                                } else {
                                    var219 = 0;
                                    if (var24.item != null) {
                                        var219 = var219 | 1;
                                    }
                                    var224 = var219 + 1;
                                    if (var219 + 1 >= 0 && var219 + 1 < 128) {
                                        out16 = __ctx.out;
                                        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                                            (@:privateAccess out16.__expand(0));
                                        }
                                        b15 = (@:privateAccess out16.b);
                                        pos19 = (@:privateAccess out16.pos);
                                        @:privateAccess out16.pos = pos19 + 1;
                                        b15[pos19] = var224;
                                    } else {
                                        out17 = __ctx.out;
                                        if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                                            (@:privateAccess out17.__expand(0));
                                        }
                                        b16 = (@:privateAccess out17.b);
                                        pos20 = (@:privateAccess out17.pos);
                                        @:privateAccess out17.pos = pos20 + 1;
                                        b16[pos20] = 128;
                                        out18 = __ctx.out;
                                        pos21 = (@:privateAccess out18.pos);
                                        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                                            (@:privateAccess out18.__expand(0));
                                        }
                                        b17 = (@:privateAccess out18.b);
                                        pos22 = (@:privateAccess out18.pos);
                                        b17.setI32((@:privateAccess out18.pos), var224);
                                        pos23 = (@:privateAccess out18.pos);
                                        @:privateAccess out18.pos += 4;
                                    }
                                    if (var219 & 1 != 0) {
                                        item2 = var24.item;
                                        if (item2 == null) {
                                            out19 = __ctx.out;
                                            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                                                (@:privateAccess out19.__expand(0));
                                            }
                                            b18 = (@:privateAccess out19.b);
                                            pos24 = (@:privateAccess out19.pos);
                                            @:privateAccess out19.pos = pos24 + 1;
                                            b18[pos24] = 0;
                                        } else {
                                            ofString2 = haxe.io.Bytes.ofString(item2, null);
                                            length3 = ofString2.length;
                                            var268 = ofString2.length + 1;
                                            if (var268 >= 0 && var268 < 128) {
                                                out20 = __ctx.out;
                                                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                                                    (@:privateAccess out20.__expand(0));
                                                }
                                                b19 = (@:privateAccess out20.b);
                                                pos25 = (@:privateAccess out20.pos);
                                                @:privateAccess out20.pos = pos25 + 1;
                                                b19[pos25] = var268;
                                            } else {
                                                out21 = __ctx.out;
                                                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                                                    (@:privateAccess out21.__expand(0));
                                                }
                                                b20 = (@:privateAccess out21.b);
                                                pos26 = (@:privateAccess out21.pos);
                                                @:privateAccess out21.pos = pos26 + 1;
                                                b20[pos26] = 128;
                                                out22 = __ctx.out;
                                                pos27 = (@:privateAccess out22.pos);
                                                if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                                                    (@:privateAccess out22.__expand(0));
                                                }
                                                b21 = (@:privateAccess out22.b);
                                                pos28 = (@:privateAccess out22.pos);
                                                b21.setI32((@:privateAccess out22.pos), var268);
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
                    chance2 = var12.chance;
                    if (chance2 >= 0 && chance2 < 128) {
                        out23 = __ctx.out;
                        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                            (@:privateAccess out23.__expand(0));
                        }
                        b22 = (@:privateAccess out23.b);
                        pos30 = (@:privateAccess out23.pos);
                        @:privateAccess out23.pos = pos30 + 1;
                        b22[pos30] = chance2;
                    } else {
                        out24 = __ctx.out;
                        if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                            (@:privateAccess out24.__expand(0));
                        }
                        b23 = (@:privateAccess out24.b);
                        pos31 = (@:privateAccess out24.pos);
                        @:privateAccess out24.pos = pos31 + 1;
                        b23[pos31] = 128;
                        out25 = __ctx.out;
                        pos32 = (@:privateAccess out25.pos);
                        if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                            (@:privateAccess out25.__expand(0));
                        }
                        b24 = (@:privateAccess out25.b);
                        pos33 = (@:privateAccess out25.pos);
                        b24.setI32((@:privateAccess out25.pos), chance2);
                        pos34 = (@:privateAccess out25.pos);
                        @:privateAccess out25.pos += 4;
                    }
                    if (var86 & 2 != 0) {
                        if (var12.color == null) {
                            out26 = __ctx.out;
                            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                                (@:privateAccess out26.__expand(0));
                            }
                            b25 = (@:privateAccess out26.b);
                            pos35 = (@:privateAccess out26.pos);
                            @:privateAccess out26.pos = pos35 + 1;
                            b25[pos35] = 0;
                        } else {
                            out27 = __ctx.out;
                            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                                (@:privateAccess out27.__expand(0));
                            }
                            b26 = (@:privateAccess out27.b);
                            pos36 = (@:privateAccess out27.pos);
                            @:privateAccess out27.pos = pos36 + 1;
                            b26[pos36] = 1;
                            color2 = var12.color;
                            color3 = cast(var12.color, Int);
                            if (color3 >= 0 && color3 < 128) {
                                out28 = __ctx.out;
                                if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                                    (@:privateAccess out28.__expand(0));
                                }
                                b27 = (@:privateAccess out28.b);
                                pos37 = (@:privateAccess out28.pos);
                                @:privateAccess out28.pos = pos37 + 1;
                                b27[pos37] = color3;
                            } else {
                                out29 = __ctx.out;
                                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                    (@:privateAccess out29.__expand(0));
                                }
                                b28 = (@:privateAccess out29.b);
                                pos38 = (@:privateAccess out29.pos);
                                @:privateAccess out29.pos = pos38 + 1;
                                b28[pos38] = 128;
                                out30 = __ctx.out;
                                pos39 = (@:privateAccess out30.pos);
                                if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                                    (@:privateAccess out30.__expand(0));
                                }
                                b29 = (@:privateAccess out30.b);
                                pos40 = (@:privateAccess out30.pos);
                                b29.setI32((@:privateAccess out30.pos), color3);
                                pos41 = (@:privateAccess out30.pos);
                                @:privateAccess out30.pos += 4;
                            }
                        }
                    }
                    if (var86 & 4 != 0) {
                        commonProps2 = var12.commonProps;
                        if (commonProps2 == null) {
                            out31 = __ctx.out;
                            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                                (@:privateAccess out31.__expand(0));
                            }
                            b30 = (@:privateAccess out31.b);
                            pos42 = (@:privateAccess out31.pos);
                            @:privateAccess out31.pos = pos42 + 1;
                            b30[pos42] = 0;
                        } else {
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
                            var414 = var401 + 1;
                            if (var401 + 1 >= 0 && var401 + 1 < 128) {
                                out32 = __ctx.out;
                                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                                    (@:privateAccess out32.__expand(0));
                                }
                                b31 = (@:privateAccess out32.b);
                                pos43 = (@:privateAccess out32.pos);
                                @:privateAccess out32.pos = pos43 + 1;
                                b31[pos43] = var414;
                            } else {
                                out33 = __ctx.out;
                                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                                    (@:privateAccess out33.__expand(0));
                                }
                                b32 = (@:privateAccess out33.b);
                                pos44 = (@:privateAccess out33.pos);
                                @:privateAccess out33.pos = pos44 + 1;
                                b32[pos44] = 128;
                                out34 = __ctx.out;
                                pos45 = (@:privateAccess out34.pos);
                                if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                                    (@:privateAccess out34.__expand(0));
                                }
                                b33 = (@:privateAccess out34.b);
                                pos46 = (@:privateAccess out34.pos);
                                b33.setI32((@:privateAccess out34.pos), var414);
                                pos47 = (@:privateAccess out34.pos);
                                @:privateAccess out34.pos += 4;
                            }
                            if (var401 & 1 != 0) {
                                if (commonProps2.isBadAffix == null) {
                                    out35 = __ctx.out;
                                    if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                                        (@:privateAccess out35.__expand(0));
                                    }
                                    b34 = (@:privateAccess out35.b);
                                    pos48 = (@:privateAccess out35.pos);
                                    @:privateAccess out35.pos = pos48 + 1;
                                    b34[pos48] = 0;
                                } else {
                                    out36 = __ctx.out;
                                    if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                                        (@:privateAccess out36.__expand(0));
                                    }
                                    b35 = (@:privateAccess out36.b);
                                    pos49 = (@:privateAccess out36.pos);
                                    @:privateAccess out36.pos = pos49 + 1;
                                    b35[pos49] = 1;
                                    isBadAffix2 = commonProps2.isBadAffix;
                                    var469 = (cast(commonProps2.isBadAffix, Bool) ? 1 : 0);
                                    out37 = __ctx.out;
                                    if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                                        (@:privateAccess out37.__expand(0));
                                    }
                                    b36 = (@:privateAccess out37.b);
                                    pos50 = (@:privateAccess out37.pos);
                                    @:privateAccess out37.pos = pos50 + 1;
                                    b36[pos50] = var469;
                                }
                            }
                            if (var401 & 2 != 0) {
                                if (commonProps2.isDmgAffix == null) {
                                    out38 = __ctx.out;
                                    if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                                        (@:privateAccess out38.__expand(0));
                                    }
                                    b37 = (@:privateAccess out38.b);
                                    pos51 = (@:privateAccess out38.pos);
                                    @:privateAccess out38.pos = pos51 + 1;
                                    b37[pos51] = 0;
                                } else {
                                    out39 = __ctx.out;
                                    if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                                        (@:privateAccess out39.__expand(0));
                                    }
                                    b38 = (@:privateAccess out39.b);
                                    pos52 = (@:privateAccess out39.pos);
                                    @:privateAccess out39.pos = pos52 + 1;
                                    b38[pos52] = 1;
                                    isDmgAffix2 = commonProps2.isDmgAffix;
                                    var502 = (cast(commonProps2.isDmgAffix, Bool) ? 1 : 0);
                                    out40 = __ctx.out;
                                    if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                                        (@:privateAccess out40.__expand(0));
                                    }
                                    b39 = (@:privateAccess out40.b);
                                    pos53 = (@:privateAccess out40.pos);
                                    @:privateAccess out40.pos = pos53 + 1;
                                    b39[pos53] = var502;
                                }
                            }
                            if (var401 & 4 != 0) {
                                if (commonProps2.notInScoring == null) {
                                    out41 = __ctx.out;
                                    if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                                        (@:privateAccess out41.__expand(0));
                                    }
                                    b40 = (@:privateAccess out41.b);
                                    pos54 = (@:privateAccess out41.pos);
                                    @:privateAccess out41.pos = pos54 + 1;
                                    b40[pos54] = 0;
                                } else {
                                    out42 = __ctx.out;
                                    if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                                        (@:privateAccess out42.__expand(0));
                                    }
                                    b41 = (@:privateAccess out42.b);
                                    pos55 = (@:privateAccess out42.pos);
                                    @:privateAccess out42.pos = pos55 + 1;
                                    b41[pos55] = 1;
                                    notInScoring2 = commonProps2.notInScoring;
                                    var535 = (cast(commonProps2.notInScoring, Bool) ? 1 : 0);
                                    out43 = __ctx.out;
                                    if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                                        (@:privateAccess out43.__expand(0));
                                    }
                                    b42 = (@:privateAccess out43.b);
                                    pos56 = (@:privateAccess out43.pos);
                                    @:privateAccess out43.pos = pos56 + 1;
                                    b42[pos56] = var535;
                                }
                            }
                            if (var401 & 8 != 0) {
                                if (commonProps2.syncBetweenPairedItems == null) {
                                    out44 = __ctx.out;
                                    if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                                        (@:privateAccess out44.__expand(0));
                                    }
                                    b43 = (@:privateAccess out44.b);
                                    pos57 = (@:privateAccess out44.pos);
                                    @:privateAccess out44.pos = pos57 + 1;
                                    b43[pos57] = 0;
                                } else {
                                    out45 = __ctx.out;
                                    if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                                        (@:privateAccess out45.__expand(0));
                                    }
                                    b44 = (@:privateAccess out45.b);
                                    pos58 = (@:privateAccess out45.pos);
                                    @:privateAccess out45.pos = pos58 + 1;
                                    b44[pos58] = 1;
                                    syncBetweenPairedItems2 = commonProps2.syncBetweenPairedItems;
                                    var568 = (cast(commonProps2.syncBetweenPairedItems, Bool) ? 1 : 0);
                                    out46 = __ctx.out;
                                    if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                                        (@:privateAccess out46.__expand(0));
                                    }
                                    b45 = (@:privateAccess out46.b);
                                    pos59 = (@:privateAccess out46.pos);
                                    @:privateAccess out46.pos = pos59 + 1;
                                    b45[pos59] = var568;
                                }
                            }
                        }
                    }
                    costImpact2 = var12.costImpact;
                    out47 = __ctx.out;
                    pos60 = (@:privateAccess out47.pos);
                    if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                        (@:privateAccess out47.__expand(0));
                    }
                    pos61 = (@:privateAccess out47.pos);
                    if ((@:privateAccess out47.pos) & 3 == 0) {
                        (@:privateAccess out47.b).setF32((@:privateAccess out47.pos), costImpact2);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        var591 = costImpact2;
                        bytesAlignBuffer.setF32(0, var591);
                        ((@:privateAccess out47.b)).blit((@:privateAccess out47.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    pos62 = (@:privateAccess out47.pos);
                    var599 = (@:privateAccess out47.pos) + 4;
                    @:privateAccess out47.pos = var599;
                    if (var86 & 8 != 0) {
                        desc2 = var12.desc;
                        if (desc2 == null) {
                            out48 = __ctx.out;
                            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                (@:privateAccess out48.__expand(0));
                            }
                            b46 = (@:privateAccess out48.b);
                            pos63 = (@:privateAccess out48.pos);
                            @:privateAccess out48.pos = pos63 + 1;
                            b46[pos63] = 0;
                        } else {
                            ofString3 = haxe.io.Bytes.ofString(desc2, null);
                            length4 = ofString3.length;
                            var617 = ofString3.length + 1;
                            if (var617 >= 0 && var617 < 128) {
                                out49 = __ctx.out;
                                if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                    (@:privateAccess out49.__expand(0));
                                }
                                b47 = (@:privateAccess out49.b);
                                pos64 = (@:privateAccess out49.pos);
                                @:privateAccess out49.pos = pos64 + 1;
                                b47[pos64] = var617;
                            } else {
                                out50 = __ctx.out;
                                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                    (@:privateAccess out50.__expand(0));
                                }
                                b48 = (@:privateAccess out50.b);
                                pos65 = (@:privateAccess out50.pos);
                                @:privateAccess out50.pos = pos65 + 1;
                                b48[pos65] = 128;
                                out51 = __ctx.out;
                                pos66 = (@:privateAccess out51.pos);
                                if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                                    (@:privateAccess out51.__expand(0));
                                }
                                b49 = (@:privateAccess out51.b);
                                pos67 = (@:privateAccess out51.pos);
                                b49.setI32((@:privateAccess out51.pos), var617);
                                pos68 = (@:privateAccess out51.pos);
                                @:privateAccess out51.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    if (var86 & 16 != 0) {
                        forbiddenAffixes2 = cast var12.forbiddenAffixes;
                        if (forbiddenAffixes2 == null) {
                            out52 = __ctx.out;
                            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                                (@:privateAccess out52.__expand(0));
                            }
                            b50 = (@:privateAccess out52.b);
                            pos69 = (@:privateAccess out52.pos);
                            @:privateAccess out52.pos = pos69 + 1;
                            b50[pos69] = 0;
                        } else {
                            length5 = forbiddenAffixes2.length;
                            var667 = forbiddenAffixes2.length + 1;
                            if (var667 >= 0 && var667 < 128) {
                                out53 = __ctx.out;
                                if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                    (@:privateAccess out53.__expand(0));
                                }
                                b51 = (@:privateAccess out53.b);
                                pos70 = (@:privateAccess out53.pos);
                                @:privateAccess out53.pos = pos70 + 1;
                                b51[pos70] = var667;
                            } else {
                                out54 = __ctx.out;
                                if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                                    (@:privateAccess out54.__expand(0));
                                }
                                b52 = (@:privateAccess out54.b);
                                pos71 = (@:privateAccess out54.pos);
                                @:privateAccess out54.pos = pos71 + 1;
                                b52[pos71] = 128;
                                out55 = __ctx.out;
                                pos72 = (@:privateAccess out55.pos);
                                if ((@:privateAccess out55.size) < (@:privateAccess out55.pos) + 4) {
                                    (@:privateAccess out55.__expand(0));
                                }
                                b53 = (@:privateAccess out55.b);
                                pos73 = (@:privateAccess out55.pos);
                                b53.setI32((@:privateAccess out55.pos), var667);
                                pos74 = (@:privateAccess out55.pos);
                                @:privateAccess out55.pos += 4;
                            }
                            for (var33 in forbiddenAffixes2) {
                                if (var33 == null) {
                                    out56 = __ctx.out;
                                    if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                        (@:privateAccess out56.__expand(0));
                                    }
                                    b54 = (@:privateAccess out56.b);
                                    pos75 = (@:privateAccess out56.pos);
                                    @:privateAccess out56.pos = pos75 + 1;
                                    b54[pos75] = 0;
                                } else {
                                    var712 = 0;
                                    if (var33.affix != null) {
                                        var712 = var712 | 1;
                                    }
                                    var717 = var712 + 1;
                                    if (var712 + 1 >= 0 && var712 + 1 < 128) {
                                        out57 = __ctx.out;
                                        if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                            (@:privateAccess out57.__expand(0));
                                        }
                                        b55 = (@:privateAccess out57.b);
                                        pos76 = (@:privateAccess out57.pos);
                                        @:privateAccess out57.pos = pos76 + 1;
                                        b55[pos76] = var717;
                                    } else {
                                        out58 = __ctx.out;
                                        if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                                            (@:privateAccess out58.__expand(0));
                                        }
                                        b56 = (@:privateAccess out58.b);
                                        pos77 = (@:privateAccess out58.pos);
                                        @:privateAccess out58.pos = pos77 + 1;
                                        b56[pos77] = 128;
                                        out59 = __ctx.out;
                                        pos78 = (@:privateAccess out59.pos);
                                        if ((@:privateAccess out59.size) < (@:privateAccess out59.pos) + 4) {
                                            (@:privateAccess out59.__expand(0));
                                        }
                                        b57 = (@:privateAccess out59.b);
                                        pos79 = (@:privateAccess out59.pos);
                                        b57.setI32((@:privateAccess out59.pos), var717);
                                        pos80 = (@:privateAccess out59.pos);
                                        @:privateAccess out59.pos += 4;
                                    }
                                    if (var712 & 1 != 0) {
                                        affix2 = var33.affix;
                                        if (affix2 == null) {
                                            out60 = __ctx.out;
                                            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                                (@:privateAccess out60.__expand(0));
                                            }
                                            b58 = (@:privateAccess out60.b);
                                            pos81 = (@:privateAccess out60.pos);
                                            @:privateAccess out60.pos = pos81 + 1;
                                            b58[pos81] = 0;
                                        } else {
                                            ofString4 = haxe.io.Bytes.ofString(affix2, null);
                                            length6 = ofString4.length;
                                            var765 = ofString4.length + 1;
                                            if (var765 >= 0 && var765 < 128) {
                                                out61 = __ctx.out;
                                                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                                                    (@:privateAccess out61.__expand(0));
                                                }
                                                b59 = (@:privateAccess out61.b);
                                                pos82 = (@:privateAccess out61.pos);
                                                @:privateAccess out61.pos = pos82 + 1;
                                                b59[pos82] = var765;
                                            } else {
                                                out62 = __ctx.out;
                                                if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                                    (@:privateAccess out62.__expand(0));
                                                }
                                                b60 = (@:privateAccess out62.b);
                                                pos83 = (@:privateAccess out62.pos);
                                                @:privateAccess out62.pos = pos83 + 1;
                                                b60[pos83] = 128;
                                                out63 = __ctx.out;
                                                pos84 = (@:privateAccess out63.pos);
                                                if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                                                    (@:privateAccess out63.__expand(0));
                                                }
                                                b61 = (@:privateAccess out63.b);
                                                pos85 = (@:privateAccess out63.pos);
                                                b61.setI32((@:privateAccess out63.pos), var765);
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
                        forbiddenItem2 = cast var12.forbiddenItem;
                        if (forbiddenItem2 == null) {
                            out64 = __ctx.out;
                            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                (@:privateAccess out64.__expand(0));
                            }
                            b62 = (@:privateAccess out64.b);
                            pos87 = (@:privateAccess out64.pos);
                            @:privateAccess out64.pos = pos87 + 1;
                            b62[pos87] = 0;
                        } else {
                            length7 = forbiddenItem2.length;
                            var815 = forbiddenItem2.length + 1;
                            if (var815 >= 0 && var815 < 128) {
                                out65 = __ctx.out;
                                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                    (@:privateAccess out65.__expand(0));
                                }
                                b63 = (@:privateAccess out65.b);
                                pos88 = (@:privateAccess out65.pos);
                                @:privateAccess out65.pos = pos88 + 1;
                                b63[pos88] = var815;
                            } else {
                                out66 = __ctx.out;
                                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                                    (@:privateAccess out66.__expand(0));
                                }
                                b64 = (@:privateAccess out66.b);
                                pos89 = (@:privateAccess out66.pos);
                                @:privateAccess out66.pos = pos89 + 1;
                                b64[pos89] = 128;
                                out67 = __ctx.out;
                                pos90 = (@:privateAccess out67.pos);
                                if ((@:privateAccess out67.size) < (@:privateAccess out67.pos) + 4) {
                                    (@:privateAccess out67.__expand(0));
                                }
                                b65 = (@:privateAccess out67.b);
                                pos91 = (@:privateAccess out67.pos);
                                b65.setI32((@:privateAccess out67.pos), var815);
                                pos92 = (@:privateAccess out67.pos);
                                @:privateAccess out67.pos += 4;
                            }
                            for (var849 in forbiddenItem2) {
                                if (var849 == null) {
                                    out68 = __ctx.out;
                                    if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                                        (@:privateAccess out68.__expand(0));
                                    }
                                    b66 = (@:privateAccess out68.b);
                                    pos93 = (@:privateAccess out68.pos);
                                    @:privateAccess out68.pos = pos93 + 1;
                                    b66[pos93] = 0;
                                } else {
                                    var861 = 0;
                                    if (var849.item != null) {
                                        var861 = var861 | 1;
                                    }
                                    var866 = var861 + 1;
                                    if (var861 + 1 >= 0 && var861 + 1 < 128) {
                                        out69 = __ctx.out;
                                        if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                                            (@:privateAccess out69.__expand(0));
                                        }
                                        b67 = (@:privateAccess out69.b);
                                        pos94 = (@:privateAccess out69.pos);
                                        @:privateAccess out69.pos = pos94 + 1;
                                        b67[pos94] = var866;
                                    } else {
                                        out70 = __ctx.out;
                                        if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                                            (@:privateAccess out70.__expand(0));
                                        }
                                        b68 = (@:privateAccess out70.b);
                                        pos95 = (@:privateAccess out70.pos);
                                        @:privateAccess out70.pos = pos95 + 1;
                                        b68[pos95] = 128;
                                        out71 = __ctx.out;
                                        pos96 = (@:privateAccess out71.pos);
                                        if ((@:privateAccess out71.size) < (@:privateAccess out71.pos) + 4) {
                                            (@:privateAccess out71.__expand(0));
                                        }
                                        b69 = (@:privateAccess out71.b);
                                        pos97 = (@:privateAccess out71.pos);
                                        b69.setI32((@:privateAccess out71.pos), var866);
                                        pos98 = (@:privateAccess out71.pos);
                                        @:privateAccess out71.pos += 4;
                                    }
                                    if (var861 & 1 != 0) {
                                        item3 = var849.item;
                                        if (item3 == null) {
                                            out72 = __ctx.out;
                                            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                                                (@:privateAccess out72.__expand(0));
                                            }
                                            b70 = (@:privateAccess out72.b);
                                            pos99 = (@:privateAccess out72.pos);
                                            @:privateAccess out72.pos = pos99 + 1;
                                            b70[pos99] = 0;
                                        } else {
                                            ofString5 = haxe.io.Bytes.ofString(item3, null);
                                            length8 = ofString5.length;
                                            var914 = ofString5.length + 1;
                                            if (var914 >= 0 && var914 < 128) {
                                                out73 = __ctx.out;
                                                if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                                                    (@:privateAccess out73.__expand(0));
                                                }
                                                b71 = (@:privateAccess out73.b);
                                                pos100 = (@:privateAccess out73.pos);
                                                @:privateAccess out73.pos = pos100 + 1;
                                                b71[pos100] = var914;
                                            } else {
                                                out74 = __ctx.out;
                                                if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                                                    (@:privateAccess out74.__expand(0));
                                                }
                                                b72 = (@:privateAccess out74.b);
                                                pos101 = (@:privateAccess out74.pos);
                                                @:privateAccess out74.pos = pos101 + 1;
                                                b72[pos101] = 128;
                                                out75 = __ctx.out;
                                                pos102 = (@:privateAccess out75.pos);
                                                if ((@:privateAccess out75.size) < (@:privateAccess out75.pos) + 4) {
                                                    (@:privateAccess out75.__expand(0));
                                                }
                                                b73 = (@:privateAccess out75.b);
                                                pos103 = (@:privateAccess out75.pos);
                                                b73.setI32((@:privateAccess out75.pos), var914);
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
                        forbiddenTags2 = cast var12.forbiddenTags;
                        if (forbiddenTags2 == null) {
                            out76 = __ctx.out;
                            if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                                (@:privateAccess out76.__expand(0));
                            }
                            b74 = (@:privateAccess out76.b);
                            pos105 = (@:privateAccess out76.pos);
                            @:privateAccess out76.pos = pos105 + 1;
                            b74[pos105] = 0;
                        } else {
                            length9 = forbiddenTags2.length;
                            var964 = forbiddenTags2.length + 1;
                            if (var964 >= 0 && var964 < 128) {
                                out77 = __ctx.out;
                                if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                                    (@:privateAccess out77.__expand(0));
                                }
                                b75 = (@:privateAccess out77.b);
                                pos106 = (@:privateAccess out77.pos);
                                @:privateAccess out77.pos = pos106 + 1;
                                b75[pos106] = var964;
                            } else {
                                out78 = __ctx.out;
                                if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                    (@:privateAccess out78.__expand(0));
                                }
                                b76 = (@:privateAccess out78.b);
                                pos107 = (@:privateAccess out78.pos);
                                @:privateAccess out78.pos = pos107 + 1;
                                b76[pos107] = 128;
                                out79 = __ctx.out;
                                pos108 = (@:privateAccess out79.pos);
                                if ((@:privateAccess out79.size) < (@:privateAccess out79.pos) + 4) {
                                    (@:privateAccess out79.__expand(0));
                                }
                                b77 = (@:privateAccess out79.b);
                                pos109 = (@:privateAccess out79.pos);
                                b77.setI32((@:privateAccess out79.pos), var964);
                                pos110 = (@:privateAccess out79.pos);
                                @:privateAccess out79.pos += 4;
                            }
                            for (var34 in forbiddenTags2) {
                                if (var34 == null) {
                                    out80 = __ctx.out;
                                    if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                                        (@:privateAccess out80.__expand(0));
                                    }
                                    b78 = (@:privateAccess out80.b);
                                    pos111 = (@:privateAccess out80.pos);
                                    @:privateAccess out80.pos = pos111 + 1;
                                    b78[pos111] = 0;
                                } else {
                                    var1009 = 0;
                                    if (var34.tag != null) {
                                        var1009 = var1009 | 1;
                                    }
                                    var1014 = var1009 + 1;
                                    if (var1009 + 1 >= 0 && var1009 + 1 < 128) {
                                        out81 = __ctx.out;
                                        if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                                            (@:privateAccess out81.__expand(0));
                                        }
                                        b79 = (@:privateAccess out81.b);
                                        pos112 = (@:privateAccess out81.pos);
                                        @:privateAccess out81.pos = pos112 + 1;
                                        b79[pos112] = var1014;
                                    } else {
                                        out82 = __ctx.out;
                                        if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                                            (@:privateAccess out82.__expand(0));
                                        }
                                        b80 = (@:privateAccess out82.b);
                                        pos113 = (@:privateAccess out82.pos);
                                        @:privateAccess out82.pos = pos113 + 1;
                                        b80[pos113] = 128;
                                        out83 = __ctx.out;
                                        pos114 = (@:privateAccess out83.pos);
                                        if ((@:privateAccess out83.size) < (@:privateAccess out83.pos) + 4) {
                                            (@:privateAccess out83.__expand(0));
                                        }
                                        b81 = (@:privateAccess out83.b);
                                        pos115 = (@:privateAccess out83.pos);
                                        b81.setI32((@:privateAccess out83.pos), var1014);
                                        pos116 = (@:privateAccess out83.pos);
                                        @:privateAccess out83.pos += 4;
                                    }
                                    if (var1009 & 1 != 0) {
                                        tag2 = var34.tag;
                                        if (tag2 == null) {
                                            out84 = __ctx.out;
                                            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                                (@:privateAccess out84.__expand(0));
                                            }
                                            b82 = (@:privateAccess out84.b);
                                            pos117 = (@:privateAccess out84.pos);
                                            @:privateAccess out84.pos = pos117 + 1;
                                            b82[pos117] = 0;
                                        } else {
                                            ofString6 = haxe.io.Bytes.ofString(tag2, null);
                                            length10 = ofString6.length;
                                            var1062 = ofString6.length + 1;
                                            if (var1062 >= 0 && var1062 < 128) {
                                                out85 = __ctx.out;
                                                if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                                                    (@:privateAccess out85.__expand(0));
                                                }
                                                b83 = (@:privateAccess out85.b);
                                                pos118 = (@:privateAccess out85.pos);
                                                @:privateAccess out85.pos = pos118 + 1;
                                                b83[pos118] = var1062;
                                            } else {
                                                out86 = __ctx.out;
                                                if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                                                    (@:privateAccess out86.__expand(0));
                                                }
                                                b84 = (@:privateAccess out86.b);
                                                pos119 = (@:privateAccess out86.pos);
                                                @:privateAccess out86.pos = pos119 + 1;
                                                b84[pos119] = 128;
                                                out87 = __ctx.out;
                                                pos120 = (@:privateAccess out87.pos);
                                                if ((@:privateAccess out87.size) < (@:privateAccess out87.pos) + 4) {
                                                    (@:privateAccess out87.__expand(0));
                                                }
                                                b85 = (@:privateAccess out87.b);
                                                pos121 = (@:privateAccess out87.pos);
                                                b85.setI32((@:privateAccess out87.pos), var1062);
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
                    group2 = var12.group;
                    if (group2 >= 0 && group2 < 128) {
                        out88 = __ctx.out;
                        if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                            (@:privateAccess out88.__expand(0));
                        }
                        b86 = (@:privateAccess out88.b);
                        pos123 = (@:privateAccess out88.pos);
                        @:privateAccess out88.pos = pos123 + 1;
                        b86[pos123] = group2;
                    } else {
                        out89 = __ctx.out;
                        if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                            (@:privateAccess out89.__expand(0));
                        }
                        b87 = (@:privateAccess out89.b);
                        pos124 = (@:privateAccess out89.pos);
                        @:privateAccess out89.pos = pos124 + 1;
                        b87[pos124] = 128;
                        out90 = __ctx.out;
                        pos125 = (@:privateAccess out90.pos);
                        if ((@:privateAccess out90.size) < (@:privateAccess out90.pos) + 4) {
                            (@:privateAccess out90.__expand(0));
                        }
                        b88 = (@:privateAccess out90.b);
                        pos126 = (@:privateAccess out90.pos);
                        b88.setI32((@:privateAccess out90.pos), group2);
                        pos127 = (@:privateAccess out90.pos);
                        @:privateAccess out90.pos += 4;
                    }
                    if (var86 & 128 != 0) {
                        icon2 = var12.icon;
                        if (icon2 == null) {
                            out91 = __ctx.out;
                            if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                                (@:privateAccess out91.__expand(0));
                            }
                            b89 = (@:privateAccess out91.b);
                            pos128 = (@:privateAccess out91.pos);
                            @:privateAccess out91.pos = pos128 + 1;
                            b89[pos128] = 0;
                        } else {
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
                            var1152 = var1141 + 1;
                            if (var1141 + 1 >= 0 && var1141 + 1 < 128) {
                                out92 = __ctx.out;
                                if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                                    (@:privateAccess out92.__expand(0));
                                }
                                b90 = (@:privateAccess out92.b);
                                pos129 = (@:privateAccess out92.pos);
                                @:privateAccess out92.pos = pos129 + 1;
                                b90[pos129] = var1152;
                            } else {
                                out93 = __ctx.out;
                                if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                                    (@:privateAccess out93.__expand(0));
                                }
                                b91 = (@:privateAccess out93.b);
                                pos130 = (@:privateAccess out93.pos);
                                @:privateAccess out93.pos = pos130 + 1;
                                b91[pos130] = 128;
                                out94 = __ctx.out;
                                pos131 = (@:privateAccess out94.pos);
                                if ((@:privateAccess out94.size) < (@:privateAccess out94.pos) + 4) {
                                    (@:privateAccess out94.__expand(0));
                                }
                                b92 = (@:privateAccess out94.b);
                                pos132 = (@:privateAccess out94.pos);
                                b92.setI32((@:privateAccess out94.pos), var1152);
                                pos133 = (@:privateAccess out94.pos);
                                @:privateAccess out94.pos += 4;
                            }
                            if (var1141 & 1 != 0) {
                                file2 = icon2.file;
                                if (file2 == null) {
                                    out95 = __ctx.out;
                                    if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                                        (@:privateAccess out95.__expand(0));
                                    }
                                    b93 = (@:privateAccess out95.b);
                                    pos134 = (@:privateAccess out95.pos);
                                    @:privateAccess out95.pos = pos134 + 1;
                                    b93[pos134] = 0;
                                } else {
                                    ofString7 = haxe.io.Bytes.ofString(file2, null);
                                    length11 = ofString7.length;
                                    var1200 = ofString7.length + 1;
                                    if (var1200 >= 0 && var1200 < 128) {
                                        out96 = __ctx.out;
                                        if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                            (@:privateAccess out96.__expand(0));
                                        }
                                        b94 = (@:privateAccess out96.b);
                                        pos135 = (@:privateAccess out96.pos);
                                        @:privateAccess out96.pos = pos135 + 1;
                                        b94[pos135] = var1200;
                                    } else {
                                        out97 = __ctx.out;
                                        if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                                            (@:privateAccess out97.__expand(0));
                                        }
                                        b95 = (@:privateAccess out97.b);
                                        pos136 = (@:privateAccess out97.pos);
                                        @:privateAccess out97.pos = pos136 + 1;
                                        b95[pos136] = 128;
                                        out98 = __ctx.out;
                                        pos137 = (@:privateAccess out98.pos);
                                        if ((@:privateAccess out98.size) < (@:privateAccess out98.pos) + 4) {
                                            (@:privateAccess out98.__expand(0));
                                        }
                                        b96 = (@:privateAccess out98.b);
                                        pos138 = (@:privateAccess out98.pos);
                                        b96.setI32((@:privateAccess out98.pos), var1200);
                                        pos139 = (@:privateAccess out98.pos);
                                        @:privateAccess out98.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                                }
                            }
                            if (var1141 & 2 != 0) {
                                if (icon2.height == null) {
                                    out99 = __ctx.out;
                                    if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                        (@:privateAccess out99.__expand(0));
                                    }
                                    b97 = (@:privateAccess out99.b);
                                    pos140 = (@:privateAccess out99.pos);
                                    @:privateAccess out99.pos = pos140 + 1;
                                    b97[pos140] = 0;
                                } else {
                                    out100 = __ctx.out;
                                    if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                                        (@:privateAccess out100.__expand(0));
                                    }
                                    b98 = (@:privateAccess out100.b);
                                    pos141 = (@:privateAccess out100.pos);
                                    @:privateAccess out100.pos = pos141 + 1;
                                    b98[pos141] = 1;
                                    height2 = icon2.height;
                                    height3 = cast(icon2.height, Int);
                                    if (height3 >= 0 && height3 < 128) {
                                        out101 = __ctx.out;
                                        if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                            (@:privateAccess out101.__expand(0));
                                        }
                                        b99 = (@:privateAccess out101.b);
                                        pos142 = (@:privateAccess out101.pos);
                                        @:privateAccess out101.pos = pos142 + 1;
                                        b99[pos142] = height3;
                                    } else {
                                        out102 = __ctx.out;
                                        if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                                            (@:privateAccess out102.__expand(0));
                                        }
                                        b100 = (@:privateAccess out102.b);
                                        pos143 = (@:privateAccess out102.pos);
                                        @:privateAccess out102.pos = pos143 + 1;
                                        b100[pos143] = 128;
                                        out103 = __ctx.out;
                                        pos144 = (@:privateAccess out103.pos);
                                        if ((@:privateAccess out103.size) < (@:privateAccess out103.pos) + 4) {
                                            (@:privateAccess out103.__expand(0));
                                        }
                                        b101 = (@:privateAccess out103.b);
                                        pos145 = (@:privateAccess out103.pos);
                                        b101.setI32((@:privateAccess out103.pos), height3);
                                        pos146 = (@:privateAccess out103.pos);
                                        @:privateAccess out103.pos += 4;
                                    }
                                }
                            }
                            size2 = icon2.size;
                            if (size2 >= 0 && size2 < 128) {
                                out104 = __ctx.out;
                                if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                                    (@:privateAccess out104.__expand(0));
                                }
                                b102 = (@:privateAccess out104.b);
                                pos147 = (@:privateAccess out104.pos);
                                @:privateAccess out104.pos = pos147 + 1;
                                b102[pos147] = size2;
                            } else {
                                out105 = __ctx.out;
                                if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                                    (@:privateAccess out105.__expand(0));
                                }
                                b103 = (@:privateAccess out105.b);
                                pos148 = (@:privateAccess out105.pos);
                                @:privateAccess out105.pos = pos148 + 1;
                                b103[pos148] = 128;
                                out106 = __ctx.out;
                                pos149 = (@:privateAccess out106.pos);
                                if ((@:privateAccess out106.size) < (@:privateAccess out106.pos) + 4) {
                                    (@:privateAccess out106.__expand(0));
                                }
                                b104 = (@:privateAccess out106.b);
                                pos150 = (@:privateAccess out106.pos);
                                b104.setI32((@:privateAccess out106.pos), size2);
                                pos151 = (@:privateAccess out106.pos);
                                @:privateAccess out106.pos += 4;
                            }
                            if (var1141 & 4 != 0) {
                                if (icon2.width == null) {
                                    out107 = __ctx.out;
                                    if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                                        (@:privateAccess out107.__expand(0));
                                    }
                                    b105 = (@:privateAccess out107.b);
                                    pos152 = (@:privateAccess out107.pos);
                                    @:privateAccess out107.pos = pos152 + 1;
                                    b105[pos152] = 0;
                                } else {
                                    out108 = __ctx.out;
                                    if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                        (@:privateAccess out108.__expand(0));
                                    }
                                    b106 = (@:privateAccess out108.b);
                                    pos153 = (@:privateAccess out108.pos);
                                    @:privateAccess out108.pos = pos153 + 1;
                                    b106[pos153] = 1;
                                    width2 = icon2.width;
                                    width3 = cast(icon2.width, Int);
                                    if (width3 >= 0 && width3 < 128) {
                                        out109 = __ctx.out;
                                        if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                                            (@:privateAccess out109.__expand(0));
                                        }
                                        b107 = (@:privateAccess out109.b);
                                        pos154 = (@:privateAccess out109.pos);
                                        @:privateAccess out109.pos = pos154 + 1;
                                        b107[pos154] = width3;
                                    } else {
                                        out110 = __ctx.out;
                                        if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                                            (@:privateAccess out110.__expand(0));
                                        }
                                        b108 = (@:privateAccess out110.b);
                                        pos155 = (@:privateAccess out110.pos);
                                        @:privateAccess out110.pos = pos155 + 1;
                                        b108[pos155] = 128;
                                        out111 = __ctx.out;
                                        pos156 = (@:privateAccess out111.pos);
                                        if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                                            (@:privateAccess out111.__expand(0));
                                        }
                                        b109 = (@:privateAccess out111.b);
                                        pos157 = (@:privateAccess out111.pos);
                                        b109.setI32((@:privateAccess out111.pos), width3);
                                        pos158 = (@:privateAccess out111.pos);
                                        @:privateAccess out111.pos += 4;
                                    }
                                }
                            }
                            x2 = icon2.x;
                            if (x2 >= 0 && x2 < 128) {
                                out112 = __ctx.out;
                                if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                                    (@:privateAccess out112.__expand(0));
                                }
                                b110 = (@:privateAccess out112.b);
                                pos159 = (@:privateAccess out112.pos);
                                @:privateAccess out112.pos = pos159 + 1;
                                b110[pos159] = x2;
                            } else {
                                out113 = __ctx.out;
                                if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                    (@:privateAccess out113.__expand(0));
                                }
                                b111 = (@:privateAccess out113.b);
                                pos160 = (@:privateAccess out113.pos);
                                @:privateAccess out113.pos = pos160 + 1;
                                b111[pos160] = 128;
                                out114 = __ctx.out;
                                pos161 = (@:privateAccess out114.pos);
                                if ((@:privateAccess out114.size) < (@:privateAccess out114.pos) + 4) {
                                    (@:privateAccess out114.__expand(0));
                                }
                                b112 = (@:privateAccess out114.b);
                                pos162 = (@:privateAccess out114.pos);
                                b112.setI32((@:privateAccess out114.pos), x2);
                                pos163 = (@:privateAccess out114.pos);
                                @:privateAccess out114.pos += 4;
                            }
                            y2 = icon2.y;
                            if (y2 >= 0 && y2 < 128) {
                                out115 = __ctx.out;
                                if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                                    (@:privateAccess out115.__expand(0));
                                }
                                b113 = (@:privateAccess out115.b);
                                pos164 = (@:privateAccess out115.pos);
                                @:privateAccess out115.pos = pos164 + 1;
                                b113[pos164] = y2;
                            } else {
                                out116 = __ctx.out;
                                if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                                    (@:privateAccess out116.__expand(0));
                                }
                                b114 = (@:privateAccess out116.b);
                                pos165 = (@:privateAccess out116.pos);
                                @:privateAccess out116.pos = pos165 + 1;
                                b114[pos165] = 128;
                                out117 = __ctx.out;
                                pos166 = (@:privateAccess out117.pos);
                                if ((@:privateAccess out117.size) < (@:privateAccess out117.pos) + 4) {
                                    (@:privateAccess out117.__expand(0));
                                }
                                b115 = (@:privateAccess out117.b);
                                pos167 = (@:privateAccess out117.pos);
                                b115.setI32((@:privateAccess out117.pos), y2);
                                pos168 = (@:privateAccess out117.pos);
                                @:privateAccess out117.pos += 4;
                            }
                        }
                    }
                    if (var86 & 256 != 0) {
                        id2 = var12.id;
                        if (id2 == null) {
                            out118 = __ctx.out;
                            if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                                (@:privateAccess out118.__expand(0));
                            }
                            b116 = (@:privateAccess out118.b);
                            pos169 = (@:privateAccess out118.pos);
                            @:privateAccess out118.pos = pos169 + 1;
                            b116[pos169] = 0;
                        } else {
                            ofString8 = haxe.io.Bytes.ofString(id2, null);
                            length12 = ofString8.length;
                            var1453 = ofString8.length + 1;
                            if (var1453 >= 0 && var1453 < 128) {
                                out119 = __ctx.out;
                                if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                    (@:privateAccess out119.__expand(0));
                                }
                                b117 = (@:privateAccess out119.b);
                                pos170 = (@:privateAccess out119.pos);
                                @:privateAccess out119.pos = pos170 + 1;
                                b117[pos170] = var1453;
                            } else {
                                out120 = __ctx.out;
                                if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                                    (@:privateAccess out120.__expand(0));
                                }
                                b118 = (@:privateAccess out120.b);
                                pos171 = (@:privateAccess out120.pos);
                                @:privateAccess out120.pos = pos171 + 1;
                                b118[pos171] = 128;
                                out121 = __ctx.out;
                                pos172 = (@:privateAccess out121.pos);
                                if ((@:privateAccess out121.size) < (@:privateAccess out121.pos) + 4) {
                                    (@:privateAccess out121.__expand(0));
                                }
                                b119 = (@:privateAccess out121.b);
                                pos173 = (@:privateAccess out121.pos);
                                b119.setI32((@:privateAccess out121.pos), var1453);
                                pos174 = (@:privateAccess out121.pos);
                                @:privateAccess out121.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                        }
                    }
                    index2 = var12.index;
                    if (index2 >= 0 && index2 < 128) {
                        out122 = __ctx.out;
                        if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                            (@:privateAccess out122.__expand(0));
                        }
                        b120 = (@:privateAccess out122.b);
                        pos175 = (@:privateAccess out122.pos);
                        @:privateAccess out122.pos = pos175 + 1;
                        b120[pos175] = index2;
                    } else {
                        out123 = __ctx.out;
                        if ((@:privateAccess out123.pos) == (@:privateAccess out123.size)) {
                            (@:privateAccess out123.__expand(0));
                        }
                        b121 = (@:privateAccess out123.b);
                        pos176 = (@:privateAccess out123.pos);
                        @:privateAccess out123.pos = pos176 + 1;
                        b121[pos176] = 128;
                        out124 = __ctx.out;
                        pos177 = (@:privateAccess out124.pos);
                        if ((@:privateAccess out124.size) < (@:privateAccess out124.pos) + 4) {
                            (@:privateAccess out124.__expand(0));
                        }
                        b122 = (@:privateAccess out124.b);
                        pos178 = (@:privateAccess out124.pos);
                        b122.setI32((@:privateAccess out124.pos), index2);
                        pos179 = (@:privateAccess out124.pos);
                        @:privateAccess out124.pos += 4;
                    }
                    if (var86 & 512 != 0) {
                        if (var12.itemRestriction == null) {
                            out125 = __ctx.out;
                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                (@:privateAccess out125.__expand(0));
                            }
                            b123 = (@:privateAccess out125.b);
                            pos180 = (@:privateAccess out125.pos);
                            @:privateAccess out125.pos = pos180 + 1;
                            b123[pos180] = 0;
                        } else {
                            out126 = __ctx.out;
                            if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                                (@:privateAccess out126.__expand(0));
                            }
                            b124 = (@:privateAccess out126.b);
                            pos181 = (@:privateAccess out126.pos);
                            @:privateAccess out126.pos = pos181 + 1;
                            b124[pos181] = 1;
                            itemRestriction2 = var12.itemRestriction;
                            itemRestriction3 = cast(var12.itemRestriction, Int);
                            if (itemRestriction3 >= 0 && itemRestriction3 < 128) {
                                out127 = __ctx.out;
                                if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                                    (@:privateAccess out127.__expand(0));
                                }
                                b125 = (@:privateAccess out127.b);
                                pos182 = (@:privateAccess out127.pos);
                                @:privateAccess out127.pos = pos182 + 1;
                                b125[pos182] = itemRestriction3;
                            } else {
                                out128 = __ctx.out;
                                if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                    (@:privateAccess out128.__expand(0));
                                }
                                b126 = (@:privateAccess out128.b);
                                pos183 = (@:privateAccess out128.pos);
                                @:privateAccess out128.pos = pos183 + 1;
                                b126[pos183] = 128;
                                out129 = __ctx.out;
                                pos184 = (@:privateAccess out129.pos);
                                if ((@:privateAccess out129.size) < (@:privateAccess out129.pos) + 4) {
                                    (@:privateAccess out129.__expand(0));
                                }
                                b127 = (@:privateAccess out129.b);
                                pos185 = (@:privateAccess out129.pos);
                                b127.setI32((@:privateAccess out129.pos), itemRestriction3);
                                pos186 = (@:privateAccess out129.pos);
                                @:privateAccess out129.pos += 4;
                            }
                        }
                    }
                    var1574 = (var12.keepOnReroll ? 1 : 0);
                    out130 = __ctx.out;
                    if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                        (@:privateAccess out130.__expand(0));
                    }
                    b128 = (@:privateAccess out130.b);
                    pos187 = (@:privateAccess out130.pos);
                    @:privateAccess out130.pos = pos187 + 1;
                    b128[pos187] = var1574;
                    var1584 = (var12.pickForTwitch ? 1 : 0);
                    out131 = __ctx.out;
                    if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                        (@:privateAccess out131.__expand(0));
                    }
                    b129 = (@:privateAccess out131.b);
                    pos188 = (@:privateAccess out131.pos);
                    @:privateAccess out131.pos = pos188 + 1;
                    b129[pos188] = var1584;
                    if (var86 & 1024 != 0) {
                        props2 = var12.props;
                        if (props2 == null) {
                            out132 = __ctx.out;
                            if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                                (@:privateAccess out132.__expand(0));
                            }
                            b130 = (@:privateAccess out132.b);
                            pos189 = (@:privateAccess out132.pos);
                            @:privateAccess out132.pos = pos189 + 1;
                            b130[pos189] = 0;
                        } else {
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
                            var1646 = var1606 + 1;
                            if (var1606 + 1 >= 0 && var1606 + 1 < 128) {
                                out133 = __ctx.out;
                                if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                                    (@:privateAccess out133.__expand(0));
                                }
                                b131 = (@:privateAccess out133.b);
                                pos190 = (@:privateAccess out133.pos);
                                @:privateAccess out133.pos = pos190 + 1;
                                b131[pos190] = var1646;
                            } else {
                                out134 = __ctx.out;
                                if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                    (@:privateAccess out134.__expand(0));
                                }
                                b132 = (@:privateAccess out134.b);
                                pos191 = (@:privateAccess out134.pos);
                                @:privateAccess out134.pos = pos191 + 1;
                                b132[pos191] = 128;
                                out135 = __ctx.out;
                                pos192 = (@:privateAccess out135.pos);
                                if ((@:privateAccess out135.size) < (@:privateAccess out135.pos) + 4) {
                                    (@:privateAccess out135.__expand(0));
                                }
                                b133 = (@:privateAccess out135.b);
                                pos193 = (@:privateAccess out135.pos);
                                b133.setI32((@:privateAccess out135.pos), var1646);
                                pos194 = (@:privateAccess out135.pos);
                                @:privateAccess out135.pos += 4;
                            }
                            if (var1606 & 1 != 0) {
                                if (props2.aoeDuration == null) {
                                    out136 = __ctx.out;
                                    if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                                        (@:privateAccess out136.__expand(0));
                                    }
                                    b134 = (@:privateAccess out136.b);
                                    pos195 = (@:privateAccess out136.pos);
                                    @:privateAccess out136.pos = pos195 + 1;
                                    b134[pos195] = 0;
                                } else {
                                    out137 = __ctx.out;
                                    if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                                        (@:privateAccess out137.__expand(0));
                                    }
                                    b135 = (@:privateAccess out137.b);
                                    pos196 = (@:privateAccess out137.pos);
                                    @:privateAccess out137.pos = pos196 + 1;
                                    b135[pos196] = 1;
                                    aoeDuration2 = props2.aoeDuration;
                                    aoeDuration3 = cast(props2.aoeDuration, Float);
                                    out138 = __ctx.out;
                                    pos197 = (@:privateAccess out138.pos);
                                    if ((@:privateAccess out138.size) < (@:privateAccess out138.pos) + 4) {
                                        (@:privateAccess out138.__expand(0));
                                    }
                                    pos198 = (@:privateAccess out138.pos);
                                    if ((@:privateAccess out138.pos) & 3 == 0) {
                                        (@:privateAccess out138.b).setF32((@:privateAccess out138.pos), aoeDuration3);
                                    } else {
                                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var1717 = aoeDuration3;
                                        bytesAlignBuffer2.setF32(0, var1717);
                                        ((@:privateAccess out138.b)).blit((@:privateAccess out138.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos199 = (@:privateAccess out138.pos);
                                    @:privateAccess out138.pos += 4;
                                }
                            }
                            if (var1606 & 2 != 0) {
                                if (props2.coolDown == null) {
                                    out139 = __ctx.out;
                                    if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                                        (@:privateAccess out139.__expand(0));
                                    }
                                    b136 = (@:privateAccess out139.b);
                                    pos200 = (@:privateAccess out139.pos);
                                    @:privateAccess out139.pos = pos200 + 1;
                                    b136[pos200] = 0;
                                } else {
                                    out140 = __ctx.out;
                                    if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                                        (@:privateAccess out140.__expand(0));
                                    }
                                    b137 = (@:privateAccess out140.b);
                                    pos201 = (@:privateAccess out140.pos);
                                    @:privateAccess out140.pos = pos201 + 1;
                                    b137[pos201] = 1;
                                    coolDown2 = props2.coolDown;
                                    coolDown3 = cast(props2.coolDown, Float);
                                    out141 = __ctx.out;
                                    pos202 = (@:privateAccess out141.pos);
                                    if ((@:privateAccess out141.size) < (@:privateAccess out141.pos) + 4) {
                                        (@:privateAccess out141.__expand(0));
                                    }
                                    pos203 = (@:privateAccess out141.pos);
                                    if ((@:privateAccess out141.pos) & 3 == 0) {
                                        (@:privateAccess out141.b).setF32((@:privateAccess out141.pos), coolDown3);
                                    } else {
                                        bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var1767 = coolDown3;
                                        bytesAlignBuffer3.setF32(0, var1767);
                                        ((@:privateAccess out141.b)).blit((@:privateAccess out141.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos204 = (@:privateAccess out141.pos);
                                    @:privateAccess out141.pos += 4;
                                }
                            }
                            if (var1606 & 4 != 0) {
                                if (props2.count == null) {
                                    out142 = __ctx.out;
                                    if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                                        (@:privateAccess out142.__expand(0));
                                    }
                                    b138 = (@:privateAccess out142.b);
                                    pos205 = (@:privateAccess out142.pos);
                                    @:privateAccess out142.pos = pos205 + 1;
                                    b138[pos205] = 0;
                                } else {
                                    out143 = __ctx.out;
                                    if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                                        (@:privateAccess out143.__expand(0));
                                    }
                                    b139 = (@:privateAccess out143.b);
                                    pos206 = (@:privateAccess out143.pos);
                                    @:privateAccess out143.pos = pos206 + 1;
                                    b139[pos206] = 1;
                                    count2 = props2.count;
                                    count3 = cast(props2.count, Int);
                                    if (count3 >= 0 && count3 < 128) {
                                        out144 = __ctx.out;
                                        if ((@:privateAccess out144.pos) == (@:privateAccess out144.size)) {
                                            (@:privateAccess out144.__expand(0));
                                        }
                                        b140 = (@:privateAccess out144.b);
                                        pos207 = (@:privateAccess out144.pos);
                                        @:privateAccess out144.pos = pos207 + 1;
                                        b140[pos207] = count3;
                                    } else {
                                        out145 = __ctx.out;
                                        if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                                            (@:privateAccess out145.__expand(0));
                                        }
                                        b141 = (@:privateAccess out145.b);
                                        pos208 = (@:privateAccess out145.pos);
                                        @:privateAccess out145.pos = pos208 + 1;
                                        b141[pos208] = 128;
                                        out146 = __ctx.out;
                                        pos209 = (@:privateAccess out146.pos);
                                        if ((@:privateAccess out146.size) < (@:privateAccess out146.pos) + 4) {
                                            (@:privateAccess out146.__expand(0));
                                        }
                                        b142 = (@:privateAccess out146.b);
                                        pos210 = (@:privateAccess out146.pos);
                                        b142.setI32((@:privateAccess out146.pos), count3);
                                        pos211 = (@:privateAccess out146.pos);
                                        @:privateAccess out146.pos += 4;
                                    }
                                }
                            }
                            if (var1606 & 8 != 0) {
                                if (props2.dps == null) {
                                    out147 = __ctx.out;
                                    if ((@:privateAccess out147.pos) == (@:privateAccess out147.size)) {
                                        (@:privateAccess out147.__expand(0));
                                    }
                                    b143 = (@:privateAccess out147.b);
                                    pos212 = (@:privateAccess out147.pos);
                                    @:privateAccess out147.pos = pos212 + 1;
                                    b143[pos212] = 0;
                                } else {
                                    out148 = __ctx.out;
                                    if ((@:privateAccess out148.pos) == (@:privateAccess out148.size)) {
                                        (@:privateAccess out148.__expand(0));
                                    }
                                    b144 = (@:privateAccess out148.b);
                                    pos213 = (@:privateAccess out148.pos);
                                    @:privateAccess out148.pos = pos213 + 1;
                                    b144[pos213] = 1;
                                    dps2 = props2.dps;
                                    dps3 = cast(props2.dps, Int);
                                    if (dps3 >= 0 && dps3 < 128) {
                                        out149 = __ctx.out;
                                        if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                                            (@:privateAccess out149.__expand(0));
                                        }
                                        b145 = (@:privateAccess out149.b);
                                        pos214 = (@:privateAccess out149.pos);
                                        @:privateAccess out149.pos = pos214 + 1;
                                        b145[pos214] = dps3;
                                    } else {
                                        out150 = __ctx.out;
                                        if ((@:privateAccess out150.pos) == (@:privateAccess out150.size)) {
                                            (@:privateAccess out150.__expand(0));
                                        }
                                        b146 = (@:privateAccess out150.b);
                                        pos215 = (@:privateAccess out150.pos);
                                        @:privateAccess out150.pos = pos215 + 1;
                                        b146[pos215] = 128;
                                        out151 = __ctx.out;
                                        pos216 = (@:privateAccess out151.pos);
                                        if ((@:privateAccess out151.size) < (@:privateAccess out151.pos) + 4) {
                                            (@:privateAccess out151.__expand(0));
                                        }
                                        b147 = (@:privateAccess out151.b);
                                        pos217 = (@:privateAccess out151.pos);
                                        b147.setI32((@:privateAccess out151.pos), dps3);
                                        pos218 = (@:privateAccess out151.pos);
                                        @:privateAccess out151.pos += 4;
                                    }
                                }
                            }
                            if (var1606 & 16 != 0) {
                                if (props2.duration == null) {
                                    out152 = __ctx.out;
                                    if ((@:privateAccess out152.pos) == (@:privateAccess out152.size)) {
                                        (@:privateAccess out152.__expand(0));
                                    }
                                    b148 = (@:privateAccess out152.b);
                                    pos219 = (@:privateAccess out152.pos);
                                    @:privateAccess out152.pos = pos219 + 1;
                                    b148[pos219] = 0;
                                } else {
                                    out153 = __ctx.out;
                                    if ((@:privateAccess out153.pos) == (@:privateAccess out153.size)) {
                                        (@:privateAccess out153.__expand(0));
                                    }
                                    b149 = (@:privateAccess out153.b);
                                    pos220 = (@:privateAccess out153.pos);
                                    @:privateAccess out153.pos = pos220 + 1;
                                    b149[pos220] = 1;
                                    duration3 = props2.duration;
                                    duration4 = cast(props2.duration, Float);
                                    out154 = __ctx.out;
                                    pos221 = (@:privateAccess out154.pos);
                                    if ((@:privateAccess out154.size) < (@:privateAccess out154.pos) + 4) {
                                        (@:privateAccess out154.__expand(0));
                                    }
                                    pos222 = (@:privateAccess out154.pos);
                                    if ((@:privateAccess out154.pos) & 3 == 0) {
                                        (@:privateAccess out154.b).setF32((@:privateAccess out154.pos), duration4);
                                    } else {
                                        bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var1925 = duration4;
                                        bytesAlignBuffer4.setF32(0, var1925);
                                        ((@:privateAccess out154.b)).blit((@:privateAccess out154.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos223 = (@:privateAccess out154.pos);
                                    @:privateAccess out154.pos += 4;
                                }
                            }
                            if (var1606 & 32 != 0) {
                                if (props2.duration2 == null) {
                                    out155 = __ctx.out;
                                    if ((@:privateAccess out155.pos) == (@:privateAccess out155.size)) {
                                        (@:privateAccess out155.__expand(0));
                                    }
                                    b150 = (@:privateAccess out155.b);
                                    pos224 = (@:privateAccess out155.pos);
                                    @:privateAccess out155.pos = pos224 + 1;
                                    b150[pos224] = 0;
                                } else {
                                    out156 = __ctx.out;
                                    if ((@:privateAccess out156.pos) == (@:privateAccess out156.size)) {
                                        (@:privateAccess out156.__expand(0));
                                    }
                                    b151 = (@:privateAccess out156.b);
                                    pos225 = (@:privateAccess out156.pos);
                                    @:privateAccess out156.pos = pos225 + 1;
                                    b151[pos225] = 1;
                                    duration22 = props2.duration2;
                                    duration23 = cast(props2.duration2, Float);
                                    out157 = __ctx.out;
                                    pos226 = (@:privateAccess out157.pos);
                                    if ((@:privateAccess out157.size) < (@:privateAccess out157.pos) + 4) {
                                        (@:privateAccess out157.__expand(0));
                                    }
                                    pos227 = (@:privateAccess out157.pos);
                                    if ((@:privateAccess out157.pos) & 3 == 0) {
                                        (@:privateAccess out157.b).setF32((@:privateAccess out157.pos), duration23);
                                    } else {
                                        bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var1975 = duration23;
                                        bytesAlignBuffer5.setF32(0, var1975);
                                        ((@:privateAccess out157.b)).blit((@:privateAccess out157.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos228 = (@:privateAccess out157.pos);
                                    @:privateAccess out157.pos += 4;
                                }
                            }
                            if (var1606 & 64 != 0) {
                                item4 = props2.item;
                                if (item4 == null) {
                                    out158 = __ctx.out;
                                    if ((@:privateAccess out158.pos) == (@:privateAccess out158.size)) {
                                        (@:privateAccess out158.__expand(0));
                                    }
                                    b152 = (@:privateAccess out158.b);
                                    pos229 = (@:privateAccess out158.pos);
                                    @:privateAccess out158.pos = pos229 + 1;
                                    b152[pos229] = 0;
                                } else {
                                    ofString9 = haxe.io.Bytes.ofString(item4, null);
                                    length13 = ofString9.length;
                                    var2002 = ofString9.length + 1;
                                    if (var2002 >= 0 && var2002 < 128) {
                                        out159 = __ctx.out;
                                        if ((@:privateAccess out159.pos) == (@:privateAccess out159.size)) {
                                            (@:privateAccess out159.__expand(0));
                                        }
                                        b153 = (@:privateAccess out159.b);
                                        pos230 = (@:privateAccess out159.pos);
                                        @:privateAccess out159.pos = pos230 + 1;
                                        b153[pos230] = var2002;
                                    } else {
                                        out160 = __ctx.out;
                                        if ((@:privateAccess out160.pos) == (@:privateAccess out160.size)) {
                                            (@:privateAccess out160.__expand(0));
                                        }
                                        b154 = (@:privateAccess out160.b);
                                        pos231 = (@:privateAccess out160.pos);
                                        @:privateAccess out160.pos = pos231 + 1;
                                        b154[pos231] = 128;
                                        out161 = __ctx.out;
                                        pos232 = (@:privateAccess out161.pos);
                                        if ((@:privateAccess out161.size) < (@:privateAccess out161.pos) + 4) {
                                            (@:privateAccess out161.__expand(0));
                                        }
                                        b155 = (@:privateAccess out161.b);
                                        pos233 = (@:privateAccess out161.pos);
                                        b155.setI32((@:privateAccess out161.pos), var2002);
                                        pos234 = (@:privateAccess out161.pos);
                                        @:privateAccess out161.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                                }
                            }
                            if (var1606 & 128 != 0) {
                                if (props2.multiplier == null) {
                                    out162 = __ctx.out;
                                    if ((@:privateAccess out162.pos) == (@:privateAccess out162.size)) {
                                        (@:privateAccess out162.__expand(0));
                                    }
                                    b156 = (@:privateAccess out162.b);
                                    pos235 = (@:privateAccess out162.pos);
                                    @:privateAccess out162.pos = pos235 + 1;
                                    b156[pos235] = 0;
                                } else {
                                    out163 = __ctx.out;
                                    if ((@:privateAccess out163.pos) == (@:privateAccess out163.size)) {
                                        (@:privateAccess out163.__expand(0));
                                    }
                                    b157 = (@:privateAccess out163.b);
                                    pos236 = (@:privateAccess out163.pos);
                                    @:privateAccess out163.pos = pos236 + 1;
                                    b157[pos236] = 1;
                                    multiplier2 = props2.multiplier;
                                    multiplier3 = cast(props2.multiplier, Float);
                                    out164 = __ctx.out;
                                    pos237 = (@:privateAccess out164.pos);
                                    if ((@:privateAccess out164.size) < (@:privateAccess out164.pos) + 4) {
                                        (@:privateAccess out164.__expand(0));
                                    }
                                    pos238 = (@:privateAccess out164.pos);
                                    if ((@:privateAccess out164.pos) & 3 == 0) {
                                        (@:privateAccess out164.b).setF32((@:privateAccess out164.pos), multiplier3);
                                    } else {
                                        bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var2077 = multiplier3;
                                        bytesAlignBuffer6.setF32(0, var2077);
                                        ((@:privateAccess out164.b)).blit((@:privateAccess out164.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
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
                                    out165 = __ctx.out;
                                    if ((@:privateAccess out165.pos) == (@:privateAccess out165.size)) {
                                        (@:privateAccess out165.__expand(0));
                                    }
                                    b158 = (@:privateAccess out165.b);
                                    pos240 = (@:privateAccess out165.pos);
                                    @:privateAccess out165.pos = pos240 + 1;
                                    b158[pos240] = 0;
                                } else {
                                    out166 = __ctx.out;
                                    if ((@:privateAccess out166.pos) == (@:privateAccess out166.size)) {
                                        (@:privateAccess out166.__expand(0));
                                    }
                                    b159 = (@:privateAccess out166.b);
                                    pos241 = (@:privateAccess out166.pos);
                                    @:privateAccess out166.pos = pos241 + 1;
                                    b159[pos241] = 1;
                                    prct3 = props2.prct;
                                    prct4 = cast(props2.prct, Float);
                                    out167 = __ctx.out;
                                    pos242 = (@:privateAccess out167.pos);
                                    if ((@:privateAccess out167.size) < (@:privateAccess out167.pos) + 4) {
                                        (@:privateAccess out167.__expand(0));
                                    }
                                    pos243 = (@:privateAccess out167.pos);
                                    if ((@:privateAccess out167.pos) & 3 == 0) {
                                        (@:privateAccess out167.b).setF32((@:privateAccess out167.pos), prct4);
                                    } else {
                                        bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var2135 = prct4;
                                        bytesAlignBuffer7.setF32(0, var2135);
                                        ((@:privateAccess out167.b)).blit((@:privateAccess out167.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos244 = (@:privateAccess out167.pos);
                                    @:privateAccess out167.pos += 4;
                                }
                            }
                            if (var1606 & 2048 != 0) {
                                if (props2.prct2 == null) {
                                    out168 = __ctx.out;
                                    if ((@:privateAccess out168.pos) == (@:privateAccess out168.size)) {
                                        (@:privateAccess out168.__expand(0));
                                    }
                                    b160 = (@:privateAccess out168.b);
                                    pos245 = (@:privateAccess out168.pos);
                                    @:privateAccess out168.pos = pos245 + 1;
                                    b160[pos245] = 0;
                                } else {
                                    out169 = __ctx.out;
                                    if ((@:privateAccess out169.pos) == (@:privateAccess out169.size)) {
                                        (@:privateAccess out169.__expand(0));
                                    }
                                    b161 = (@:privateAccess out169.b);
                                    pos246 = (@:privateAccess out169.pos);
                                    @:privateAccess out169.pos = pos246 + 1;
                                    b161[pos246] = 1;
                                    prct22 = props2.prct2;
                                    prct23 = cast(props2.prct2, Float);
                                    out170 = __ctx.out;
                                    pos247 = (@:privateAccess out170.pos);
                                    if ((@:privateAccess out170.size) < (@:privateAccess out170.pos) + 4) {
                                        (@:privateAccess out170.__expand(0));
                                    }
                                    pos248 = (@:privateAccess out170.pos);
                                    if ((@:privateAccess out170.pos) & 3 == 0) {
                                        (@:privateAccess out170.b).setF32((@:privateAccess out170.pos), prct23);
                                    } else {
                                        bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var2185 = prct23;
                                        bytesAlignBuffer8.setF32(0, var2185);
                                        ((@:privateAccess out170.b)).blit((@:privateAccess out170.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos249 = (@:privateAccess out170.pos);
                                    @:privateAccess out170.pos += 4;
                                }
                            }
                            if (var1606 & 4096 != 0) {
                                if (props2.radius == null) {
                                    out171 = __ctx.out;
                                    if ((@:privateAccess out171.pos) == (@:privateAccess out171.size)) {
                                        (@:privateAccess out171.__expand(0));
                                    }
                                    b162 = (@:privateAccess out171.b);
                                    pos250 = (@:privateAccess out171.pos);
                                    @:privateAccess out171.pos = pos250 + 1;
                                    b162[pos250] = 0;
                                } else {
                                    out172 = __ctx.out;
                                    if ((@:privateAccess out172.pos) == (@:privateAccess out172.size)) {
                                        (@:privateAccess out172.__expand(0));
                                    }
                                    b163 = (@:privateAccess out172.b);
                                    pos251 = (@:privateAccess out172.pos);
                                    @:privateAccess out172.pos = pos251 + 1;
                                    b163[pos251] = 1;
                                    radius2 = props2.radius;
                                    radius3 = cast(props2.radius, Float);
                                    out173 = __ctx.out;
                                    pos252 = (@:privateAccess out173.pos);
                                    if ((@:privateAccess out173.size) < (@:privateAccess out173.pos) + 4) {
                                        (@:privateAccess out173.__expand(0));
                                    }
                                    pos253 = (@:privateAccess out173.pos);
                                    if ((@:privateAccess out173.pos) & 3 == 0) {
                                        (@:privateAccess out173.b).setF32((@:privateAccess out173.pos), radius3);
                                    } else {
                                        bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var2235 = radius3;
                                        bytesAlignBuffer9.setF32(0, var2235);
                                        ((@:privateAccess out173.b)).blit((@:privateAccess out173.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos254 = (@:privateAccess out173.pos);
                                    @:privateAccess out173.pos += 4;
                                }
                            }
                        }
                    }
                    if (var86 & 2048 != 0) {
                        requiredTags2 = cast var12.requiredTags;
                        if (requiredTags2 == null) {
                            out174 = __ctx.out;
                            if ((@:privateAccess out174.pos) == (@:privateAccess out174.size)) {
                                (@:privateAccess out174.__expand(0));
                            }
                            b164 = (@:privateAccess out174.b);
                            pos255 = (@:privateAccess out174.pos);
                            @:privateAccess out174.pos = pos255 + 1;
                            b164[pos255] = 0;
                        } else {
                            length14 = requiredTags2.length;
                            var2260 = requiredTags2.length + 1;
                            if (var2260 >= 0 && var2260 < 128) {
                                out175 = __ctx.out;
                                if ((@:privateAccess out175.pos) == (@:privateAccess out175.size)) {
                                    (@:privateAccess out175.__expand(0));
                                }
                                b165 = (@:privateAccess out175.b);
                                pos256 = (@:privateAccess out175.pos);
                                @:privateAccess out175.pos = pos256 + 1;
                                b165[pos256] = var2260;
                            } else {
                                out176 = __ctx.out;
                                if ((@:privateAccess out176.pos) == (@:privateAccess out176.size)) {
                                    (@:privateAccess out176.__expand(0));
                                }
                                b166 = (@:privateAccess out176.b);
                                pos257 = (@:privateAccess out176.pos);
                                @:privateAccess out176.pos = pos257 + 1;
                                b166[pos257] = 128;
                                out177 = __ctx.out;
                                pos258 = (@:privateAccess out177.pos);
                                if ((@:privateAccess out177.size) < (@:privateAccess out177.pos) + 4) {
                                    (@:privateAccess out177.__expand(0));
                                }
                                b167 = (@:privateAccess out177.b);
                                pos259 = (@:privateAccess out177.pos);
                                b167.setI32((@:privateAccess out177.pos), var2260);
                                pos260 = (@:privateAccess out177.pos);
                                @:privateAccess out177.pos += 4;
                            }
                            for (var2294 in requiredTags2) {
                                if (var2294 == null) {
                                    out178 = __ctx.out;
                                    if ((@:privateAccess out178.pos) == (@:privateAccess out178.size)) {
                                        (@:privateAccess out178.__expand(0));
                                    }
                                    b168 = (@:privateAccess out178.b);
                                    pos261 = (@:privateAccess out178.pos);
                                    @:privateAccess out178.pos = pos261 + 1;
                                    b168[pos261] = 0;
                                } else {
                                    var2306 = 0;
                                    if (var2294.tag != null) {
                                        var2306 = var2306 | 1;
                                    }
                                    var2311 = var2306 + 1;
                                    if (var2306 + 1 >= 0 && var2306 + 1 < 128) {
                                        out179 = __ctx.out;
                                        if ((@:privateAccess out179.pos) == (@:privateAccess out179.size)) {
                                            (@:privateAccess out179.__expand(0));
                                        }
                                        b169 = (@:privateAccess out179.b);
                                        pos262 = (@:privateAccess out179.pos);
                                        @:privateAccess out179.pos = pos262 + 1;
                                        b169[pos262] = var2311;
                                    } else {
                                        out180 = __ctx.out;
                                        if ((@:privateAccess out180.pos) == (@:privateAccess out180.size)) {
                                            (@:privateAccess out180.__expand(0));
                                        }
                                        b170 = (@:privateAccess out180.b);
                                        pos263 = (@:privateAccess out180.pos);
                                        @:privateAccess out180.pos = pos263 + 1;
                                        b170[pos263] = 128;
                                        out181 = __ctx.out;
                                        pos264 = (@:privateAccess out181.pos);
                                        if ((@:privateAccess out181.size) < (@:privateAccess out181.pos) + 4) {
                                            (@:privateAccess out181.__expand(0));
                                        }
                                        b171 = (@:privateAccess out181.b);
                                        pos265 = (@:privateAccess out181.pos);
                                        b171.setI32((@:privateAccess out181.pos), var2311);
                                        pos266 = (@:privateAccess out181.pos);
                                        @:privateAccess out181.pos += 4;
                                    }
                                    if (var2306 & 1 != 0) {
                                        tag3 = var2294.tag;
                                        if (tag3 == null) {
                                            out182 = __ctx.out;
                                            if ((@:privateAccess out182.pos) == (@:privateAccess out182.size)) {
                                                (@:privateAccess out182.__expand(0));
                                            }
                                            b172 = (@:privateAccess out182.b);
                                            pos267 = (@:privateAccess out182.pos);
                                            @:privateAccess out182.pos = pos267 + 1;
                                            b172[pos267] = 0;
                                        } else {
                                            ofString10 = haxe.io.Bytes.ofString(tag3, null);
                                            length15 = ofString10.length;
                                            var2359 = ofString10.length + 1;
                                            if (var2359 >= 0 && var2359 < 128) {
                                                out183 = __ctx.out;
                                                if ((@:privateAccess out183.pos) == (@:privateAccess out183.size)) {
                                                    (@:privateAccess out183.__expand(0));
                                                }
                                                b173 = (@:privateAccess out183.b);
                                                pos268 = (@:privateAccess out183.pos);
                                                @:privateAccess out183.pos = pos268 + 1;
                                                b173[pos268] = var2359;
                                            } else {
                                                out184 = __ctx.out;
                                                if ((@:privateAccess out184.pos) == (@:privateAccess out184.size)) {
                                                    (@:privateAccess out184.__expand(0));
                                                }
                                                b174 = (@:privateAccess out184.b);
                                                pos269 = (@:privateAccess out184.pos);
                                                @:privateAccess out184.pos = pos269 + 1;
                                                b174[pos269] = 128;
                                                out185 = __ctx.out;
                                                pos270 = (@:privateAccess out185.pos);
                                                if ((@:privateAccess out185.size) < (@:privateAccess out185.pos) + 4) {
                                                    (@:privateAccess out185.__expand(0));
                                                }
                                                b175 = (@:privateAccess out185.b);
                                                pos271 = (@:privateAccess out185.pos);
                                                b175.setI32((@:privateAccess out185.pos), var2359);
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
                    sortPriority2 = var12.sortPriority;
                    if (sortPriority2 >= 0 && sortPriority2 < 128) {
                        out186 = __ctx.out;
                        if ((@:privateAccess out186.pos) == (@:privateAccess out186.size)) {
                            (@:privateAccess out186.__expand(0));
                        }
                        b176 = (@:privateAccess out186.b);
                        pos273 = (@:privateAccess out186.pos);
                        @:privateAccess out186.pos = pos273 + 1;
                        b176[pos273] = sortPriority2;
                    } else {
                        out187 = __ctx.out;
                        if ((@:privateAccess out187.pos) == (@:privateAccess out187.size)) {
                            (@:privateAccess out187.__expand(0));
                        }
                        b177 = (@:privateAccess out187.b);
                        pos274 = (@:privateAccess out187.pos);
                        @:privateAccess out187.pos = pos274 + 1;
                        b177[pos274] = 128;
                        out188 = __ctx.out;
                        pos275 = (@:privateAccess out188.pos);
                        if ((@:privateAccess out188.size) < (@:privateAccess out188.pos) + 4) {
                            (@:privateAccess out188.__expand(0));
                        }
                        b178 = (@:privateAccess out188.b);
                        pos276 = (@:privateAccess out188.pos);
                        b178.setI32((@:privateAccess out188.pos), sortPriority2);
                        pos277 = (@:privateAccess out188.pos);
                        @:privateAccess out188.pos += 4;
                    }
                    if (var86 & 4096 != 0) {
                        synergy2 = cast var12.synergy;
                        if (synergy2 == null) {
                            out189 = __ctx.out;
                            if ((@:privateAccess out189.pos) == (@:privateAccess out189.size)) {
                                (@:privateAccess out189.__expand(0));
                            }
                            b179 = (@:privateAccess out189.b);
                            pos278 = (@:privateAccess out189.pos);
                            @:privateAccess out189.pos = pos278 + 1;
                            b179[pos278] = 0;
                        } else {
                            length16 = synergy2.length;
                            var2440 = synergy2.length + 1;
                            if (var2440 >= 0 && var2440 < 128) {
                                out190 = __ctx.out;
                                if ((@:privateAccess out190.pos) == (@:privateAccess out190.size)) {
                                    (@:privateAccess out190.__expand(0));
                                }
                                b180 = (@:privateAccess out190.b);
                                pos279 = (@:privateAccess out190.pos);
                                @:privateAccess out190.pos = pos279 + 1;
                                b180[pos279] = var2440;
                            } else {
                                out191 = __ctx.out;
                                if ((@:privateAccess out191.pos) == (@:privateAccess out191.size)) {
                                    (@:privateAccess out191.__expand(0));
                                }
                                b181 = (@:privateAccess out191.b);
                                pos280 = (@:privateAccess out191.pos);
                                @:privateAccess out191.pos = pos280 + 1;
                                b181[pos280] = 128;
                                out192 = __ctx.out;
                                pos281 = (@:privateAccess out192.pos);
                                if ((@:privateAccess out192.size) < (@:privateAccess out192.pos) + 4) {
                                    (@:privateAccess out192.__expand(0));
                                }
                                b182 = (@:privateAccess out192.b);
                                pos282 = (@:privateAccess out192.pos);
                                b182.setI32((@:privateAccess out192.pos), var2440);
                                pos283 = (@:privateAccess out192.pos);
                                @:privateAccess out192.pos += 4;
                            }
                            for (var36 in synergy2) {
                                if (var36 == null) {
                                    out193 = __ctx.out;
                                    if ((@:privateAccess out193.pos) == (@:privateAccess out193.size)) {
                                        (@:privateAccess out193.__expand(0));
                                    }
                                    b183 = (@:privateAccess out193.b);
                                    pos284 = (@:privateAccess out193.pos);
                                    @:privateAccess out193.pos = pos284 + 1;
                                    b183[pos284] = 0;
                                } else {
                                    var2485 = 0;
                                    if (var36.tag != null) {
                                        var2485 = var2485 | 1;
                                    }
                                    var2490 = var2485 + 1;
                                    if (var2485 + 1 >= 0 && var2485 + 1 < 128) {
                                        out194 = __ctx.out;
                                        if ((@:privateAccess out194.pos) == (@:privateAccess out194.size)) {
                                            (@:privateAccess out194.__expand(0));
                                        }
                                        b184 = (@:privateAccess out194.b);
                                        pos285 = (@:privateAccess out194.pos);
                                        @:privateAccess out194.pos = pos285 + 1;
                                        b184[pos285] = var2490;
                                    } else {
                                        out195 = __ctx.out;
                                        if ((@:privateAccess out195.pos) == (@:privateAccess out195.size)) {
                                            (@:privateAccess out195.__expand(0));
                                        }
                                        b185 = (@:privateAccess out195.b);
                                        pos286 = (@:privateAccess out195.pos);
                                        @:privateAccess out195.pos = pos286 + 1;
                                        b185[pos286] = 128;
                                        out196 = __ctx.out;
                                        pos287 = (@:privateAccess out196.pos);
                                        if ((@:privateAccess out196.size) < (@:privateAccess out196.pos) + 4) {
                                            (@:privateAccess out196.__expand(0));
                                        }
                                        b186 = (@:privateAccess out196.b);
                                        pos288 = (@:privateAccess out196.pos);
                                        b186.setI32((@:privateAccess out196.pos), var2490);
                                        pos289 = (@:privateAccess out196.pos);
                                        @:privateAccess out196.pos += 4;
                                    }
                                    if (var2485 & 1 != 0) {
                                        tag4 = var36.tag;
                                        if (tag4 == null) {
                                            out197 = __ctx.out;
                                            if ((@:privateAccess out197.pos) == (@:privateAccess out197.size)) {
                                                (@:privateAccess out197.__expand(0));
                                            }
                                            b187 = (@:privateAccess out197.b);
                                            pos290 = (@:privateAccess out197.pos);
                                            @:privateAccess out197.pos = pos290 + 1;
                                            b187[pos290] = 0;
                                        } else {
                                            ofString11 = haxe.io.Bytes.ofString(tag4, null);
                                            length17 = ofString11.length;
                                            var2538 = ofString11.length + 1;
                                            if (var2538 >= 0 && var2538 < 128) {
                                                out198 = __ctx.out;
                                                if ((@:privateAccess out198.pos) == (@:privateAccess out198.size)) {
                                                    (@:privateAccess out198.__expand(0));
                                                }
                                                b188 = (@:privateAccess out198.b);
                                                pos291 = (@:privateAccess out198.pos);
                                                @:privateAccess out198.pos = pos291 + 1;
                                                b188[pos291] = var2538;
                                            } else {
                                                out199 = __ctx.out;
                                                if ((@:privateAccess out199.pos) == (@:privateAccess out199.size)) {
                                                    (@:privateAccess out199.__expand(0));
                                                }
                                                b189 = (@:privateAccess out199.b);
                                                pos292 = (@:privateAccess out199.pos);
                                                @:privateAccess out199.pos = pos292 + 1;
                                                b189[pos292] = 128;
                                                out200 = __ctx.out;
                                                pos293 = (@:privateAccess out200.pos);
                                                if ((@:privateAccess out200.size) < (@:privateAccess out200.pos) + 4) {
                                                    (@:privateAccess out200.__expand(0));
                                                }
                                                b190 = (@:privateAccess out200.b);
                                                pos294 = (@:privateAccess out200.pos);
                                                b190.setI32((@:privateAccess out200.pos), var2538);
                                                pos295 = (@:privateAccess out200.pos);
                                                @:privateAccess out200.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString11.b), 0, ofString11.length));
                                        }
                                    }
                                    var2574 = (var36.trigger ? 1 : 0);
                                    out201 = __ctx.out;
                                    if ((@:privateAccess out201.pos) == (@:privateAccess out201.size)) {
                                        (@:privateAccess out201.__expand(0));
                                    }
                                    b191 = (@:privateAccess out201.b);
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
        var var8: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var13: Int;
        var var102: Int;
        var inPos5: Int;
        var int32: Int;
        var inPos6: Int;
        var e0: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var var110: Int;
        var var17: Array<{ var tag: String; var trigger: Bool; }>;
        var var18: Array<{ var tag: String; }>;
        var var19: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var20: Null<Int>;
        var var21: String;
        var var22: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; };
        var var23: Array<{ var tag: String; }>;
        var var24: Array<{ var item: String; }>;
        var var25: Array<{ var affix: String; }>;
        var var26: String;
        var var27: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; };
        var var28: Null<Int>;
        var var29: Array<{ var item: String; }>;
        var input4: haxe.io.Bytes;
        var inPos7: Int;
        var var113: Int;
        var get2: Int;
        var var30: Bool;
        var input5: haxe.io.Bytes;
        var inPos8: Int;
        var var122: Int;
        var var124: Int;
        var inPos9: Int;
        var int322: Int;
        var inPos10: Int;
        var var33: Array<{ var item: String; }>;
        var var132: Int;
        var input6: haxe.io.Bytes;
        var inPos4: Int;
        var var36: Int;
        var var140: Int;
        var inPos11: Int;
        var int323: Int;
        var inPos12: Int;
        var var39: { var item: String; };
        var var40: String;
        var input7: haxe.io.Bytes;
        var inPos13: Int;
        var var154: Int;
        var var156: Int;
        var inPos14: Int;
        var int324: Int;
        var inPos15: Int;
        var var44: String;
        var var164: Int;
        var inPos16: Int;
        var input8: haxe.io.Bytes;
        var inPos17: Int;
        var var173: Int;
        var var175: Int;
        var inPos18: Int;
        var int325: Int;
        var inPos19: Int;
        var input9: haxe.io.Bytes;
        var inPos20: Int;
        var var189: Int;
        var get3: Int;
        var input10: haxe.io.Bytes;
        var inPos21: Int;
        var var195: Int;
        var var197: Int;
        var inPos22: Int;
        var int326: Int;
        var inPos23: Int;
        var input11: haxe.io.Bytes;
        var inPos24: Int;
        var var211: Int;
        var var213: Int;
        var inPos25: Int;
        var int327: Int;
        var inPos26: Int;
        var var223: Int;
        var var48: Null<Bool>;
        var var49: Null<Bool>;
        var var50: Null<Bool>;
        var var51: Null<Bool>;
        var input12: haxe.io.Bytes;
        var inPos27: Int;
        var var229: Int;
        var get4: Int;
        var input13: haxe.io.Bytes;
        var inPos28: Int;
        var input14: haxe.io.Bytes;
        var inPos29: Int;
        var var245: Int;
        var get5: Int;
        var input15: haxe.io.Bytes;
        var inPos30: Int;
        var input16: haxe.io.Bytes;
        var inPos31: Int;
        var var263: Int;
        var get6: Int;
        var input17: haxe.io.Bytes;
        var inPos32: Int;
        var input18: haxe.io.Bytes;
        var inPos33: Int;
        var var281: Int;
        var get7: Int;
        var input19: haxe.io.Bytes;
        var inPos34: Int;
        var inPos35: Int;
        var float: Float;
        var inPos36: Int;
        var var299: Int;
        var input20: haxe.io.Bytes;
        var inPos37: Int;
        var var305: Int;
        var var307: Int;
        var inPos38: Int;
        var int328: Int;
        var inPos39: Int;
        var var43: String;
        var var317: Int;
        var inPos40: Int;
        var input21: haxe.io.Bytes;
        var inPos41: Int;
        var var328: Int;
        var var330: Int;
        var inPos42: Int;
        var int329: Int;
        var inPos43: Int;
        var var340: Array<{ var affix: String; }>;
        var var341: Int;
        var input22: haxe.io.Bytes;
        var inPos44: Int;
        var var350: Int;
        var var352: Int;
        var inPos45: Int;
        var int3210: Int;
        var inPos46: Int;
        var var56: { var affix: String; };
        var var363: String;
        var input23: haxe.io.Bytes;
        var inPos47: Int;
        var var369: Int;
        var var371: Int;
        var inPos48: Int;
        var int3211: Int;
        var inPos49: Int;
        var var379: String;
        var var380: Int;
        var inPos50: Int;
        var input24: haxe.io.Bytes;
        var inPos51: Int;
        var var393: Int;
        var var395: Int;
        var inPos52: Int;
        var int3212: Int;
        var inPos53: Int;
        var var405: Array<{ var item: String; }>;
        var var406: Int;
        var input25: haxe.io.Bytes;
        var inPos54: Int;
        var var415: Int;
        var var417: Int;
        var inPos55: Int;
        var int3213: Int;
        var inPos56: Int;
        var var427: { var item: String; };
        var var429: String;
        var input26: haxe.io.Bytes;
        var inPos57: Int;
        var var435: Int;
        var var437: Int;
        var inPos58: Int;
        var int3214: Int;
        var inPos59: Int;
        var var447: String;
        var var448: Int;
        var inPos60: Int;
        var input27: haxe.io.Bytes;
        var inPos61: Int;
        var var461: Int;
        var var463: Int;
        var inPos62: Int;
        var int3215: Int;
        var inPos63: Int;
        var var473: Array<{ var tag: String; }>;
        var var474: Int;
        var input28: haxe.io.Bytes;
        var inPos64: Int;
        var var483: Int;
        var var485: Int;
        var inPos65: Int;
        var int3216: Int;
        var inPos66: Int;
        var var59: { var tag: String; };
        var var496: String;
        var input29: haxe.io.Bytes;
        var inPos67: Int;
        var var502: Int;
        var var504: Int;
        var inPos68: Int;
        var int3217: Int;
        var inPos69: Int;
        var var514: String;
        var var515: Int;
        var inPos70: Int;
        var input30: haxe.io.Bytes;
        var inPos71: Int;
        var var525: Int;
        var var527: Int;
        var inPos72: Int;
        var int3218: Int;
        var inPos73: Int;
        var input31: haxe.io.Bytes;
        var inPos74: Int;
        var var541: Int;
        var var543: Int;
        var inPos75: Int;
        var int3219: Int;
        var inPos76: Int;
        var var553: Int;
        var var554: Null<Int>;
        var var61: Null<Int>;
        var var555: String;
        var input32: haxe.io.Bytes;
        var inPos77: Int;
        var var561: Int;
        var var563: Int;
        var inPos78: Int;
        var int3220: Int;
        var inPos79: Int;
        var var573: String;
        var var574: Int;
        var inPos80: Int;
        var input33: haxe.io.Bytes;
        var inPos81: Int;
        var var585: Int;
        var get8: Int;
        var input34: haxe.io.Bytes;
        var inPos82: Int;
        var var591: Int;
        var var593: Int;
        var inPos83: Int;
        var int3221: Int;
        var inPos84: Int;
        var input35: haxe.io.Bytes;
        var inPos85: Int;
        var var604: Int;
        var var606: Int;
        var inPos86: Int;
        var int3222: Int;
        var inPos87: Int;
        var input36: haxe.io.Bytes;
        var inPos88: Int;
        var var619: Int;
        var get9: Int;
        var input37: haxe.io.Bytes;
        var inPos89: Int;
        var var626: Int;
        var var628: Int;
        var inPos90: Int;
        var int3223: Int;
        var inPos91: Int;
        var input38: haxe.io.Bytes;
        var inPos92: Int;
        var var639: Int;
        var var641: Int;
        var inPos93: Int;
        var int3224: Int;
        var inPos94: Int;
        var input39: haxe.io.Bytes;
        var inPos95: Int;
        var var651: Int;
        var var653: Int;
        var inPos96: Int;
        var int3225: Int;
        var inPos97: Int;
        var input40: haxe.io.Bytes;
        var inPos98: Int;
        var var667: Int;
        var var669: Int;
        var inPos99: Int;
        var int3226: Int;
        var inPos100: Int;
        var var679: String;
        var var680: Int;
        var inPos101: Int;
        var input41: haxe.io.Bytes;
        var inPos102: Int;
        var var688: Int;
        var var690: Int;
        var inPos103: Int;
        var int3227: Int;
        var inPos104: Int;
        var input42: haxe.io.Bytes;
        var inPos105: Int;
        var var704: Int;
        var get10: Int;
        var input43: haxe.io.Bytes;
        var inPos106: Int;
        var var711: Int;
        var var713: Int;
        var inPos107: Int;
        var int3228: Int;
        var inPos108: Int;
        var input44: haxe.io.Bytes;
        var inPos109: Int;
        var var724: Int;
        var get11: Int;
        var var728: Bool;
        var input45: haxe.io.Bytes;
        var inPos110: Int;
        var var731: Int;
        var get12: Int;
        var var63: Bool;
        var input46: haxe.io.Bytes;
        var inPos111: Int;
        var var740: Int;
        var var742: Int;
        var inPos112: Int;
        var int3229: Int;
        var inPos113: Int;
        var var752: Int;
        var var65: Null<Float>;
        var var66: Null<Float>;
        var var67: Null<Float>;
        var var68: Dynamic;
        var var69: Dynamic;
        var var70: Null<Float>;
        var var753: String;
        var var71: Null<Float>;
        var var72: Null<Float>;
        var var754: Null<Int>;
        var var755: Null<Int>;
        var var73: Null<Float>;
        var var74: Null<Float>;
        var input47: haxe.io.Bytes;
        var inPos114: Int;
        var var761: Int;
        var get13: Int;
        var inPos115: Int;
        var float2: Float;
        var inPos116: Int;
        var var769: Int;
        var input48: haxe.io.Bytes;
        var inPos117: Int;
        var var776: Int;
        var get14: Int;
        var inPos118: Int;
        var float3: Float;
        var inPos119: Int;
        var var786: Int;
        var input49: haxe.io.Bytes;
        var inPos120: Int;
        var var793: Int;
        var get15: Int;
        var input50: haxe.io.Bytes;
        var inPos121: Int;
        var var800: Int;
        var var802: Int;
        var inPos122: Int;
        var int3230: Int;
        var inPos123: Int;
        var input51: haxe.io.Bytes;
        var inPos124: Int;
        var var816: Int;
        var get16: Int;
        var input52: haxe.io.Bytes;
        var inPos125: Int;
        var var823: Int;
        var var825: Int;
        var inPos126: Int;
        var int3231: Int;
        var inPos127: Int;
        var input53: haxe.io.Bytes;
        var inPos128: Int;
        var var839: Int;
        var get17: Int;
        var inPos129: Int;
        var float4: Float;
        var inPos130: Int;
        var var849: Int;
        var input54: haxe.io.Bytes;
        var inPos131: Int;
        var var856: Int;
        var get18: Int;
        var inPos132: Int;
        var float5: Float;
        var inPos133: Int;
        var var866: Int;
        var input55: haxe.io.Bytes;
        var inPos134: Int;
        var var873: Int;
        var var875: Int;
        var inPos135: Int;
        var int3232: Int;
        var inPos136: Int;
        var var885: String;
        var var886: Int;
        var inPos137: Int;
        var input56: haxe.io.Bytes;
        var inPos138: Int;
        var var897: Int;
        var get19: Int;
        var inPos139: Int;
        var float6: Float;
        var inPos140: Int;
        var var907: Int;
        var input57: haxe.io.Bytes;
        var inPos141: Int;
        var var921: Int;
        var get20: Int;
        var inPos142: Int;
        var float7: Float;
        var inPos143: Int;
        var var931: Int;
        var input58: haxe.io.Bytes;
        var inPos144: Int;
        var var938: Int;
        var get21: Int;
        var inPos145: Int;
        var float8: Float;
        var inPos146: Int;
        var var948: Int;
        var input59: haxe.io.Bytes;
        var inPos147: Int;
        var var955: Int;
        var get22: Int;
        var inPos148: Int;
        var float9: Float;
        var inPos149: Int;
        var var965: Int;
        var input60: haxe.io.Bytes;
        var inPos150: Int;
        var var973: Int;
        var var975: Int;
        var inPos151: Int;
        var int3233: Int;
        var inPos152: Int;
        var var985: Array<{ var tag: String; }>;
        var var986: Int;
        var input61: haxe.io.Bytes;
        var inPos153: Int;
        var var995: Int;
        var var997: Int;
        var inPos154: Int;
        var int3234: Int;
        var inPos155: Int;
        var var1005: { var tag: String; };
        var var1007: String;
        var input62: haxe.io.Bytes;
        var inPos156: Int;
        var var1013: Int;
        var var1015: Int;
        var inPos157: Int;
        var int3235: Int;
        var inPos158: Int;
        var var1023: String;
        var var1024: Int;
        var inPos159: Int;
        var input63: haxe.io.Bytes;
        var inPos160: Int;
        var var1034: Int;
        var var1036: Int;
        var inPos161: Int;
        var int3236: Int;
        var inPos162: Int;
        var input64: haxe.io.Bytes;
        var inPos163: Int;
        var var1050: Int;
        var var1052: Int;
        var inPos164: Int;
        var int3237: Int;
        var inPos165: Int;
        var var1062: Array<{ var tag: String; var trigger: Bool; }>;
        var var1063: Int;
        var input65: haxe.io.Bytes;
        var inPos166: Int;
        var var1072: Int;
        var var1074: Int;
        var inPos167: Int;
        var int3238: Int;
        var inPos168: Int;
        var var82: { var tag: String; var trigger: Bool; };
        var var1085: String;
        var input66: haxe.io.Bytes;
        var inPos169: Int;
        var var1091: Int;
        var var1093: Int;
        var inPos170: Int;
        var int3239: Int;
        var inPos171: Int;
        var var1101: String;
        var var1102: Int;
        var inPos172: Int;
        var input67: haxe.io.Bytes;
        var inPos173: Int;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var88: Int = input2.get(inPos2);
        if (var88 == 128) {
            var88 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var88 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }>);
            var var99: Int = var88 - 1;
            for (var11 in 0...var99) {
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var13 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var102 = input3.get(inPos3);
                if (var102 == 128) {
                    inPos5 = __ctx.inPos;
                    int32 = __ctx.input.getInt32(__ctx.inPos);
                    var102 = int32;
                    inPos6 = __ctx.inPos;
                    __ctx.inPos += 4;
                }
                if (var102 == 0) {
                    e0 = null;
                } else {
                    var110 = var102 - 1;
                    var17 = null;
                    var18 = null;
                    var19 = null;
                    var20 = null;
                    var21 = null;
                    var22 = null;
                    var23 = null;
                    var24 = null;
                    var25 = null;
                    var26 = null;
                    var27 = null;
                    var28 = null;
                    var29 = null;
                    input4 = __ctx.input;
                    inPos7 = __ctx.inPos;
                    var113 = inPos7;
                    __ctx.inPos = inPos7 + 1;
                    get2 = input4.get(inPos7);
                    var30 = get2 != 0;
                    if (var110 & 1 != 0) {
                        input5 = __ctx.input;
                        inPos8 = __ctx.inPos;
                        var122 = inPos8;
                        __ctx.inPos = inPos8 + 1;
                        var124 = input5.get(inPos8);
                        if (var124 == 128) {
                            inPos9 = __ctx.inPos;
                            int322 = __ctx.input.getInt32(__ctx.inPos);
                            var124 = int322;
                            inPos10 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var124 == 0) {
                            var33 = null;
                        } else {
                            var132 = var124 - 1;
                            var33 = ([] : Array<{ var item: String; }>);
                            for (var34 in 0...var132) {
                                input6 = __ctx.input;
                                inPos4 = __ctx.inPos;
                                var36 = inPos4;
                                __ctx.inPos = inPos4 + 1;
                                var140 = input6.get(inPos4);
                                if (var140 == 128) {
                                    inPos11 = __ctx.inPos;
                                    int323 = __ctx.input.getInt32(__ctx.inPos);
                                    var140 = int323;
                                    inPos12 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var140 == 0) {
                                    var39 = null;
                                } else {
                                    var40 = null;
                                    if (var140 - 1 & 1 != 0) {
                                        input7 = __ctx.input;
                                        inPos13 = __ctx.inPos;
                                        var154 = inPos13;
                                        __ctx.inPos = inPos13 + 1;
                                        var156 = input7.get(inPos13);
                                        if (var156 == 128) {
                                            inPos14 = __ctx.inPos;
                                            int324 = __ctx.input.getInt32(__ctx.inPos);
                                            var156 = int324;
                                            inPos15 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var156 == 0) {
                                            var44 = null;
                                        } else {
                                            var164 = var156 - 1;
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
                    input8 = __ctx.input;
                    inPos17 = __ctx.inPos;
                    var173 = inPos17;
                    __ctx.inPos = inPos17 + 1;
                    var175 = input8.get(inPos17);
                    if (var175 == 128) {
                        inPos18 = __ctx.inPos;
                        int325 = __ctx.input.getInt32(__ctx.inPos);
                        var175 = int325;
                        inPos19 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var110 & 2 != 0) {
                        input9 = __ctx.input;
                        inPos20 = __ctx.inPos;
                        var189 = inPos20;
                        __ctx.inPos = inPos20 + 1;
                        get3 = input9.get(inPos20);
                        if (get3 == 0) {
                            var28 = null;
                        } else {
                            input10 = __ctx.input;
                            inPos21 = __ctx.inPos;
                            var195 = inPos21;
                            __ctx.inPos = inPos21 + 1;
                            var197 = input10.get(inPos21);
                            if (var197 == 128) {
                                inPos22 = __ctx.inPos;
                                int326 = __ctx.input.getInt32(__ctx.inPos);
                                var197 = int326;
                                inPos23 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            var28 = var197;
                        }
                    }
                    if (var110 & 4 != 0) {
                        input11 = __ctx.input;
                        inPos24 = __ctx.inPos;
                        var211 = inPos24;
                        __ctx.inPos = inPos24 + 1;
                        var213 = input11.get(inPos24);
                        if (var213 == 128) {
                            inPos25 = __ctx.inPos;
                            int327 = __ctx.input.getInt32(__ctx.inPos);
                            var213 = int327;
                            inPos26 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var213 == 0) {
                            var27 = null;
                        } else {
                            var223 = var213 - 1;
                            var48 = null;
                            var49 = null;
                            var50 = null;
                            var51 = null;
                            if (var223 & 1 != 0) {
                                input12 = __ctx.input;
                                inPos27 = __ctx.inPos;
                                var229 = inPos27;
                                __ctx.inPos = inPos27 + 1;
                                get4 = input12.get(inPos27);
                                if (get4 == 0) {
                                    var51 = null;
                                } else {
                                    input13 = __ctx.input;
                                    inPos28 = __ctx.inPos;
                                    __ctx.inPos = inPos28 + 1;
                                    var51 = input13.get(inPos28) != 0;
                                }
                            }
                            if (var223 & 2 != 0) {
                                input14 = __ctx.input;
                                inPos29 = __ctx.inPos;
                                var245 = inPos29;
                                __ctx.inPos = inPos29 + 1;
                                get5 = input14.get(inPos29);
                                if (get5 == 0) {
                                    var50 = null;
                                } else {
                                    input15 = __ctx.input;
                                    inPos30 = __ctx.inPos;
                                    __ctx.inPos = inPos30 + 1;
                                    var50 = input15.get(inPos30) != 0;
                                }
                            }
                            if (var223 & 4 != 0) {
                                input16 = __ctx.input;
                                inPos31 = __ctx.inPos;
                                var263 = inPos31;
                                __ctx.inPos = inPos31 + 1;
                                get6 = input16.get(inPos31);
                                if (get6 == 0) {
                                    var49 = null;
                                } else {
                                    input17 = __ctx.input;
                                    inPos32 = __ctx.inPos;
                                    __ctx.inPos = inPos32 + 1;
                                    var49 = input17.get(inPos32) != 0;
                                }
                            }
                            if (var223 & 8 != 0) {
                                input18 = __ctx.input;
                                inPos33 = __ctx.inPos;
                                var281 = inPos33;
                                __ctx.inPos = inPos33 + 1;
                                get7 = input18.get(inPos33);
                                if (get7 == 0) {
                                    var48 = null;
                                } else {
                                    input19 = __ctx.input;
                                    inPos34 = __ctx.inPos;
                                    __ctx.inPos = inPos34 + 1;
                                    var48 = input19.get(inPos34) != 0;
                                }
                            }
                            var27 = { isBadAffix: var51, isDmgAffix: var50, notInScoring: var49, syncBetweenPairedItems: var48 };
                        }
                    }
                    inPos35 = __ctx.inPos;
                    float = __ctx.input.getFloat(__ctx.inPos);
                    inPos36 = __ctx.inPos;
                    var299 = __ctx.inPos + 4;
                    __ctx.inPos = var299;
                    if (var110 & 8 != 0) {
                        input20 = __ctx.input;
                        inPos37 = __ctx.inPos;
                        var305 = inPos37;
                        __ctx.inPos = inPos37 + 1;
                        var307 = input20.get(inPos37);
                        if (var307 == 128) {
                            inPos38 = __ctx.inPos;
                            int328 = __ctx.input.getInt32(__ctx.inPos);
                            var307 = int328;
                            inPos39 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var307 == 0) {
                            var43 = null;
                        } else {
                            var317 = var307 - 1;
                            inPos40 = __ctx.inPos;
                            var43 = __ctx.input.getString(__ctx.inPos, var317, null);
                            __ctx.inPos += var317;
                        }
                        var26 = var43;
                    }
                    if (var110 & 16 != 0) {
                        input21 = __ctx.input;
                        inPos41 = __ctx.inPos;
                        var328 = inPos41;
                        __ctx.inPos = inPos41 + 1;
                        var330 = input21.get(inPos41);
                        if (var330 == 128) {
                            inPos42 = __ctx.inPos;
                            int329 = __ctx.input.getInt32(__ctx.inPos);
                            var330 = int329;
                            inPos43 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var330 == 0) {
                            var340 = null;
                        } else {
                            var341 = var330 - 1;
                            var340 = ([] : Array<{ var affix: String; }>);
                            for (var347 in 0...var341) {
                                input22 = __ctx.input;
                                inPos44 = __ctx.inPos;
                                var350 = inPos44;
                                __ctx.inPos = inPos44 + 1;
                                var352 = input22.get(inPos44);
                                if (var352 == 128) {
                                    inPos45 = __ctx.inPos;
                                    int3210 = __ctx.input.getInt32(__ctx.inPos);
                                    var352 = int3210;
                                    inPos46 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var352 == 0) {
                                    var56 = null;
                                } else {
                                    var363 = null;
                                    if (var352 - 1 & 1 != 0) {
                                        input23 = __ctx.input;
                                        inPos47 = __ctx.inPos;
                                        var369 = inPos47;
                                        __ctx.inPos = inPos47 + 1;
                                        var371 = input23.get(inPos47);
                                        if (var371 == 128) {
                                            inPos48 = __ctx.inPos;
                                            int3211 = __ctx.input.getInt32(__ctx.inPos);
                                            var371 = int3211;
                                            inPos49 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var371 == 0) {
                                            var379 = null;
                                        } else {
                                            var380 = var371 - 1;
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
                        input24 = __ctx.input;
                        inPos51 = __ctx.inPos;
                        var393 = inPos51;
                        __ctx.inPos = inPos51 + 1;
                        var395 = input24.get(inPos51);
                        if (var395 == 128) {
                            inPos52 = __ctx.inPos;
                            int3212 = __ctx.input.getInt32(__ctx.inPos);
                            var395 = int3212;
                            inPos53 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var395 == 0) {
                            var405 = null;
                        } else {
                            var406 = var395 - 1;
                            var405 = ([] : Array<{ var item: String; }>);
                            for (var412 in 0...var406) {
                                input25 = __ctx.input;
                                inPos54 = __ctx.inPos;
                                var415 = inPos54;
                                __ctx.inPos = inPos54 + 1;
                                var417 = input25.get(inPos54);
                                if (var417 == 128) {
                                    inPos55 = __ctx.inPos;
                                    int3213 = __ctx.input.getInt32(__ctx.inPos);
                                    var417 = int3213;
                                    inPos56 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var417 == 0) {
                                    var427 = null;
                                } else {
                                    var429 = null;
                                    if (var417 - 1 & 1 != 0) {
                                        input26 = __ctx.input;
                                        inPos57 = __ctx.inPos;
                                        var435 = inPos57;
                                        __ctx.inPos = inPos57 + 1;
                                        var437 = input26.get(inPos57);
                                        if (var437 == 128) {
                                            inPos58 = __ctx.inPos;
                                            int3214 = __ctx.input.getInt32(__ctx.inPos);
                                            var437 = int3214;
                                            inPos59 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var437 == 0) {
                                            var447 = null;
                                        } else {
                                            var448 = var437 - 1;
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
                        input27 = __ctx.input;
                        inPos61 = __ctx.inPos;
                        var461 = inPos61;
                        __ctx.inPos = inPos61 + 1;
                        var463 = input27.get(inPos61);
                        if (var463 == 128) {
                            inPos62 = __ctx.inPos;
                            int3215 = __ctx.input.getInt32(__ctx.inPos);
                            var463 = int3215;
                            inPos63 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var463 == 0) {
                            var473 = null;
                        } else {
                            var474 = var463 - 1;
                            var473 = ([] : Array<{ var tag: String; }>);
                            for (var480 in 0...var474) {
                                input28 = __ctx.input;
                                inPos64 = __ctx.inPos;
                                var483 = inPos64;
                                __ctx.inPos = inPos64 + 1;
                                var485 = input28.get(inPos64);
                                if (var485 == 128) {
                                    inPos65 = __ctx.inPos;
                                    int3216 = __ctx.input.getInt32(__ctx.inPos);
                                    var485 = int3216;
                                    inPos66 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var485 == 0) {
                                    var59 = null;
                                } else {
                                    var496 = null;
                                    if (var485 - 1 & 1 != 0) {
                                        input29 = __ctx.input;
                                        inPos67 = __ctx.inPos;
                                        var502 = inPos67;
                                        __ctx.inPos = inPos67 + 1;
                                        var504 = input29.get(inPos67);
                                        if (var504 == 128) {
                                            inPos68 = __ctx.inPos;
                                            int3217 = __ctx.input.getInt32(__ctx.inPos);
                                            var504 = int3217;
                                            inPos69 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var504 == 0) {
                                            var514 = null;
                                        } else {
                                            var515 = var504 - 1;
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
                    input30 = __ctx.input;
                    inPos71 = __ctx.inPos;
                    var525 = inPos71;
                    __ctx.inPos = inPos71 + 1;
                    var527 = input30.get(inPos71);
                    if (var527 == 128) {
                        inPos72 = __ctx.inPos;
                        int3218 = __ctx.input.getInt32(__ctx.inPos);
                        var527 = int3218;
                        inPos73 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var110 & 128 != 0) {
                        input31 = __ctx.input;
                        inPos74 = __ctx.inPos;
                        var541 = inPos74;
                        __ctx.inPos = inPos74 + 1;
                        var543 = input31.get(inPos74);
                        if (var543 == 128) {
                            inPos75 = __ctx.inPos;
                            int3219 = __ctx.input.getInt32(__ctx.inPos);
                            var543 = int3219;
                            inPos76 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var543 == 0) {
                            var22 = null;
                        } else {
                            var553 = var543 - 1;
                            var554 = null;
                            var61 = null;
                            var555 = null;
                            if (var553 & 1 != 0) {
                                input32 = __ctx.input;
                                inPos77 = __ctx.inPos;
                                var561 = inPos77;
                                __ctx.inPos = inPos77 + 1;
                                var563 = input32.get(inPos77);
                                if (var563 == 128) {
                                    inPos78 = __ctx.inPos;
                                    int3220 = __ctx.input.getInt32(__ctx.inPos);
                                    var563 = int3220;
                                    inPos79 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var563 == 0) {
                                    var573 = null;
                                } else {
                                    var574 = var563 - 1;
                                    inPos80 = __ctx.inPos;
                                    var573 = __ctx.input.getString(__ctx.inPos, var574, null);
                                    __ctx.inPos += var574;
                                }
                                var555 = var573;
                            }
                            if (var553 & 2 != 0) {
                                input33 = __ctx.input;
                                inPos81 = __ctx.inPos;
                                var585 = inPos81;
                                __ctx.inPos = inPos81 + 1;
                                get8 = input33.get(inPos81);
                                if (get8 == 0) {
                                    var61 = null;
                                } else {
                                    input34 = __ctx.input;
                                    inPos82 = __ctx.inPos;
                                    var591 = inPos82;
                                    __ctx.inPos = inPos82 + 1;
                                    var593 = input34.get(inPos82);
                                    if (var593 == 128) {
                                        inPos83 = __ctx.inPos;
                                        int3221 = __ctx.input.getInt32(__ctx.inPos);
                                        var593 = int3221;
                                        inPos84 = __ctx.inPos;
                                        __ctx.inPos += 4;
                                    }
                                    var61 = var593;
                                }
                            }
                            input35 = __ctx.input;
                            inPos85 = __ctx.inPos;
                            var604 = inPos85;
                            __ctx.inPos = inPos85 + 1;
                            var606 = input35.get(inPos85);
                            if (var606 == 128) {
                                inPos86 = __ctx.inPos;
                                int3222 = __ctx.input.getInt32(__ctx.inPos);
                                var606 = int3222;
                                inPos87 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            if (var553 & 4 != 0) {
                                input36 = __ctx.input;
                                inPos88 = __ctx.inPos;
                                var619 = inPos88;
                                __ctx.inPos = inPos88 + 1;
                                get9 = input36.get(inPos88);
                                if (get9 == 0) {
                                    var554 = null;
                                } else {
                                    input37 = __ctx.input;
                                    inPos89 = __ctx.inPos;
                                    var626 = inPos89;
                                    __ctx.inPos = inPos89 + 1;
                                    var628 = input37.get(inPos89);
                                    if (var628 == 128) {
                                        inPos90 = __ctx.inPos;
                                        int3223 = __ctx.input.getInt32(__ctx.inPos);
                                        var628 = int3223;
                                        inPos91 = __ctx.inPos;
                                        __ctx.inPos += 4;
                                    }
                                    var554 = var628;
                                }
                            }
                            input38 = __ctx.input;
                            inPos92 = __ctx.inPos;
                            var639 = inPos92;
                            __ctx.inPos = inPos92 + 1;
                            var641 = input38.get(inPos92);
                            if (var641 == 128) {
                                inPos93 = __ctx.inPos;
                                int3224 = __ctx.input.getInt32(__ctx.inPos);
                                var641 = int3224;
                                inPos94 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            input39 = __ctx.input;
                            inPos95 = __ctx.inPos;
                            var651 = inPos95;
                            __ctx.inPos = inPos95 + 1;
                            var653 = input39.get(inPos95);
                            if (var653 == 128) {
                                inPos96 = __ctx.inPos;
                                int3225 = __ctx.input.getInt32(__ctx.inPos);
                                var653 = int3225;
                                inPos97 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            var22 = { file: var555, height: var61, size: var606, width: var554, x: var641, y: var653 };
                        }
                    }
                    if (var110 & 256 != 0) {
                        input40 = __ctx.input;
                        inPos98 = __ctx.inPos;
                        var667 = inPos98;
                        __ctx.inPos = inPos98 + 1;
                        var669 = input40.get(inPos98);
                        if (var669 == 128) {
                            inPos99 = __ctx.inPos;
                            int3226 = __ctx.input.getInt32(__ctx.inPos);
                            var669 = int3226;
                            inPos100 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var669 == 0) {
                            var679 = null;
                        } else {
                            var680 = var669 - 1;
                            inPos101 = __ctx.inPos;
                            var679 = __ctx.input.getString(__ctx.inPos, var680, null);
                            __ctx.inPos += var680;
                        }
                        var21 = var679;
                    }
                    input41 = __ctx.input;
                    inPos102 = __ctx.inPos;
                    var688 = inPos102;
                    __ctx.inPos = inPos102 + 1;
                    var690 = input41.get(inPos102);
                    if (var690 == 128) {
                        inPos103 = __ctx.inPos;
                        int3227 = __ctx.input.getInt32(__ctx.inPos);
                        var690 = int3227;
                        inPos104 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var110 & 512 != 0) {
                        input42 = __ctx.input;
                        inPos105 = __ctx.inPos;
                        var704 = inPos105;
                        __ctx.inPos = inPos105 + 1;
                        get10 = input42.get(inPos105);
                        if (get10 == 0) {
                            var20 = null;
                        } else {
                            input43 = __ctx.input;
                            inPos106 = __ctx.inPos;
                            var711 = inPos106;
                            __ctx.inPos = inPos106 + 1;
                            var713 = input43.get(inPos106);
                            if (var713 == 128) {
                                inPos107 = __ctx.inPos;
                                int3228 = __ctx.input.getInt32(__ctx.inPos);
                                var713 = int3228;
                                inPos108 = __ctx.inPos;
                                __ctx.inPos += 4;
                            }
                            var20 = var713;
                        }
                    }
                    input44 = __ctx.input;
                    inPos109 = __ctx.inPos;
                    var724 = inPos109;
                    __ctx.inPos = inPos109 + 1;
                    get11 = input44.get(inPos109);
                    var728 = get11 != 0;
                    input45 = __ctx.input;
                    inPos110 = __ctx.inPos;
                    var731 = inPos110;
                    __ctx.inPos = inPos110 + 1;
                    get12 = input45.get(inPos110);
                    var63 = get12 != 0;
                    if (var110 & 1024 != 0) {
                        input46 = __ctx.input;
                        inPos111 = __ctx.inPos;
                        var740 = inPos111;
                        __ctx.inPos = inPos111 + 1;
                        var742 = input46.get(inPos111);
                        if (var742 == 128) {
                            inPos112 = __ctx.inPos;
                            int3229 = __ctx.input.getInt32(__ctx.inPos);
                            var742 = int3229;
                            inPos113 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var742 == 0) {
                            var19 = null;
                        } else {
                            var752 = var742 - 1;
                            var65 = null;
                            var66 = null;
                            var67 = null;
                            var68 = null;
                            var69 = null;
                            var70 = null;
                            var753 = null;
                            var71 = null;
                            var72 = null;
                            var754 = null;
                            var755 = null;
                            var73 = null;
                            var74 = null;
                            if (var752 & 1 != 0) {
                                input47 = __ctx.input;
                                inPos114 = __ctx.inPos;
                                var761 = inPos114;
                                __ctx.inPos = inPos114 + 1;
                                get13 = input47.get(inPos114);
                                if (get13 == 0) {
                                    var74 = null;
                                } else {
                                    inPos115 = __ctx.inPos;
                                    float2 = __ctx.input.getFloat(__ctx.inPos);
                                    inPos116 = __ctx.inPos;
                                    var769 = __ctx.inPos + 4;
                                    __ctx.inPos = var769;
                                    var74 = float2;
                                }
                            }
                            if (var752 & 2 != 0) {
                                input48 = __ctx.input;
                                inPos117 = __ctx.inPos;
                                var776 = inPos117;
                                __ctx.inPos = inPos117 + 1;
                                get14 = input48.get(inPos117);
                                if (get14 == 0) {
                                    var73 = null;
                                } else {
                                    inPos118 = __ctx.inPos;
                                    float3 = __ctx.input.getFloat(__ctx.inPos);
                                    inPos119 = __ctx.inPos;
                                    var786 = __ctx.inPos + 4;
                                    __ctx.inPos = var786;
                                    var73 = float3;
                                }
                            }
                            if (var752 & 4 != 0) {
                                input49 = __ctx.input;
                                inPos120 = __ctx.inPos;
                                var793 = inPos120;
                                __ctx.inPos = inPos120 + 1;
                                get15 = input49.get(inPos120);
                                if (get15 == 0) {
                                    var755 = null;
                                } else {
                                    input50 = __ctx.input;
                                    inPos121 = __ctx.inPos;
                                    var800 = inPos121;
                                    __ctx.inPos = inPos121 + 1;
                                    var802 = input50.get(inPos121);
                                    if (var802 == 128) {
                                        inPos122 = __ctx.inPos;
                                        int3230 = __ctx.input.getInt32(__ctx.inPos);
                                        var802 = int3230;
                                        inPos123 = __ctx.inPos;
                                        __ctx.inPos += 4;
                                    }
                                    var755 = var802;
                                }
                            }
                            if (var752 & 8 != 0) {
                                input51 = __ctx.input;
                                inPos124 = __ctx.inPos;
                                var816 = inPos124;
                                __ctx.inPos = inPos124 + 1;
                                get16 = input51.get(inPos124);
                                if (get16 == 0) {
                                    var754 = null;
                                } else {
                                    input52 = __ctx.input;
                                    inPos125 = __ctx.inPos;
                                    var823 = inPos125;
                                    __ctx.inPos = inPos125 + 1;
                                    var825 = input52.get(inPos125);
                                    if (var825 == 128) {
                                        inPos126 = __ctx.inPos;
                                        int3231 = __ctx.input.getInt32(__ctx.inPos);
                                        var825 = int3231;
                                        inPos127 = __ctx.inPos;
                                        __ctx.inPos += 4;
                                    }
                                    var754 = var825;
                                }
                            }
                            if (var752 & 16 != 0) {
                                input53 = __ctx.input;
                                inPos128 = __ctx.inPos;
                                var839 = inPos128;
                                __ctx.inPos = inPos128 + 1;
                                get17 = input53.get(inPos128);
                                if (get17 == 0) {
                                    var72 = null;
                                } else {
                                    inPos129 = __ctx.inPos;
                                    float4 = __ctx.input.getFloat(__ctx.inPos);
                                    inPos130 = __ctx.inPos;
                                    var849 = __ctx.inPos + 4;
                                    __ctx.inPos = var849;
                                    var72 = float4;
                                }
                            }
                            if (var752 & 32 != 0) {
                                input54 = __ctx.input;
                                inPos131 = __ctx.inPos;
                                var856 = inPos131;
                                __ctx.inPos = inPos131 + 1;
                                get18 = input54.get(inPos131);
                                if (get18 == 0) {
                                    var71 = null;
                                } else {
                                    inPos132 = __ctx.inPos;
                                    float5 = __ctx.input.getFloat(__ctx.inPos);
                                    inPos133 = __ctx.inPos;
                                    var866 = __ctx.inPos + 4;
                                    __ctx.inPos = var866;
                                    var71 = float5;
                                }
                            }
                            if (var752 & 64 != 0) {
                                input55 = __ctx.input;
                                inPos134 = __ctx.inPos;
                                var873 = inPos134;
                                __ctx.inPos = inPos134 + 1;
                                var875 = input55.get(inPos134);
                                if (var875 == 128) {
                                    inPos135 = __ctx.inPos;
                                    int3232 = __ctx.input.getInt32(__ctx.inPos);
                                    var875 = int3232;
                                    inPos136 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var875 == 0) {
                                    var885 = null;
                                } else {
                                    var886 = var875 - 1;
                                    inPos137 = __ctx.inPos;
                                    var885 = __ctx.input.getString(__ctx.inPos, var886, null);
                                    __ctx.inPos += var886;
                                }
                                var753 = var885;
                            }
                            if (var752 & 128 != 0) {
                                input56 = __ctx.input;
                                inPos138 = __ctx.inPos;
                                var897 = inPos138;
                                __ctx.inPos = inPos138 + 1;
                                get19 = input56.get(inPos138);
                                if (get19 == 0) {
                                    var70 = null;
                                } else {
                                    inPos139 = __ctx.inPos;
                                    float6 = __ctx.input.getFloat(__ctx.inPos);
                                    inPos140 = __ctx.inPos;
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
                                input57 = __ctx.input;
                                inPos141 = __ctx.inPos;
                                var921 = inPos141;
                                __ctx.inPos = inPos141 + 1;
                                get20 = input57.get(inPos141);
                                if (get20 == 0) {
                                    var67 = null;
                                } else {
                                    inPos142 = __ctx.inPos;
                                    float7 = __ctx.input.getFloat(__ctx.inPos);
                                    inPos143 = __ctx.inPos;
                                    var931 = __ctx.inPos + 4;
                                    __ctx.inPos = var931;
                                    var67 = float7;
                                }
                            }
                            if (var752 & 2048 != 0) {
                                input58 = __ctx.input;
                                inPos144 = __ctx.inPos;
                                var938 = inPos144;
                                __ctx.inPos = inPos144 + 1;
                                get21 = input58.get(inPos144);
                                if (get21 == 0) {
                                    var66 = null;
                                } else {
                                    inPos145 = __ctx.inPos;
                                    float8 = __ctx.input.getFloat(__ctx.inPos);
                                    inPos146 = __ctx.inPos;
                                    var948 = __ctx.inPos + 4;
                                    __ctx.inPos = var948;
                                    var66 = float8;
                                }
                            }
                            if (var752 & 4096 != 0) {
                                input59 = __ctx.input;
                                inPos147 = __ctx.inPos;
                                var955 = inPos147;
                                __ctx.inPos = inPos147 + 1;
                                get22 = input59.get(inPos147);
                                if (get22 == 0) {
                                    var65 = null;
                                } else {
                                    inPos148 = __ctx.inPos;
                                    float9 = __ctx.input.getFloat(__ctx.inPos);
                                    inPos149 = __ctx.inPos;
                                    var965 = __ctx.inPos + 4;
                                    __ctx.inPos = var965;
                                    var65 = float9;
                                }
                            }
                            var19 = { aoeDuration: var74, coolDown: var73, count: var755, dps: var754, duration: var72, duration2: var71, item: var753, multiplier: var70, power: var69, power2: var68, prct: var67, prct2: var66, radius: var65 };
                        }
                    }
                    if (var110 & 2048 != 0) {
                        input60 = __ctx.input;
                        inPos150 = __ctx.inPos;
                        var973 = inPos150;
                        __ctx.inPos = inPos150 + 1;
                        var975 = input60.get(inPos150);
                        if (var975 == 128) {
                            inPos151 = __ctx.inPos;
                            int3233 = __ctx.input.getInt32(__ctx.inPos);
                            var975 = int3233;
                            inPos152 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var975 == 0) {
                            var985 = null;
                        } else {
                            var986 = var975 - 1;
                            var985 = ([] : Array<{ var tag: String; }>);
                            for (var992 in 0...var986) {
                                input61 = __ctx.input;
                                inPos153 = __ctx.inPos;
                                var995 = inPos153;
                                __ctx.inPos = inPos153 + 1;
                                var997 = input61.get(inPos153);
                                if (var997 == 128) {
                                    inPos154 = __ctx.inPos;
                                    int3234 = __ctx.input.getInt32(__ctx.inPos);
                                    var997 = int3234;
                                    inPos155 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var997 == 0) {
                                    var1005 = null;
                                } else {
                                    var1007 = null;
                                    if (var997 - 1 & 1 != 0) {
                                        input62 = __ctx.input;
                                        inPos156 = __ctx.inPos;
                                        var1013 = inPos156;
                                        __ctx.inPos = inPos156 + 1;
                                        var1015 = input62.get(inPos156);
                                        if (var1015 == 128) {
                                            inPos157 = __ctx.inPos;
                                            int3235 = __ctx.input.getInt32(__ctx.inPos);
                                            var1015 = int3235;
                                            inPos158 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var1015 == 0) {
                                            var1023 = null;
                                        } else {
                                            var1024 = var1015 - 1;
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
                    input63 = __ctx.input;
                    inPos160 = __ctx.inPos;
                    var1034 = inPos160;
                    __ctx.inPos = inPos160 + 1;
                    var1036 = input63.get(inPos160);
                    if (var1036 == 128) {
                        inPos161 = __ctx.inPos;
                        int3236 = __ctx.input.getInt32(__ctx.inPos);
                        var1036 = int3236;
                        inPos162 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var110 & 4096 != 0) {
                        input64 = __ctx.input;
                        inPos163 = __ctx.inPos;
                        var1050 = inPos163;
                        __ctx.inPos = inPos163 + 1;
                        var1052 = input64.get(inPos163);
                        if (var1052 == 128) {
                            inPos164 = __ctx.inPos;
                            int3237 = __ctx.input.getInt32(__ctx.inPos);
                            var1052 = int3237;
                            inPos165 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var1052 == 0) {
                            var1062 = null;
                        } else {
                            var1063 = var1052 - 1;
                            var1062 = ([] : Array<{ var tag: String; var trigger: Bool; }>);
                            for (var1069 in 0...var1063) {
                                input65 = __ctx.input;
                                inPos166 = __ctx.inPos;
                                var1072 = inPos166;
                                __ctx.inPos = inPos166 + 1;
                                var1074 = input65.get(inPos166);
                                if (var1074 == 128) {
                                    inPos167 = __ctx.inPos;
                                    int3238 = __ctx.input.getInt32(__ctx.inPos);
                                    var1074 = int3238;
                                    inPos168 = __ctx.inPos;
                                    __ctx.inPos += 4;
                                }
                                if (var1074 == 0) {
                                    var82 = null;
                                } else {
                                    var1085 = null;
                                    if (var1074 - 1 & 1 != 0) {
                                        input66 = __ctx.input;
                                        inPos169 = __ctx.inPos;
                                        var1091 = inPos169;
                                        __ctx.inPos = inPos169 + 1;
                                        var1093 = input66.get(inPos169);
                                        if (var1093 == 128) {
                                            inPos170 = __ctx.inPos;
                                            int3239 = __ctx.input.getInt32(__ctx.inPos);
                                            var1093 = int3239;
                                            inPos171 = __ctx.inPos;
                                            __ctx.inPos += 4;
                                        }
                                        if (var1093 == 0) {
                                            var1101 = null;
                                        } else {
                                            var1102 = var1093 - 1;
                                            inPos172 = __ctx.inPos;
                                            var1101 = __ctx.input.getString(__ctx.inPos, var1102, null);
                                            __ctx.inPos += var1102;
                                        }
                                        var1085 = var1101;
                                    }
                                    input67 = __ctx.input;
                                    inPos173 = __ctx.inPos;
                                    __ctx.inPos = inPos173 + 1;
                                    var82 = { tag: var1085, trigger: input67.get(inPos173) != 0 };
                                }
                                var1062[var1069] = var82;
                            }
                        }
                        var17 = var1062;
                    }
                    e0 = { allowStacking: var30, bonusItem: var29, chance: var175, color: var28, commonProps: var27, costImpact: float, desc: var26, forbiddenAffixes: var25, forbiddenItem: var24, forbiddenTags: var23, group: var527, icon: var22, id: var21, index: var690, itemRestriction: var20, keepOnReroll: var728, pickForTwitch: var63, props: var19, requiredTags: var18, sortPriority: var1036, synergy: var17 };
                }
                var8[var11] = e0;
            }
        }
        this.affixes = var8;
        var __e: tool.vote.VoteAffixType = hxbit.enumSer.Macros.Tool_vote_VoteAffixType.doUnserialize(__ctx);
        this.type = __e;
    }
}
