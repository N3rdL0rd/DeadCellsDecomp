// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class Burner extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var54: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var57: Int = (var54 > 0.0 ? 1 : -1);
            var var65: Float = 0.5 + (owner2.dx + owner2.bdx + (var54 < 0.0 ? -var54 : var54)) * 5.0;
            var var67: Float;
            if (owner2.get_pf() == null) {
                var67 = 0.0;
            } else {
                var var71: Float;
                var71 = owner2.cx + owner2.xr;
                var var73: Int;
                if (var57 == -1) {
                    var73 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var73 = pf.left + pf.wid - 1 + 1;
                }
                var var80: Float;
                var80 = var71 - var73;
                var67 = (var80 < 0.0 ? -var80 : var80);
            }
            if (var65 < var67) {
                (cast owner2 : Entity).bump(var54, 0.0, true);
            }
        }
        if ((super.get_cycle() : Int) % 2 != 0) {
            var owner3: en.Hero = this.owner;
            var owner4: en.Hero = this.owner;
            this.owner._level.fx.fireEmber((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 50, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 - 10.0, this.owner.dir, 25.0, 40.0);
        } else {
            var owner5: en.Hero = this.owner;
            var owner6: en.Hero = this.owner;
            this.owner._level.fx.fireEmber((owner5.cx + owner5.xr) * 24.0 + this.owner.dir * 50, (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5 - 10.0, this.owner.dir, 15.0, 12.0);
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var30: String;
            switch (kind2) {
                case Weapon(enumParam229):
                    var30 = enumParam229;
                case Active(enumParam230):
                    var30 = enumParam230;
                case Talisman(enumParam231):
                    var30 = enumParam231;
                case BagItem(enumParam232):
                    var30 = enumParam232;
                case __D_Passive:
                    var30 = null;
                case Consumable(enumParam233):
                    var30 = enumParam233;
                case PreciousLoot(enumParam234):
                    var30 = enumParam234;
                case Meta(enumParam235):
                    var30 = enumParam235;
                case Perk(enumParam236):
                    var30 = enumParam236;
                case Skin(enumParam237):
                    var30 = enumParam237;
                case Head(enumParam238):
                    var30 = enumParam238;
                case Aspect(enumParam239):
                    var30 = enumParam239;
                case BossRushStatueUnlock(enumParam240):
                    var30 = enumParam240;
            }
            item3._itemData = dataItem.byId.get(var30);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var anyHit: Bool = false;
        var owner7: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner7._team == null) {
            e = null;
        } else {
            var var167: tool.Team = owner7._team;
            e = var167.opponentsIterator.reset(var167);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.range != null) {
            var r: Int = Std.int(cast(super.get_curSkillInf().props.range, Float));
            var var179: Int = r + 1;
            for (d in -r...var179) {
                if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 3 + d, this.owner.cy, false, null)) {
                    this.owner._level.addAreaAffectS(this.owner.cx + this.owner.dir * 3 + d, this.owner.cy, (0.8 + Math.random() * 0.3999999999999999) * cast(super.get_curSkillInf().props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var13: String;
            switch (kind2) {
                case Weapon(enumParam45):
                    var13 = enumParam45;
                case Active(enumParam46):
                    var13 = enumParam46;
                case Talisman(enumParam47):
                    var13 = enumParam47;
                case BagItem(enumParam48):
                    var13 = enumParam48;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam49):
                    var13 = enumParam49;
                case PreciousLoot(enumParam50):
                    var13 = enumParam50;
                case Meta(enumParam51):
                    var13 = enumParam51;
                case Perk(enumParam52):
                    var13 = enumParam52;
                case Skin(enumParam53):
                    var13 = enumParam53;
                case Head(enumParam54):
                    var13 = enumParam54;
                case Aspect(enumParam55):
                    var13 = enumParam55;
                case BossRushStatueUnlock(enumParam56):
                    var13 = enumParam56;
            }
            item3._itemData = dataItem.byId.get(var13);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e, this);
            e.setAffectS(88, cast(inf.props.duration, Float), dotDmg, null);
        }
    }
}
