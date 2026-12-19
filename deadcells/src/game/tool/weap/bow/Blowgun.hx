// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Blowgun extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootX(): Float {
        return this.owner.get_headX();
    }

    public override function get_shootY(): Float {
        return this.owner.get_headY();
    }

    public function getAnimRatioFromAng(ang: Float): Float {
        var var3: Float;
        if (this.owner.dir == 1) {
            var3 = 0.0;
        } else {
            var3 = Math.PI;
        }
        var var8: Float = ang;
        while (var8 < -3.141592653589793) {
            var8 += 6.283185307179586;
        }
        while (var8 > 3.141592653589793) {
            var8 -= 6.283185307179586;
        }
        var var19: Float = var3;
        while (var19 < -3.141592653589793) {
            var19 += 6.283185307179586;
        }
        while (var19 > 3.141592653589793) {
            var19 -= 6.283185307179586;
        }
        var var25: Float = var8 - var19;
        while (var25 < -3.141592653589793) {
            var25 += 6.283185307179586;
        }
        while (var25 > 3.141592653589793) {
            var25 -= 6.283185307179586;
        }
        var dist: Float = (var25 < 0.0 ? -var25 : var25);
        return (ang > 0.0 ? 1 : -1) * dist / Math.PI + 0.5;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId + (this.owner.affects[0].length > 0 ? "Crouch" : ""), null, null);
            var var18: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var18 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var18 = 1.0;
            }
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = var18;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var rcase: Float = (cast 11) * 1.5;
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.removeIf(function(e: Entity): Bool {
        var dir2: Int;
        var var7: Int;
        if (!Std.is(e, en.inter.Door) && !Std.is(e, en.inter.HiddenBlock)) {
            var arg0Owner: en.Hero = this.owner;
            dir2 = arg0Owner.dir;
            if (e == null) {
                var7 = arg0Owner.dir;
            } else {
                var7 = ((e.cx + e.xr) * 24.0 < (arg0Owner.cx + arg0Owner.xr) * 24.0 ? -1 : 1);
            }
        } else {
            return true;
        }
        return dir2 != var7;
    });
        th.filterByDistance(rcase * 2.0, null, null);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, false, null);
        var var76: Null<Float> = 1.6;
        if (var76 == null) {
            var76 = 1.0;
        }
        th.closestTo(th.owner, rcase * 2.0, var76);
        th.importantMob(2.0);
        th.is(en.Mob, cast 10);
        var t: Entity = th.getBest();
        var ang: Float;
        if (t == null) {
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
        } else {
            var owner3: en.Hero = this.owner;
            var var88: Float;
            if (t == null) {
                var88 = 0.0;
            } else {
                var88 = Math.atan2((t.cy + t.yr) * 24.0 - t.hei * 0.5 - owner3.get_shootY(), (t.cx + t.xr) * 24.0 - owner3.get_shootX());
            }
            ang = var88;
        }
        var owner4: en.Hero = this.owner;
        var createFromHeroWeapon2: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var108: Null<Float> = this.itemInf.props.speed;
        if (var108 == null) {
            var108 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner4, createFromHeroWeapon2, ang, var108, "smallArrow");
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = rcase * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().props.color, Int), 0.8, null);
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "blowdart") {
            bSpr.groupName = "blowdart";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var40: LibGroup;
            if (groupName2 == null) {
                var40 = lib3.currentGroup;
            } else {
                var40 = lib3.groups.get(groupName2);
            }
            bSpr.group = var40;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var144: LibGroup;
            if (groupName3 == null) {
                var144 = lib2.currentGroup;
            } else {
                var144 = lib2.groups.get(groupName3);
            }
            var var45: FrameData;
            if (var144 == null) {
                var45 = null;
            } else {
                var45 = var144.frames[0];
            }
            bSpr.frameData = var45;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var186: Null<Float> = cast 2;
        if (var186 == null) {
            var186 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2 * cast(var186, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        if (a.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
            e.setAffectS(90, cast(this.itemInf.props.duration, Float), dotDmg, null);
        }
    };
        b.beforeHit = (e, a) -> a.setTag(2, Std.is(e, en.Mob) && this.owner.isBehind(e) && (cast e : en.Mob).canBeBackStabbed());
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        this.owner._level.fx.sonicShoot(this.owner.get_headX() + Math.cos(ang) * 15.0, this.owner.get_headY() + Math.sin(ang) * 15.0, ang, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int), 48.0, 0.8, null, null);
        super.playReleaseSfx(null, null, false, null, null);
        if (!this.cd.fastCheck.exists(1522532352)) {
            var ratio: Float = this.getAnimRatioFromAng(ang);
            var setPlayRatio2: AnimManager = this.owner.spr.get_anim().play("blowgunAtkShoot", null, null).setPlayRatio(ratio);
            if (!setPlayRatio2.destroyed && setPlayRatio2.stack.length > 0) {
                setPlayRatio2.stack[setPlayRatio2.stack.length - 1].speed = 0.0;
            }
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.owner.spr.groupName == "blowgunAtkShoot" && !this.owner.controlsLocked()) {
            this.owner.spr.get_anim().stopWithStateAnims();
        }
    }
}
