// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.misc.Bresenham;

class VampireKiller extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackDealtSignal.remove(this.onOwnerAttackDealt);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null, false, null, null);
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.6);
        if (super.get_cycle() == 2) {
            this.owner._level.viewport.shakeS(0.5, 1.1, 0.2);
            var map2: LevelMap = this.owner._level.map;
            var owner4: en.Hero = this.owner;
            var var68: Int = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0 + this.owner.dir * 4);
            var owner5: en.Hero = this.owner;
            var var78: Int = Std.int((owner5.cy + owner5.yr) * 24.0 / 24.0);
            if (var68 < 0 || var68 >= map2.wid || var78 < 0 || var78 >= map2.hei || map2.collisions[var68 + var78 * map2.wid] & 1 != 0) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var owner3: en.Hero;
                owner3 = this.owner;
                this.owner._level.fx.stoneExplosion((owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 4 * 24, (owner3.cy + owner3.yr) * 24.0, 24.0, 3355443, false, null);
            }
        }
        var owner6: en.Hero = this.owner;
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var var119: Float = ownerDir * propsBump;
        if (owner6.life > 0 && !owner6.destroyed) {
            var var124: Int = (var119 > 0.0 ? 1 : -1);
            var var134: Float = 0.5 + (owner6.dx + owner6.bdx + (var119 < 0.0 ? -var119 : var119)) * 5.0;
            var var136: Float;
            if (owner6.get_pf() == null) {
                var136 = 0.0;
            } else {
                var var140: Float;
                var140 = owner6.cx + owner6.xr;
                var var143: Int;
                if (var124 == -1) {
                    var143 = owner6.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner6.get_pf();
                    var143 = pf.left + pf.wid - 1 + 1;
                }
                var var151: Float;
                var151 = var140 - var143;
                var136 = (var151 < 0.0 ? -var151 : var151);
            }
            if (var134 < var136) {
                (cast owner6 : Entity).bump(var119, 0.0, true);
            }
        }
        this.owner.tryToPlayAtkSound();
        var anyHit: Bool = false;
        var owner7: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner7._team == null) {
            e = null;
        } else {
            var var158: tool.Team = owner7._team;
            e = var158.opponentsIterator.reset(var158);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1, super.get_cycle());
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnAttackAnim(s, cinf);
        if (super.get_cycle() == 2) {
            var owner2: en.Hero = this.owner;
            var var21: Float = this.owner.dir * 0.2;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var24: Int;
                var24 = (var21 > 0.0 ? 1 : -1);
                var var32: Float;
                var32 = 0.5 + (owner2.dx + owner2.bdx + (var21 < 0.0 ? -var21 : var21)) * 5.0;
                var var34: Float;
                if (owner2.get_pf() == null) {
                    var34 = 0.0;
                } else {
                    var var38: Float;
                    var38 = owner2.cx + owner2.xr;
                    var var40: Int;
                    if (var24 == -1) {
                        var40 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var40 = pf.left + pf.wid - 1 + 1;
                    }
                    var var47: Float;
                    var47 = var38 - var40;
                    var34 = (var47 < 0.0 ? -var47 : var47);
                }
                if (var32 < var34) {
                    (cast owner2 : Entity).bump(var21, 0.0, true);
                }
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(7);
        atk.setTag(2, e.affects[88].length > 0);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var var30: Float = atk.dirSourceToTarget() * 0.1 * e.getDiminishingFactor(54, 3, 6, null);
            e.bump(var30, 0.0, null);
        }
    }

    public function onOwnerAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if ((atk.sourceWeapon == this || atk.sourceItem == this.item) && Std.is(target, en.Mob) && target.life <= 0) {
            var au = this.owner._level.lAudio;
            var loader = hxd.Res.get_loader();
            au.playEvent((cast loader.loadCache("sfx/weapon/purpleDLC_vampireKiller_kill.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            Bresenham.iterateDisc(target.cx, target.cy, Std.int(cast(this.itemInf.props.range, Float)), (this_, x) -> {
        this.owner._level.addAreaAffectS(this_, x, (0.8 + Math.random() * 0.19999999999999996) * cast(this.itemInf.props.aoeDuration, Float), 94, cast(this.itemInf.props.duration, Float), Const.scaleHeroValueToTier(this.itemInf.props.dps, atk.sourceTier), null);
        this.owner._level.addAreaAffectS(this_, x, (0.8 + Math.random() * 0.19999999999999996) * cast(this.itemInf.props.aoeDuration, Float), 88, cast(this.itemInf.props.duration, Float), Const.scaleHeroValueToTier(this.itemInf.props.dps, atk.sourceTier), null);
        return;
    });
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
