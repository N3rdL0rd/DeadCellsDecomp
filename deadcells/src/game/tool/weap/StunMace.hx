// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class StunMace extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        var owner2: en.Hero = this.owner;
        var var49: Float = 0.2 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var54: Int = (var49 > 0.0 ? 1 : -1);
            var var62: Float = 0.5 + (owner2.dx + owner2.bdx + (var49 < 0.0 ? -var49 : var49)) * 5.0;
            var var64: Float;
            if (owner2.get_pf() == null) {
                var64 = 0.0;
            } else {
                var var68: Float;
                var68 = owner2.cx + owner2.xr;
                var var70: Int;
                if (var54 == -1) {
                    var70 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var70 = pf.left + pf.wid - 1 + 1;
                }
                var var77: Float;
                var77 = var68 - var70;
                var64 = (var77 < 0.0 ? -var77 : var77);
            }
            if (var62 < var64) {
                (cast owner2 : Entity).bump(var49, 0.0, true);
            }
        }
        if (super.get_cycle() == 0 || super.get_cycle() == 2) {
            this.owner.breakBreakableGround(this.owner.cx + this.owner.dir * 3, this.owner.cy);
            if (super.checkGroundHit(3)) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var owner4: en.Hero;
                owner4 = this.owner;
                this.owner._level.fx.groundStones((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24 * 3, (owner4.cy + owner4.yr) * 24.0, null, null);
            }
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var30: String;
            switch (kind2) {
                case Weapon(enumParam144):
                    var30 = enumParam144;
                case Active(enumParam145):
                    var30 = enumParam145;
                case Talisman(enumParam146):
                    var30 = enumParam146;
                case BagItem(enumParam147):
                    var30 = enumParam147;
                case __D_Passive:
                    var30 = null;
                case Consumable(enumParam148):
                    var30 = enumParam148;
                case PreciousLoot(enumParam149):
                    var30 = enumParam149;
                case Meta(enumParam150):
                    var30 = enumParam150;
                case Perk(enumParam151):
                    var30 = enumParam151;
                case Skin(enumParam152):
                    var30 = enumParam152;
                case Head(enumParam153):
                    var30 = enumParam153;
                case Aspect(enumParam154):
                    var30 = enumParam154;
                case BossRushStatueUnlock(enumParam155):
                    var30 = enumParam155;
            }
            item3._itemData = dataItem.byId.get(var30);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var var136: tool.Team = owner5._team;
            e = var136.opponentsIterator.reset(var136);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var9: Bool;
        if (e.affects[8].length <= 0) {
            var9 = e.affects[15].length > 0 || e.affects[23].length > 0;
        } else {
            var9 = true;
        }
        atk.setTag(2, var9);
        tool.atk.AttackUtils.hit(atk, e);
        var var45: Float = 0.2 * this.owner.dir * e.getDiminishingFactor(52, 2, 10, null);
        e.bump(var45, 0.0, null);
    }
}
