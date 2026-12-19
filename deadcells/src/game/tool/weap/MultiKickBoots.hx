// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class MultiKickBoots extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var bump: Null<Float>;
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            bump = super.get_curSkillInf().props.bump;
        } else {
            bump = cast 0;
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        var owner2: en.Hero = this.owner;
        var var58: Float = (super.isLastCycle() ? 0.5 : 0.75) * cast(bump, Float) * this.owner.dir;
        var var16: Float;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var62: Int = (var58 > 0.0 ? 1 : -1);
            var var68: Float = 0.5 + (owner2.dx + owner2.bdx + (var58 < 0.0 ? -var58 : var58)) * 5.0;
            var var69: Float;
            if (owner2.get_pf() == null) {
                var69 = 0.0;
            } else {
                var16 = owner2.cx + owner2.xr;
                var var73: Int;
                if (var62 == -1) {
                    var73 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var73 = pf.left + pf.wid - 1 + 1;
                }
                var var80: Float;
                var80 = var16 - var73;
                var69 = (var80 < 0.0 ? -var80 : var80);
            }
            if (var68 < var69) {
                owner2.bump(var58, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var85: tool.Team = owner3._team;
            e = var85.opponentsIterator.reset(var85);
        }
        var e1: Entity;
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (super.isLastCycle()) {
            var fx2: Fx = this.owner._level.fx;
            var var96: tool.Area;
            if (this.areas != null) {
                var96 = this.areas[super.get_cycle()];
            } else {
                var96 = null;
            }
            var var98: Float;
            if (var96.relativeTo == null) {
                var98 = var96.x;
            } else {
                var relativeTo2: Entity;
                relativeTo2 = var96.relativeTo;
                var98 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + var96.x * var96.relativeTo.dir;
            }
            var var36: tool.Area;
            if (this.areas != null) {
                var36 = this.areas[super.get_cycle()];
            } else {
                var36 = null;
            }
            var var118: Float;
            if (var36.relativeTo == null) {
                var118 = var36.y;
            } else {
                if (var36.relativeTo.affects[0].length > 0) {
                    var relativeTo3: Entity;
                    relativeTo3 = var36.relativeTo;
                    var118 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - var36.relativeTo.hei * 0.5 + var36.y;
                } else {
                    var relativeTo4: Entity;
                    relativeTo4 = var36.relativeTo;
                    var118 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + var36.y;
                }
            }
            var var37: tool.Area;
            if (this.areas != null) {
                var37 = this.areas[super.get_cycle()];
            } else {
                var37 = null;
            }
            fx2.kickShockWave(var98, var118, var37.widPx / 24.0 * 24.0 * 0.5, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
            var owner4: en.Hero = this.owner;
            if (owner4._team == null) {
                e = null;
            } else {
                var var163: tool.Team;
                var163 = owner4._team;
                e = var163.opponentsIterator.reset(var163);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (super.canHit(e1, null)) {
                    e1.setAffectS(17, 3.0);
                    var16 = Const.scaleHeroValueToTier(this.itemInf.props.power2, this.owner.getRelevantTierFor(this.item));
                    var16 *= 1.0 + this.item.getDamageBonus();
                    e1.setAffectS(104, 0.66, var16, null);
                    var owner5: en.Hero;
                    owner5 = this.owner;
                    var var184: Float;
                    var184 = cast(bump, Float);
                    var var185: Int;
                    if (e1 == null) {
                        var185 = owner5.dir;
                    } else {
                        var185 = ((e1.cx + e1.xr) * 24.0 < (owner5.cx + owner5.xr) * 24.0 ? -1 : 1);
                    }
                    var var205: Float;
                    var205 = var184 * var185 * e1.getDiminishingFactor(42, 5, 40, null);
                    e1.bump(var205, 0.0, null);
                }
            }
            var owner6: en.Hero = this.owner;
            var var213: tool.Area;
            if (this.areas != null) {
                var213 = this.areas[super.get_cycle()];
            } else {
                var213 = null;
            }
            owner6.tryToKickGrenades(var213, this.item, (0.85 + Math.random() * 0.29999999999999993) * cast(bump, Float), this.owner.getRelevantTierFor(this.item), null, null);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var bump: Null<Float>;
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            bump = super.get_curSkillInf().props.bump;
        } else {
            bump = cast 0;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (!super.isLastCycle()) {
            var owner2: en.Hero = this.owner;
            var var35: Float = cast(bump, Float);
            var var36: Int;
            if (e == null) {
                var36 = owner2.dir;
            } else {
                var36 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
            }
            var var50: Float = var35 * var36 * e.getDiminishingFactor(42, 5, 40, null);
            e.bump(var50, (bump != (cast 0) ? -0.15 : 0.0), null);
        } else {
            if (atk.hasAffix("SuperBump")) {
                var var59: Float;
                var59 = cast(bump, Float) * cast((cast Data.affix.byId.get("SuperBump") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.multiplier, Float);
                var owner3: en.Hero;
                owner3 = this.owner;
                var var61: Int;
                if (e == null) {
                    var61 = owner3.dir;
                } else {
                    var61 = ((e.cx + e.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1);
                }
                var var80: Float;
                var80 = var59 * var61 * e.getDiminishingFactor(42, 5, 40, null);
                var var94: Float;
                var94 = (bump != (cast 0) ? -0.15 : 0.0) * cast((cast Data.affix.byId.get("SuperBump") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.radius, Float);
                e.bump(var80, var94, null);
            }
        }
        if (atk.isSuccess() && super.get_curSkillInf().props.duration != null) {
            e.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(42, 5, 40, null));
        }
    }
}
