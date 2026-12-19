// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class DualBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        this.owner._level.viewport.bumpDir(-this.owner.dir, cast 1);
        var item2: tool.InventItem = this.item;
        var var17: String;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam401):
                    var17 = enumParam401;
                case Active(enumParam402):
                    var17 = enumParam402;
                case Talisman(enumParam403):
                    var17 = enumParam403;
                case BagItem(enumParam404):
                    var17 = enumParam404;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam405):
                    var17 = enumParam405;
                case PreciousLoot(enumParam406):
                    var17 = enumParam406;
                case Meta(enumParam407):
                    var17 = enumParam407;
                case Perk(enumParam408):
                    var17 = enumParam408;
                case Skin(enumParam409):
                    var17 = enumParam409;
                case Head(enumParam410):
                    var17 = enumParam410;
                case Aspect(enumParam411):
                    var17 = enumParam411;
                case BossRushStatueUnlock(enumParam412):
                    var17 = enumParam412;
            }
            item2._itemData = dataItem.byId.get(var17);
        }
        var n: Int = (cast(item2._itemData.props.count, Int) : Int) * (this.item.hasAffix("DoubleBullets") ? 2 : 1);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var power3: Dynamic = super.get_curSkillInf().power;
        var var109: Float;
        var var40: Float;
        var var41: Float;
        if (power3 == null) {
            var109 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power3);
            switch (typeof2) {
                case TInt, TFloat:
                    var109 = cast(power3, Float);
                case TBool:
                    var109 = (cast(power3, Bool) == true ? 1.0 : 0.0);
                case TClass(var33):
                    if (var33 != hl.types.ArrayBase) {
                        if (var33 != String) {
                            var109 = 0.0;
                        } else {
                            var var205: String;
                            if (power3 == null) {
                                var205 = null;
                            } else {
                                var205 = Std.string(power3);
                            }
                            var17 = var205.substr(1, 999);
                            var109 = cast(Std.parseInt("0x" + var17), Int);
                        }
                    } else {
                        var var36: Array<Float>;
                        var36 = power3;
                        if (var36.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var124: Float;
                                var124 = var36[0];
                                if (null == null) {
                                    var40 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var41 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var41;
                                    var40 = 0.9 + ((Std.int(var41) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var41 = var124 * var40;
                                var var154: Float;
                                if (Type.typeof(var36[0]) == Type.ValueType.TInt) {
                                    var154 = Std.int((var41 > 0.0 ? var41 + 0.5 : (var41 < 0.0 ? var41 - 0.5 : 0.0)));
                                } else {
                                    var154 = var41;
                                }
                                var109 = var154;
                            } else {
                                var109 = var36[0];
                            }
                        } else {
                            if (false) {
                                var109 = (var36[0] + var36[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var170: Float;
                                    var170 = var36[0];
                                    var109 = var170 + Math.random() * (var36[1] - var170);
                                } else {
                                    var var184: Float;
                                    var184 = var36[0];
                                    var40 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var40;
                                    var109 = var184 + ((Std.int(var40) & 1073741823) : Int) % 10007 / 10007.0 * (var36[1] - var184);
                                }
                            }
                        }
                    }
                default:
                    var109 = 0.0;
            }
        }
        atk.overrideBaseDamage(var109 / n);
        var i: Int = 0;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam413):
                    var17 = enumParam413;
                case Active(enumParam414):
                    var17 = enumParam414;
                case Talisman(enumParam415):
                    var17 = enumParam415;
                case BagItem(enumParam416):
                    var17 = enumParam416;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam417):
                    var17 = enumParam417;
                case PreciousLoot(enumParam418):
                    var17 = enumParam418;
                case Meta(enumParam419):
                    var17 = enumParam419;
                case Perk(enumParam420):
                    var17 = enumParam420;
                case Skin(enumParam421):
                    var17 = enumParam421;
                case Head(enumParam422):
                    var17 = enumParam422;
                case Aspect(enumParam423):
                    var17 = enumParam423;
                case BossRushStatueUnlock(enumParam424):
                    var17 = enumParam424;
            }
            item3._itemData = dataItem2.byId.get(var17);
        }
        var dist: Null<Float> = item3._itemData.props.range;
        while (i < n) {
            if (!super.consumeAmmo()) {
                break;
            }
            var owner2: Entity = this.owner;
            var var243: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var41 = 0.1 * i / (n - 1);
            var40 = 1.0 + var41;
            var41 = Math.random();
            var41 *= 0.06;
            var40 += var41;
            var var48: Null<Float> = var40;
            if (var48 == null) {
                var48 = 1.0;
            }
            var b: en.Bullet = new en.Bullet(owner2, atk, var243, var48, "smallArrow");
            b.init();
            b.enableHeroFalling(null);
            var40 = cast 0;
            var41 = 5.0 - cast(dist, Float) * 0.5;
            var41 += cast(dist, Float) * i / (n - 1);
            b.shootFromWeapon(this, var40, var41);
            b.maxDist = (cast 11) * 24.0;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor2: Null<Int> = curSkillInf.glowColor;
            var glowColor3: Int = cast(curSkillInf.glowColor, Int);
            var var54: en.BulletTail = en.BulletTail.Line(glowColor3, 0.3, null);
            b.tail = var54;
            var bSpr: HSprite = b.spr;
            var var272: String = (super.isLastCycle() ? "markArrow" : "smallBolt");
            var lib2: SpriteLib = bSpr.lib;
            if (var272 == null || 0 < 0 || !lib2.groups.exists(var272) || (lib2.groups.get(var272) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + var272;
            }
            var var281: LibGroup;
            if (var272 == null) {
                var281 = lib2.currentGroup;
            } else {
                var281 = lib2.groups.get(var272);
            }
            var var286: Int = (Std.random == null ? Std.random : Std.random)(var281.frames.length);
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (var272 == null) {
                    bSpr.groupName = null;
                    bSpr.group = null;
                    bSpr.frameData = null;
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
            if (var272 != null && var272 != bSpr.groupName) {
                bSpr.groupName = var272;
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                var lib4: SpriteLib = bSpr.lib;
                var groupName2: String = bSpr.groupName;
                var var310: LibGroup;
                if (groupName2 == null) {
                    var310 = lib4.currentGroup;
                } else {
                    var310 = lib4.groups.get(groupName2);
                }
                bSpr.group = var310;
                var lib3: SpriteLib = bSpr.lib;
                var groupName3: String = bSpr.groupName;
                var var314: LibGroup;
                if (groupName3 == null) {
                    var314 = lib3.currentGroup;
                } else {
                    var314 = lib3.groups.get(groupName3);
                }
                var var317: FrameData;
                if (var314 == null) {
                    var317 = null;
                } else {
                    var317 = var314.frames[var286];
                }
                bSpr.frameData = var317;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}($var286)';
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
                bSpr.setFrame(var286);
            } else {
                bSpr.setEmptyTexture();
            }
            var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor4: Null<Int> = curSkillInf2.glowColor;
            var glowColor5: Int = cast(curSkillInf2.glowColor, Int);
            var var358: Null<Float> = cast 2;
            if (var358 == null) {
                var358 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(glowColor5, 1.2 * cast(var358, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.hitLightIntensity = 1.0 / n;
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
            var fx2: Fx = this.owner._level.fx;
            var shootX: Float = super.get_shootX();
            var shootY: Float = super.get_shootY();
            var var383: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var tailColor: Int = b.getTailColor();
            fx2.shoot(shootX, shootY, var383, tailColor);
            i++;
        }
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
    }
}
