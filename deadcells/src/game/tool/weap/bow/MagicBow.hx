// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MagicBow extends tool.weap.BaseBow {
    public var hitEntityIds: Array<Int>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hitEntityIds = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        super(o, i);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        this.owner._level.viewport.bumpDir(-this.owner.dir, cast 1);
        var arrowCount: Int = (cast(this.itemInf.props.count, Int) : Int) * (this.item.hasAffix("DoubleBullets") ? 2 : 1);
        var range: Null<Float> = this.itemInf.props.range;
        var dist: Null<Float> = this.itemInf.props.distance;
        var speed: Null<Float> = this.itemInf.props.speed;
        var homingAngle: Null<Float> = this.itemInf.props.limit;
        var comboBuffMultiplier: Null<Float> = this.itemInf.props.buff;
        var spreadAngle: Null<Float> = this.itemInf.props.ang;
        var spreadPosOffset: Null<Float> = this.itemInf.props.offsetY;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var i: Int = 0;
        var hitEntityIds2: Array<Int> = this.hitEntityIds;
        (cast hitEntityIds2.splice(0, hitEntityIds2.length) : Array<Int>);
        var arrowsToShoot: Float = (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo ? arrowCount : Math.min(arrowCount, this.item.ammo));
        while (i < arrowsToShoot) {
            if (!super.consumeAmmo()) {
                break;
            }
            var spreadStartAngle: Float = (arrowsToShoot - 1.0) * cast(spreadAngle, Float) / 2.0;
            var var36: Null<Float> = speed;
            if (speed == null) {
                var36 = 1.0;
            }
            var bullet: en.bu.MagicBowArrow = new en.bu.MagicBowArrow(this.owner, atk, (this.owner.dir == 1 ? 0.0 : 3.14) - spreadStartAngle + cast(spreadAngle, Float) * i, cast(range, Float), cast(dist, Float), cast(homingAngle, Float), var36);
            bullet.init();
            var halfOffset: Float = (arrowsToShoot - 1.0) * cast(spreadPosOffset, Float) / 2.0;
            bullet.shootFromWeapon(this, 0.0, (-halfOffset + cast(spreadPosOffset, Float) * i) * this.owner.dir);
            bullet.maxDist = (cast 11) * 24.0;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var var47: en.BulletTail = en.BulletTail.Line((cast(curSkillInf.glowColor, Int)), 0.3, null);
            bullet.tail = var47;
            var bulletSpr: HSprite = bullet.spr;
            var rtVisualLibrary40:SpriteLib = null;
            var rtVisualFrame40:Int = 0;
            if (rtVisualLibrary40 != null) {
                if (rtVisualLibrary40.pages == null || rtVisualLibrary40.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bulletSpr.allocated && bulletSpr.lib != null) {
                    bulletSpr.lib.removeChild(bulletSpr);
                }
                bulletSpr.lib = rtVisualLibrary40;
                if (bulletSpr.allocated) {
                    bulletSpr.lib.addChild(bulletSpr);
                }
                if (bulletSpr.pivot.isUndefined) {
                    var pivot2: SpritePivot = bulletSpr.pivot;
                    pivot2.centerFactorX = bulletSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bulletSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if ("magicalArrow" != bulletSpr.groupName) {
                bulletSpr.groupName = "magicalArrow";
            }
            if (!bulletSpr.destroyed && bulletSpr.lib != null && bulletSpr.groupName != null) {
                var lib3: SpriteLib = bulletSpr.lib;
                var groupName2: String = bulletSpr.groupName;
                var var58: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bulletSpr.group = var58;
                var lib2: SpriteLib = bulletSpr.lib;
                var groupName3: String = bulletSpr.groupName;
                var var169: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var var63: FrameData = (var169 == null ? null : var169.frames[rtVisualFrame40]);
                bulletSpr.frameData = var63;
                if (bulletSpr.frameData == null) {
                    throw 'Unknown frame: ${bulletSpr.groupName}(${rtVisualFrame40})';
                }
                if (bulletSpr.rawTile == null) {
                    bulletSpr.rawTile = bulletSpr.lib.pages[bulletSpr.frameData.page].clone();
                } else {
                    bulletSpr.rawTile.setTexture(bulletSpr.lib.pages[bulletSpr.frameData.page].innerTex);
                }
                if (bulletSpr.lastPage != bulletSpr.frameData.page && bulletSpr.onPageChange != null) {
                    bulletSpr.onPageChange();
                }
                bulletSpr.lastPage = bulletSpr.frameData.page;
                bulletSpr.setFrame(rtVisualFrame40);
            } else {
                bulletSpr.setEmptyTexture();
            }
            var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor5: Int = cast(curSkillInf2.glowColor, Int);
            var var210: Null<Float> = cast 2;
            if (var210 == null) {
                var210 = 1.0;
            }
            bullet.removeAllLights(true);
            var var216: Float = 0.9 + Math.random() * 0.20000000000000007;
            bullet.createLight(glowColor5, 1.2 * cast(var210, Float), 5.0 * var216, 0.35);
            bullet.hitLightIntensity = 1.0 / arrowCount;
            var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            bullet.setGlowColor(cast(curSkillInf3.glowColor, Int), null, null, null);
            bullet.beforeHit = (this_, entity) -> {
        var var19: Float;
        var var30: Float;
        var hitCount: Int = 0;
        for (id in this.hitEntityIds) {
            if (id == this_.__uid) {
                var propsCount: Int = cast(this.itemInf.props.count, Int);
                if (propsCount >= hitCount) {
                    hitCount++;
                }
            }
        }
        var dmgPower: Dynamic = entity.baseDmg;
        var dmgRng: libs.Rand = null;
        var dmgDet: Bool = false;
        var var19: Float;
        if (dmgPower == null) {
            var19 = 0.0;
        } else {
            switch (Type.typeof(dmgPower)) {
                case TInt, TFloat:
                    var19 = cast(dmgPower, Float);
                case TBool:
                    var19 = (cast(dmgPower, Bool) == true ? 1.0 : 0.0);
                case TClass(dmgCls):
                    if (dmgCls != hl.types.ArrayBase) {
                        if (dmgCls != String) {
                            var19 = 0.0;
                        } else {
                            var19 = cast(Std.parseInt("0x" + ((dmgPower == null ? null : Std.string(dmgPower))).substr(1, 999)), Int);
                        }
                    } else {
                        var dmgArr: Array<Float> = dmgPower;
                        if (dmgArr.length == 1) {
                            if (dmgDet || Cdb.NO_RANDOM) {
                                var19 = dmgArr[0];
                            } else {
                                var dmgBase: Float = dmgArr[0];
                                var dmgFactor: Float;
                                if (dmgRng == null) {
                                    dmgFactor = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    dmgFactor = 0.9 + dmgRng.rand() * 0.20000000000000007;
                                }
                                var dmgVal: Float;
                                dmgVal = dmgBase * dmgFactor;
                                var19 = ((Type.typeof(dmgArr[0]) == Type.ValueType.TInt ? Std.int((dmgVal > 0.0 ? dmgVal + 0.5 : (dmgVal < 0.0 ? dmgVal - 0.5 : 0.0))) : dmgVal));
                            }
                        } else {
                            if (dmgDet) {
                                var19 = (dmgArr[0] + dmgArr[1]) * 0.5;
                            } else {
                                if (dmgRng == null) {
                                    var dmgLo: Float;
                                    dmgLo = dmgArr[0];
                                    var dmgHi: Float = dmgArr[1];
                                    var19 = dmgLo + Math.random() * (dmgHi - dmgLo);
                                } else {
                                    var dmgLow: Float;
                                    dmgLow = dmgArr[0];
                                    var19 = dmgLow + dmgRng.rand() * (dmgArr[1] - dmgLow);
                                }
                            }
                        }
                    }
                default:
                    var19 = 0.0;
            }
        }
        entity.overrideBaseDamage(var19 * Math.pow(cast(comboBuffMultiplier, Float), hitCount));
        return;
    };
            var var232: ((Entity, tool.atk.AttackData) -> Void) = (this_, entity) -> {
        this.hitEntityIds.push(this_.__uid);
        if (entity != null && entity.hitResult == HitResult.Miss) {
            bullet.disableTracking();
        }
        return;
    };
            bullet.onBulletHit = var232;
            if (bulletsOut != null) {
                bulletsOut.push(bullet);
            }
            var fx2: Fx = this.owner._level.fx;
            fx2.shoot((super.get_shootX()), (super.get_shootY()), ((this.owner.dir == 1 ? 0.0 : 3.14)), (bullet.getTailColor()));
            i++;
        }
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
    }
}
