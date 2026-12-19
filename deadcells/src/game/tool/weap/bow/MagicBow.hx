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
        var arrowsToShoot: Float;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            arrowsToShoot = arrowCount;
        } else {
            arrowsToShoot = Math.min(arrowCount, this.item.ammo);
        }
        while (i < arrowsToShoot) {
            if (!super.consumeAmmo()) {
                break;
            }
            var spreadStartAngle: Float = (arrowsToShoot - 1.0) * cast(spreadAngle, Float) / 2.0;
            var var36: Null<Float> = speed;
            if (speed == null) {
                var36 = 1.0;
            }
            var owner2: en.Hero = this.owner;
            var var122: Float = (this.owner.dir == 1 ? 0.0 : 3.14) - spreadStartAngle;
            var var40: Float = cast(spreadAngle, Float);
            var40 *= i;
            var bullet: en.bu.MagicBowArrow = new en.bu.MagicBowArrow(owner2, atk, var122 + var40, cast(range, Float), cast(dist, Float), cast(homingAngle, Float), var36);
            bullet.init();
            var spreadStartPos: Float = (arrowsToShoot - 1.0) * cast(spreadPosOffset, Float) / 2.0;
            var var128: Float = cast(spreadPosOffset, Float);
            var var45: Float = i;
            bullet.shootFromWeapon(this, 0.0, (-spreadStartPos + var128 * var45) * this.owner.dir);
            bullet.maxDist = (cast 11) * 24.0;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor3: Null<Int> = curSkillInf.glowColor;
            var glowColor4: Int = cast(curSkillInf.glowColor, Int);
            var var47: en.BulletTail = en.BulletTail.Line(glowColor4, 0.3, null);
            bullet.tail = var47;
            var bulletSpr: HSprite = bullet.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bulletSpr.allocated && bulletSpr.lib != null) {
                    bulletSpr.lib.removeChild(bulletSpr);
                }
                bulletSpr.lib = null;
                if (bulletSpr.allocated) {
                    bulletSpr.lib.addChild(bulletSpr);
                }
                if (bulletSpr.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = bulletSpr.pivot;
                    pivot2.centerFactorX = bulletSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bulletSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (bulletSpr.groupName != "magicalArrow") {
                bulletSpr.groupName = "magicalArrow";
            }
            if (!bulletSpr.destroyed && bulletSpr.lib != null && bulletSpr.groupName != null) {
                var lib3: SpriteLib = bulletSpr.lib;
                var groupName2: String = bulletSpr.groupName;
                var var58: LibGroup;
                if (groupName2 == null) {
                    var58 = lib3.currentGroup;
                } else {
                    var58 = lib3.groups.get(groupName2);
                }
                bulletSpr.group = var58;
                var lib2: SpriteLib = bulletSpr.lib;
                var groupName3: String = bulletSpr.groupName;
                var var169: LibGroup;
                if (groupName3 == null) {
                    var169 = lib2.currentGroup;
                } else {
                    var169 = lib2.groups.get(groupName3);
                }
                var var63: FrameData;
                if (var169 == null) {
                    var63 = null;
                } else {
                    var63 = var169.frames[0];
                }
                bulletSpr.frameData = var63;
                if (bulletSpr.frameData == null) {
                    throw 'Unknown frame: ${bulletSpr.groupName}(${0})';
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
                bulletSpr.setFrame(0);
            } else {
                bulletSpr.setEmptyTexture();
            }
            var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor2: Null<Int> = curSkillInf2.glowColor;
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
            var glowColor6: Null<Int> = curSkillInf3.glowColor;
            bullet.setGlowColor(cast(curSkillInf3.glowColor, Int), null, null, null);
            bullet.beforeHit = (this_, entity) -> {
        var propsCount: Int;
        var var19: Float;
        var var37: String;
        var var28: Array<Float>;
        var lib2: Float;
        var var30: Float;
        var var69: Float;
        var fx2: Float;
        var var94: Float;
        var var112: Float;
        var var128: Float;
        var var136: Float;
        var hitCount: Int = 0;
        for (id in this.hitEntityIds) {
            if (id == this_.__uid) {
                propsCount = cast(this.itemInf.props.count, Int);
                if (propsCount >= hitCount) {
                    hitCount++;
                }
            }
        }
        var entityBaseDmg: Dynamic = entity.baseDmg;
        if (entityBaseDmg == null) {
            var19 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(entityBaseDmg);
            switch (typeof2) {
                case TInt, TFloat:
                    var19 = cast(entityBaseDmg, Float);
                case TBool:
                    var19 = (cast(entityBaseDmg, Bool) == true ? 1.0 : 0.0);
                case TClass(hitEntityIds2):
                    if (hitEntityIds2 != hl.types.ArrayBase) {
                        if (hitEntityIds2 != String) {
                            var19 = 0.0;
                        } else {
                            if (entityBaseDmg == null) {
                                var37 = null;
                            } else {
                                var37 = Std.string(entityBaseDmg);
                            }
                            var19 = cast(Std.parseInt("0x" + var37.substr(1, 999)), Int);
                        }
                    } else {
                        var28 = entityBaseDmg;
                        if (var28.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                lib2 = var28[0];
                                if (null == null) {
                                    var30 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var69 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var69;
                                    var30 = 0.9 + ((Std.int(var69) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                fx2 = lib2 * var30;
                                if (Type.typeof(var28[0]) == Type.ValueType.TInt) {
                                    var94 = Std.int((fx2 > 0.0 ? fx2 + 0.5 : (fx2 < 0.0 ? fx2 - 0.5 : 0.0)));
                                } else {
                                    var94 = fx2;
                                }
                                var19 = var94;
                            } else {
                                var19 = var28[0];
                            }
                        } else {
                            if (false) {
                                var19 = (var28[0] + var28[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var112 = var28[0];
                                    var19 = var112 + Math.random() * (var28[1] - var112);
                                } else {
                                    var128 = var28[0];
                                    var136 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var136;
                                    var19 = var128 + ((Std.int(var136) & 1073741823) : Int) % 10007 / 10007.0 * (var28[1] - var128);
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
            var shootX: Float = super.get_shootX();
            var shootY: Float = super.get_shootY();
            var var241: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var tailColor: Int = bullet.getTailColor();
            fx2.shoot(shootX, shootY, var241, tailColor);
            i++;
        }
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
    }
}
