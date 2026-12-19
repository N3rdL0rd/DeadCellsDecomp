// This file has been completely decompiled.
package tool.weap.sh;

class BumpShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockBump";
        this.parryAnimId = "blockEndBump";
    }

    public override function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldCounterSuccessful(sourceAtk, fullParry);
        var sourceAtkSource: Entity = sourceAtk.source;
        var propsDuration: Float = cast(super.get_curSkillInf().props.duration, Float);
        sourceAtkSource.setAffectS(8, propsDuration * (fullParry ? 1.0 : 0.35));
        sourceAtk.source.setAffectS(17, 3.0);
        var var11: Float;
        if (this.item.hasAffix("SuperBump")) {
            var sourceAtkSource2: Entity = sourceAtk.source;
            var ownerDir: Int = this.owner.dir;
            var11 = cast(super.get_curSkillInf().props.bump, Float);
            var var47: Float = ownerDir * var11 * (fullParry ? 1.0 : 0.4) * cast((cast Data.affix.byId.get("SuperBump") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.multiplier, Float);
            var11 = -0.23 * cast((cast Data.affix.byId.get("SuperBump") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.radius, Float);
            sourceAtkSource2.bump(var47, var11, null);
        } else {
            var sourceAtkSource3: Entity = sourceAtk.source;
            var ownerDir2: Int = this.owner.dir;
            var11 = cast(super.get_curSkillInf().props.bump, Float);
            sourceAtkSource3.bump(ownerDir2 * var11 * (fullParry ? 1.0 : 0.4), -0.23, null);
        }
        var sourceAtkSource4: Entity = sourceAtk.source;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            var var27: String;
            switch (kind2) {
                case Weapon(enumParam100):
                    var27 = enumParam100;
                case Active(enumParam101):
                    var27 = enumParam101;
                case Talisman(enumParam102):
                    var27 = enumParam102;
                case BagItem(enumParam103):
                    var27 = enumParam103;
                case __D_Passive:
                    var27 = null;
                case Consumable(enumParam104):
                    var27 = enumParam104;
                case PreciousLoot(enumParam105):
                    var27 = enumParam105;
                case Meta(enumParam106):
                    var27 = enumParam106;
                case Perk(enumParam107):
                    var27 = enumParam107;
                case Skin(enumParam108):
                    var27 = enumParam108;
                case Head(enumParam109):
                    var27 = enumParam109;
                case Aspect(enumParam110):
                    var27 = enumParam110;
                case BossRushStatueUnlock(enumParam111):
                    var27 = enumParam111;
            }
            item2._itemData = dataItem.byId.get(var27);
        }
        var11 = Const.scaleHeroValueToTier(item2._itemData.props.power2, this.owner.getRelevantTierFor(this.item));
        var11 *= 1.0 + this.item.getDamageBonus();
        var11 *= (fullParry ? 1.0 : 0.5);
        sourceAtkSource4.setAffectS(104, 0.66, var11, null);
    }
}
