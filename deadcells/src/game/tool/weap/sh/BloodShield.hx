// This file has been completely decompiled.
package tool.weap.sh;

class BloodShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockBloodShield";
        this.parryAnimId = "blockEndBloodShield";
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var owner2: en.Hero = this.owner;
            var owner3: en.Hero = this.owner;
            this.owner._level.fx.bloodNova((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, cast(super.get_curSkillInf().props.range, Float) * 24.0);
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var25: String;
            switch (kind2) {
                case Weapon(enumParam127):
                    var25 = enumParam127;
                case Active(enumParam128):
                    var25 = enumParam128;
                case Talisman(enumParam129):
                    var25 = enumParam129;
                case BagItem(enumParam130):
                    var25 = enumParam130;
                case __D_Passive:
                    var25 = null;
                case Consumable(enumParam131):
                    var25 = enumParam131;
                case PreciousLoot(enumParam132):
                    var25 = enumParam132;
                case Meta(enumParam133):
                    var25 = enumParam133;
                case Perk(enumParam134):
                    var25 = enumParam134;
                case Skin(enumParam135):
                    var25 = enumParam135;
                case Head(enumParam136):
                    var25 = enumParam136;
                case Aspect(enumParam137):
                    var25 = enumParam137;
                case BossRushStatueUnlock(enumParam138):
                    var25 = enumParam138;
            }
            item3._itemData = dataItem.byId.get(var25);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var dotDmg: Float;
        if (fullParry) {
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var var65: tool.Team;
                var65 = owner4._team;
                e = var65.opponentsIterator.reset(var65);
            }
            while (e.hasNext()) {
                var e11: Entity;
                e11 = e.next();
                var owner5: en.Hero;
                owner5 = this.owner;
                var var70: Float;
                if (e11 == null) {
                    var70 = 99999.0;
                } else {
                    var var71: Float;
                    var heiScale: Float = 0.020833333333333332;
                    if (e11 == null) {
                        var71 = 99999.0;
                    } else {
                        var var14: Float;
                        var14 = owner5.cx;
                        var14 += owner5.xr;
                        var14 -= e11.cx + e11.xr;
                        var var88: Float;
                        var88 = owner5.cy + owner5.yr - heiScale * owner5.hei - (e11.cy + e11.yr - heiScale * e11.hei);
                        var71 = var14 * var14 + var88 * var88;
                    }
                    var70 = Math.sqrt(var71);
                }
                var propsRange: Float;
                propsRange = cast(super.get_curSkillInf().props.range, Float);
                if (propsRange >= var70) {
                    if (this.item.hasAffix("BleedPoison")) {
                        e11.addReceivedAffix("BleedPoison");
                    }
                    dotDmg = this.owner.getDoTValue(this.item, inf.props.dps, e11, this);
                    e11.setAffectS(89, cast(inf.props.duration, Float), dotDmg, null);
                }
            }
        } else {
            if (sourceAtk != null && sourceAtk.source != null && Std.is(sourceAtk.source, en.Mob)) {
                var e1: en.Mob;
                e1 = (cast sourceAtk.source : en.Mob);
                if (this.item.hasAffix("BleedPoison")) {
                    e1.addReceivedAffix("BleedPoison");
                }
                dotDmg = this.owner.getDoTValue(this.item, inf.props.dps, e1, null);
                e1.setAffectS(89, cast(inf.props.duration, Float), dotDmg, null);
            }
        }
    }
}
