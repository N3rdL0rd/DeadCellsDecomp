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
        var dmgPower: Dynamic = super.get_curSkillInf().power;
        var dmgRng: libs.Rand = null;
        var dmgDet: Bool = false;
        var var109: Float;
        if (dmgPower == null) {
            var109 = 0.0;
        } else {
            switch (Type.typeof(dmgPower)) {
                case TInt, TFloat:
                    var109 = cast(dmgPower, Float);
                case TBool:
                    var109 = (cast(dmgPower, Bool) == true ? 1.0 : 0.0);
                case TClass(dmgCls):
                    if (dmgCls != hl.types.ArrayBase) {
                        if (dmgCls != String) {
                            var109 = 0.0;
                        } else {
                            var17 = ((dmgPower == null ? null : Std.string(dmgPower))).substr(1, 999);
                            var109 = cast(Std.parseInt("0x" + var17), Int);
                        }
                    } else {
                        var dmgArr: Array<Float> = dmgPower;
                        if (dmgArr.length == 1) {
                            if (dmgDet || Cdb.NO_RANDOM) {
                                var109 = dmgArr[0];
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
                                var109 = ((Type.typeof(dmgArr[0]) == Type.ValueType.TInt ? Std.int((dmgVal > 0.0 ? dmgVal + 0.5 : (dmgVal < 0.0 ? dmgVal - 0.5 : 0.0))) : dmgVal));
                            }
                        } else {
                            if (dmgDet) {
                                var109 = (dmgArr[0] + dmgArr[1]) * 0.5;
                            } else {
                                if (dmgRng == null) {
                                    var dmgLo: Float;
                                    dmgLo = dmgArr[0];
                                    var dmgHi: Float = dmgArr[1];
                                    var109 = dmgLo + Math.random() * (dmgHi - dmgLo);
                                } else {
                                    var dmgLow: Float;
                                    dmgLow = dmgArr[0];
                                    var109 = dmgLow + dmgRng.rand() * (dmgArr[1] - dmgLow);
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
            var speed: Null<Float> = 1.0 + 0.1 * i / (n - 1) + Math.random() * 0.06;
            if (speed == null) {
                speed = 1.0;
            }
            var b: en.Bullet = new en.Bullet(owner2, atk, var243, speed, "smallArrow");
            b.init();
            b.enableHeroFalling(null);
            b.shootFromWeapon(this, 0, 5.0 - cast(dist, Float) * 0.5 + cast(dist, Float) * i / (n - 1));
            b.maxDist = (cast 11) * 24.0;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor3: Int = cast(curSkillInf.glowColor, Int);
            var var54: en.BulletTail = en.BulletTail.Line(glowColor3, 0.3, null);
            b.tail = var54;
            var bSpr: HSprite = b.spr;
            var rtLib: SpriteLib = null;
            var var272: String = (super.isLastCycle() ? "markArrow" : "smallBolt");
            var chooser: ((Int) -> Int) = Std.random;
            var lib2: SpriteLib = bSpr.lib;
            var first: Int = 0;
            if (var272 == null || first < 0 || !lib2.groups.exists(var272) || (lib2.groups.get(var272) : LibGroup).frames.length <= first) {
                throw "Unknown group " + var272;
            }
            var var281: LibGroup;
            var281 = (var272 == null ? lib2.currentGroup : lib2.groups.get(var272));
            var var286: Int = (chooser == null ? Std.random : chooser)(var281.frames.length);
                        if (rtLib != null) {
                if (rtLib.pages == null || rtLib.pages.length == 0) {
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
                bSpr.lib = rtLib;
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
                var310 = (groupName2 == null ? lib4.currentGroup : lib4.groups.get(groupName2));
                bSpr.group = var310;
                var lib3: SpriteLib = bSpr.lib;
                var groupName3: String = bSpr.groupName;
                var var314: LibGroup;
                var314 = (groupName3 == null ? lib3.currentGroup : lib3.groups.get(groupName3));
                var var317: FrameData;
                var317 = (var314 == null ? null : var314.frames[var286]);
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
            this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), (this.owner.dir == 1 ? 0.0 : 3.14), b.getTailColor());
            i++;
        }
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
    }
}
