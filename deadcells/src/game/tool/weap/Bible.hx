// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;

class Bible extends tool.Cooldown.Weapon {
    public var canThrow: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.canThrow = false;
        super(o, i);
        Assets.lib.get("atlas/bibleRigged.atlas");
    }

    public override function get_shootX(): Float {
        var shootX: Float = this.owner.get_shootX();
        var ownerDir: Int = this.owner.dir;
        var propsOffsetX: Float = cast(super.get_curSkillInf().props.offsetX, Float);
        return shootX + ownerDir * propsOffsetX;
    }

    public override function get_shootY(): Float {
        return this.owner.get_shootY() + cast(super.get_curSkillInf().props.offsetY, Float);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null, false, null, null);
        var bumpForce: Null<Float> = super.get_curSkillInf().props.bump;
        if (bumpForce != null) {
            var owner2: en.Hero = this.owner;
            var var48: Float = cast(bumpForce, Float) * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var51: Int;
                var51 = (var48 > 0.0 ? 1 : -1);
                var var59: Float;
                var59 = 0.5 + (owner2.dx + owner2.bdx + (var48 < 0.0 ? -var48 : var48)) * 5.0;
                var var61: Float;
                if (owner2.get_pf() == null) {
                    var61 = 0.0;
                } else {
                    var var65: Float;
                    var65 = owner2.cx + owner2.xr;
                    var var67: Int;
                    if (var51 == -1) {
                        var67 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var67 = pf.left + pf.wid - 1 + 1;
                    }
                    var var74: Float;
                    var74 = var65 - var67;
                    var61 = (var74 < 0.0 ? -var74 : var74);
                }
                if (var59 < var61) {
                    (cast owner2 : Entity).bump(var48, 0.0, true);
                }
            }
        }
        if (super.get_cycle() == 0) {
            this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.7);
            this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.7);
            this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.7);
            this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.7);
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.9);
        } else {
            if (super.get_cycle() == 1) {
                this.canThrow = false;
                this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.6);
                this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.6);
                this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.6);
                this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.6);
                this.owner._level.viewport.shakeS(0.6, 1.3, 0.25);
            } else {
                if (super.get_cycle() == 2) {
                    this.throwBible(null);
                    if (this.item.hasAffix("DoubleBullets")) {
                        this.throwBible(1.5 * Math.PI);
                    }
                    var a: AnimManager;
                    a = this.owner.spr.get_anim().play(super.get_curSkillInf().props.altAnim, null, null);
                }
            }
        }
        var anyHit: Bool = false;
        this.owner.tryToPlayAtkSound();
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var258: tool.Team = owner3._team;
            e = var258.opponentsIterator.reset(var258);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1, super.get_cycle());
                anyHit = true;
                if (super.get_cycle() == 1 && (Std.is(e1, en.Mob) && !(cast e1 : en.Mob).isTrashMob() || Std.is(e1, en.inter.Door))) {
                    this.canThrow = true;
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function incrementCycle(): Void {
        if (super.isLastCycle() || (super.get_cycle() == 1 && !this.canThrow)) {
            super.set_cycle(0);
        } else {
            var weapon = this;
            weapon.set_cycle(weapon.get_cycle() + 1);
        }
    }

    public function throwBible(ang: Null<Float>): Void {
        if (ang == null) {
            ang = Math.PI / 2.0;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, true);
        atk.setTag(14, true);
        atk.setTag(7, true);
        atk.setTag(5, true);
        atk.setTag(4, true);
        atk.setTag(15, true);
        atk.setTag(28, true);
        var b: en.bu.BibleBullet = new en.bu.BibleBullet(this.owner, atk, cast(ang, Float), this.owner.dir);
        b.init();
        b.initOrigin(this.get_shootX(), this.get_shootY());
        b.pierceCount += 99999;
        b.maxDist = 2399976.0;
        b.ignoreWalls = true;
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
