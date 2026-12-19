// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.HSprite;

class SpikedBoots extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnFxFrame(s, cinf);
        var lastFx2: HSprite = this.lastFx;
        var lastFx3: HSprite = this.lastFx;
        lastFx3.posChanged = true;
        lastFx2.posChanged = true;
        var var17: Float;
        if (cinf.props.scale != null && cinf.props.scale != (cast 0)) {
            var17 = cast(cinf.props.scale, Float);
        } else {
            var17 = 1.0;
        }
        lastFx3.scaleX = var17;
        lastFx2.scaleY = var17;
    }

    public override function prepare(attackSpeed: Float): Void {
        super.prepare(attackSpeed);
        if (super.get_cycle() == 2) {
            this.owner.bump(0.0, cast(this.itemInf.props.bump, Float), null);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        var owner2: en.Hero = this.owner;
        var var40: Float = cast(super.get_curSkillInf().props.bump, Float) * 1.5 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var44: Int = (var40 > 0.0 ? 1 : -1);
            var var52: Float = 0.5 + (owner2.dx + owner2.bdx + (var40 < 0.0 ? -var40 : var40)) * 5.0;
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
                owner2.bump(var40, 0.0, true);
            }
        }
        if (super.get_cycle() == 1) {
            this.owner.bump(0.0, -cast(this.itemInf.props.bump, Float), null);
            this.owner.setAffectS(13, 0.75);
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var84: tool.Team = owner3._team;
            e = var84.opponentsIterator.reset(var84);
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
        atk.setTag(2, Std.is(e, en.Mob) && (cast e : en.Mob).hasSkillCharging());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && atk.hasTag(2) && super.get_curSkillInf().props.duration != null) {
            e.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(51, 1, 3, null));
        }
        e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir * e.getDiminishingFactor(50, 5, 40, null), 0.0, null);
    }
}
