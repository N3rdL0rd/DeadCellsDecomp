// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class MachetePistol extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.isLastCycle()) {
            this.owner._level.viewport.bumpDir(-this.owner.dir, 1.25);
            this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
            var owner2: en.Hero = this.owner;
            var var40: Float = 0.1 * -this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var44: Int;
                var44 = (var40 > 0.0 ? 1 : -1);
                var var52: Float;
                var52 = 0.5 + (owner2.dx + owner2.bdx + (var40 < 0.0 ? -var40 : var40)) * 5.0;
                var var54: Float;
                if (owner2.get_pf() == null) {
                    var54 = 0.0;
                } else {
                    var var58: Float;
                    var58 = owner2.cx + owner2.xr;
                    var var60: Int;
                    if (var44 == -1) {
                        var60 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var60 = pf.left + pf.wid - 1 + 1;
                    }
                    var var67: Float;
                    var67 = var58 - var60;
                    var54 = (var67 < 0.0 ? -var67 : var67);
                }
                if (var52 < var54) {
                    (cast owner2 : Entity).bump(var40, 0.0, true);
                }
            }
        } else {
            this.owner._level.viewport.bumpDir(-this.owner.dir, 0.65);
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var80: tool.Team = owner3._team;
            e = var80.opponentsIterator.reset(var80);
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

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            super.stopCritFeedback();
        }
        return super.set_cycle(v);
    }

    public override function incrementCycle(): Void {
        super.incrementCycle();
        if (super.isLastCycle()) {
            super.setCritFeedback(cast 99999);
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.isLastCycle());
        atk.setTag(7, super.isLastCycle());
        if (Std.is(e, en.Mob) && super.isLastCycle()) {
            (cast e : en.Mob).onBodyPartCreated = (this_) -> {
        var owner2: en.Hero;
        var var4: Int;
        var var21: Float;
        var var32: tool.weap.MachetePistol;
        var itemInf2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var distance2: Null<Float>;
        for (parts in (cast this_ : Array<en.BodyPart>)) {
            owner2 = this.owner;
            if (e == null) {
                var4 = owner2.dir;
            } else {
                var21 = owner2.cx + owner2.xr;
                var4 = ((e.cx + e.xr) * 24.0 < var21 * 24.0 ? -1 : 1);
            }
            var32 = this;
            itemInf2 = var32.itemInf;
            itemInfProps = var32.itemInf.props;
            distance2 = itemInfProps.distance;
            parts.dx = var4 * cast(itemInfProps.distance, Float) * (0.07 + Math.random() * 0.07999999999999999);
        }
        return;
    };
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.isLastCycle()) {
            var var37: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
            e.bump(var37, -0.2, null);
            e.setAffectS(8, cast(super.get_curSkillInf().props.duration2, Float));
            var fireDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps2, e, null);
            e.setAffectS(88, cast(this.itemInf.props.duration, Float), fireDmg, null);
        }
    }
}

class Pistol extends tool.weap.MachetePistol {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        super.setCritFeedback(cast 99999);
    }
}
