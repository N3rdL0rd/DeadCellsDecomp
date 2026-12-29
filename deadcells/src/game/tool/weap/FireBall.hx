// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;

enum __ClosureCtx_22831 {
    Ctx(arg0: en.bu.FireBall, arg1: Int, arg2: tool.weap.FireBall);
}

enum __ClosureCtx_22834 {
    Ctx(arg0: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, arg1: Int, arg2: Int, arg3: tool.weap.FireBall);
}

class FireBall extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 15;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        var var7: Float = owner2.cy + owner2.yr;
        var cycle: Int = super.get_cycle();
        var var5: Int = switch (cycle) {
            case 0: 9;
            case 1: 7;
            case 2: 0;
            default: 0;
        }
        return var7 * 24.0 - 36.0 + var5;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        var rx: Int = 96;
        var ry: Int = 72;
        var ang: Float = super.getBowTargetAng(cast 11, 0.2, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var20: String;
            switch (kind2) {
                case Weapon(enumParam144):
                    var20 = enumParam144;
                case Active(enumParam145):
                    var20 = enumParam145;
                case Talisman(enumParam146):
                    var20 = enumParam146;
                case BagItem(enumParam147):
                    var20 = enumParam147;
                case __D_Passive:
                    var20 = null;
                case Consumable(enumParam148):
                    var20 = enumParam148;
                case PreciousLoot(enumParam149):
                    var20 = enumParam149;
                case Meta(enumParam150):
                    var20 = enumParam150;
                case Perk(enumParam151):
                    var20 = enumParam151;
                case Skin(enumParam152):
                    var20 = enumParam152;
                case Head(enumParam153):
                    var20 = enumParam153;
                case Aspect(enumParam154):
                    var20 = enumParam154;
                case BossRushStatueUnlock(enumParam155):
                    var20 = enumParam155;
            }
            item3._itemData = dataItem.byId.get(var20);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.bu.FireBall = new en.bu.FireBall(this.owner, atk, ang, 0.8 + Math.random() * 0.09999999999999998);
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 1.25 * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var82: Null<Float> = cast 2;
        if (var82 == null) {
            var82 = 1.0;
        }
        b.removeAllLights(true);
        var var89: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor2, 1.2 * cast(var82, Float), 5.0 * var89, 0.35);
        var c: Int = super.get_cycle();
        b.beforeHit = (e, a) -> {
            if (e != null) {
                if (e.affects[94].length > 0) {
                    a.addTag(2);
                }
            }
        };
        b.onBulletHit = (this_, e) -> {
        if (e.isSuccess()) {
            if (c >= 3 && this_.life > 0 && !this_.destroyed && this.item.hasAffix("FireVacuum")) {
                this.owner._level.fx.fireballChargeNova(this_, 24.0);
                this.owner.delayer.addS(null, () -> this.explode(c, (this_.cx + this_.xr) * 24.0, (this_.cy + this_.yr) * 24.0 - this_.hei * 0.5, this_, 10), 1.0);
            } else {
                this.explode(c, (this_.cx + this_.xr) * 24.0, (this_.cy + this_.yr) * 24.0 - this_.hei * 0.5, this_, null);
            }
        }
        return;
    };
        b.onBlock = (__lam0: Bool) -> {
            this.explode(c, (b.lastStablePt.cx + 0.5) * 24.0, (b.lastStablePt.cy + 0.5) * 24.0, null, null);
        };
        var propsScale: Null<Float> = super.get_curSkillInf().props.scale;
        b.sprScaleX = b.sprScaleY = cast(propsScale, Float);
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, 15297046);
        if (super.get_cycle() >= 3) {
            if (this.item.hasAffix("FireVacuum")) {
                b.useAreaFire = true;
            }
            var var111: Null<Float> = 0.1;
            var var113: Null<Float> = 0.1;
            if (var113 == null) {
                var113 = 0.1;
            }
            if (var111 == null) {
                var111 = 0.35;
            }
            this.owner._level.fx.customMask(15974156, cast(var111, Float), 0.04, cast(var113, Float), cast(var113, Float) * 1.5, null);
        }
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), 15297046, 48.0, 0.8, null, null);
        return false;
    }

    public function explode(cycle: Int, x: Float, y: Float, victim: Entity, overrideRadius: Null<Int>): Void {
        var cycleInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = this.wInfos.strikeChain[cycle];
        if (cycle >= 3 || overrideRadius != null) {
            this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_fire.wav", hxd.res.Sound); }) : hxd.res.Sound), x, y, null, null, null);
            var fx2: Fx = this.owner._level.fx;
            fx2.fireNova(x, y, ((overrideRadius != null ? cast(overrideRadius, Int) * 24 : 24.0)));
            var var46: Null<Float> = 0.2;
            var var48: Null<Float> = 0.2;
            if (var48 == null) {
                var48 = 0.1;
            }
            if (var46 == null) {
                var46 = 0.35;
            }
            this.owner._level.fx.customMask(16754176, cast(var46, Float), 0.04, cast(var48, Float), cast(var48, Float) * 1.5, null);
        }
        if (!(overrideRadius == null && !(cast(cycleInf.props.range, Float) > 0.0))) {
            var cx: Int = Std.int(x / 24.0);
            var cy: Int = Std.int(y / 24.0);
            var var34: Int = (overrideRadius != null ? cast(overrideRadius, Int) : Std.int(cast(cycleInf.props.range, Float)));
            Bresenham.iterateDisc(cx, cy, var34, function(__lam0: Int, __lam1: Int): Void {
                var sightOneWay: Bool = false;
                var sightSpot: Null<Int> = null;
                var owner2: en.Hero = this.owner;
                var sightSrc: Entity = owner2;
                var var9: Int = cx;
                var var10: Int = cy;
                var var11: Int = __lam0;
                var var12: Int = __lam1;
        var sightA: Bool;
        var sightAMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightAMap == null) {
            sightA = true;
        } else {
            var sightAM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightAOpen: Bool;
            if (!(var9 >= 0 && var9 < sightAM.wid && var10 >= 0 && var10 < sightAM.hei) || sightAM.hasColl(var9, var10) && sightAM.collisions[var9 + var10 * sightAM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightAW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightAOpen = var9 >= 0 && var9 < sightAW.wid && var10 >= 0 && var10 < sightAW.hei && (sightAW.collisions[var9 + var10 * sightAW.wid] & 8 != 0 && (!(sightAW.hasColl(var9, var10 + 1)) || ({ var rtIndex = var10 - 1; var9 >= 0 && var9 < sightAW.wid && rtIndex >= 0 && rtIndex < sightAW.hei && sightAW.collisions[var9 + (rtIndex) * sightAW.wid] & 512 != 0; })));
                } else {
                    sightAOpen = false;
                }
            } else {
                sightAOpen = true;
            }
            if (!sightAOpen) {
                if (sightSpot != null) {
                    var sightAS: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    var sightABit: Int = cast(sightSpot, Int);
                    var sightAI: Int = var9 + var10 * sightAS.wid;
                    if (sightAI >= sightAS.fastSpots.length) {
                        sightA = false;
                    } else {
                        var sightAF: SpotFlags = sightAS.fastSpots[sightAI];
                        if (sightAF != null && (sightABit > 31 ? sightAF.high : sightAF.low) & 1 << sightABit != 0) {
                            sightA = true;
                        } else {
                            sightA = false;
                        }
                    }
                } else {
                    sightA = false;
                }
            } else {
                sightA = true;
            }
        }
        var sightBad: Bool;
        if (sightA) {
        var sightB: Bool;
        var sightBMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightBMap == null) {
            sightB = true;
        } else {
            var sightBM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightBOpen: Bool;
            if (!(var11 >= 0 && var11 < sightBM.wid && var12 >= 0 && var12 < sightBM.hei) || sightBM.hasColl(var11, var12) && sightBM.collisions[var11 + var12 * sightBM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightBW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightBOpen = var11 >= 0 && var11 < sightBW.wid && var12 >= 0 && var12 < sightBW.hei && (sightBW.collisions[var11 + var12 * sightBW.wid] & 8 != 0 && (!(sightBW.hasColl(var11, var12 + 1)) || ({ var rtIndex = var12 - 1; var11 >= 0 && var11 < sightBW.wid && rtIndex >= 0 && rtIndex < sightBW.hei && sightBW.collisions[var11 + (rtIndex) * sightBW.wid] & 512 != 0; })));
                } else {
                    sightBOpen = false;
                }
            } else {
                sightBOpen = true;
            }
            if (!sightBOpen) {
                if (sightSpot != null) {
                    var sightBS: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    var sightBBit: Int = cast(sightSpot, Int);
                    var sightBI: Int = var11 + var12 * sightBS.wid;
                    if (sightBI >= sightBS.fastSpots.length) {
                        sightB = false;
                    } else {
                        var sightBF: SpotFlags = sightBS.fastSpots[sightBI];
                        if (sightBF != null && (sightBBit > 31 ? sightBF.high : sightBF.low) & 1 << sightBBit != 0) {
                            sightB = true;
                        } else {
                            sightB = false;
                        }
                    }
                } else {
                    sightB = false;
                }
            } else {
                sightB = true;
            }
        }
            sightBad = !sightB;
        } else {
            sightBad = true;
        }
        var var286x: Bool;
        if (sightBad) {
            var286x = false;
        } else {
            var riseY: Int = var12 - var10;
            var runX: Int = var11 - var9;
            var absY: Int = (riseY < 0 ? -riseY : riseY);
            var absX: Int = (runX < 0 ? -runX : runX);
            var steep: Bool = absY > absX;
            if (steep) {
                var swapA: Int = var9;
                var9 = var10;
                var10 = swapA;
                var swapB: Int = var11;
                var11 = var12;
                var12 = swapB;
            }
            if (var11 < var9) {
                var swapC: Int = var9;
                var9 = var11;
                var11 = swapC;
                var swapD: Int = var10;
                var10 = var12;
                var12 = swapD;
            }
            var dx: Int = var11 - var9;
            var dy: Int = var12 - var10;
            var ady: Int = Math.floor(((dy < 0 ? -dy : dy) : Int));
            var err: Int = Math.floor(dx / 2.0);
            var walk: Int = var10;
            var stepY: Int = (var10 < var12 ? 1 : -1);
            var clear: Bool = true;
            if (steep) {
                for (i in var9...var11 + 1) {
        var sightP: Bool;
        var sightPMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightPMap == null) {
            sightP = true;
        } else {
            var sightPM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightPOpen: Bool;
            if (!(walk >= 0 && walk < sightPM.wid && i >= 0 && i < sightPM.hei) || sightPM.hasColl(walk, i) && sightPM.collisions[walk + i * sightPM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightPW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightPOpen = walk >= 0 && walk < sightPW.wid && i >= 0 && i < sightPW.hei && (sightPW.collisions[walk + i * sightPW.wid] & 8 != 0 && (!(sightPW.hasColl(walk, i + 1)) || ({ var rtIndex = i - 1; walk >= 0 && walk < sightPW.wid && rtIndex >= 0 && rtIndex < sightPW.hei && sightPW.collisions[walk + (rtIndex) * sightPW.wid] & 512 != 0; })));
                } else {
                    sightPOpen = false;
                }
            } else {
                sightPOpen = true;
            }
            if (!sightPOpen) {
                if (sightSpot != null) {
                    var sightPS: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    var sightPBit: Int = cast(sightSpot, Int);
                    var sightPI: Int = walk + i * sightPS.wid;
                    if (sightPI >= sightPS.fastSpots.length) {
                        sightP = false;
                    } else {
                        var sightPF: SpotFlags = sightPS.fastSpots[sightPI];
                        if (sightPF != null && (sightPBit > 31 ? sightPF.high : sightPF.low) & 1 << sightPBit != 0) {
                            sightP = true;
                        } else {
                            sightP = false;
                        }
                    }
                } else {
                    sightP = false;
                }
            } else {
                sightP = true;
            }
        }
                    if (!sightP) {
                        clear = false;
                        break;
                    }
                    err = err - ady;
                    if (err < 0) {
                        walk += stepY;
                        err += dx;
                    }
                }
            } else {
                for (i in var9...var11 + 1) {
        var sightQ: Bool;
        var sightQMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightQMap == null) {
            sightQ = true;
        } else {
            var sightQM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightQOpen: Bool;
            if (!(i >= 0 && i < sightQM.wid && walk >= 0 && walk < sightQM.hei) || sightQM.hasColl(i, walk) && sightQM.collisions[i + walk * sightQM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightQW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightQOpen = i >= 0 && i < sightQW.wid && walk >= 0 && walk < sightQW.hei && (sightQW.collisions[i + walk * sightQW.wid] & 8 != 0 && (!(sightQW.hasColl(i, walk + 1)) || ({ var rtIndex = walk - 1; i >= 0 && i < sightQW.wid && rtIndex >= 0 && rtIndex < sightQW.hei && sightQW.collisions[i + (rtIndex) * sightQW.wid] & 512 != 0; })));
                } else {
                    sightQOpen = false;
                }
            } else {
                sightQOpen = true;
            }
            if (!sightQOpen) {
                if (sightSpot != null) {
                    var sightQS: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    var sightQBit: Int = cast(sightSpot, Int);
                    var sightQI: Int = i + walk * sightQS.wid;
                    if (sightQI >= sightQS.fastSpots.length) {
                        sightQ = false;
                    } else {
                        var sightQF: SpotFlags = sightQS.fastSpots[sightQI];
                        if (sightQF != null && (sightQBit > 31 ? sightQF.high : sightQF.low) & 1 << sightQBit != 0) {
                            sightQ = true;
                        } else {
                            sightQ = false;
                        }
                    }
                } else {
                    sightQ = false;
                }
            } else {
                sightQ = true;
            }
        }
                    if (!sightQ) {
                        clear = false;
                        break;
                    }
                    err = err - ady;
                    if (err < 0) {
                        walk += stepY;
                        err += dx;
                    }
                }
            }
            var286x = clear;
        }
                if (var286x) {
                    this.owner._level.addAreaAffectS(__lam0, __lam1, (0.8 + Math.random() * 0.19999999999999996) * cast(cycleInf.props.aoeDuration, Float), 88, cast(cycleInf.props.duration, Float), Const.scaleHeroValueToTier(cycleInf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
            });
        } else {
            if (victim != null) {
                var dotDmg: Float;
                dotDmg = this.owner.getDoTValue(this.item, cycleInf.props.dps, victim, this);
                victim.setAffectS(88, cast(cycleInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public static function __anon_36184(e: Entity, a: tool.atk.AttackData): Void {
        if (e != null) {
            if (e.affects[94].length > 0) {
                a.addTag(2);
            }
        }
    }

    public static function __anon_36187(byEnt: __ClosureCtx_22831, b: Bool): Void {
        (switch (byEnt) { case __ClosureCtx_22831.Ctx(_, _, __param): __param; }).explode((switch (byEnt) { case __ClosureCtx_22831.Ctx(_, __param, _): __param; }), ((switch (byEnt) { case __ClosureCtx_22831.Ctx(__param, _, _): __param; }).lastStablePt.cx + 0.5) * 24.0, ((switch (byEnt) { case __ClosureCtx_22831.Ctx(__param, _, _): __param; }).lastStablePt.cy + 0.5) * 24.0, null, null);
    }

    public static function __anon_36188(cycleInf: __ClosureCtx_22834, cx: Int, cy: Int): Void {
        var owner2: en.Hero = (switch (cycleInf) { case __ClosureCtx_22834.Ctx(_, _, _, __param): __param; }).owner;
        var var9: Int = (switch (cycleInf) { case __ClosureCtx_22834.Ctx(_, __param, _, _): __param; });
        var var10: Int = (switch (cycleInf) { case __ClosureCtx_22834.Ctx(_, _, __param, _): __param; });
        var var11: Int = cx;
        var var12: Int = cy;
        var var13: LevelMap = (owner2._level == null ? null : owner2._level.map);
        var var15: Bool;
        if (var13 == null) {
            var15 = true;
        } else {
            var var58: LevelMap = (owner2._level == null ? null : owner2._level.map);
            var var19: LevelMap;
            var var24: Bool;
            if (var9 >= 0 && var9 < var58.wid && var10 >= 0 && var10 < var58.hei) {
                if (var58.hasColl(var9, var10) && var58.collisions[var9 + var10 * var58.wid] & 4 == 0) {
                    if (false) {
                        if (owner2._level == null) {
                            var19 = null;
                        } else {
                            var19 = owner2._level.map;
                        }
                        if (var9 >= 0 && var9 < var19.wid && var10 >= 0 && var10 < var19.hei) {
                            if (var19.collisions[var9 + var10 * var19.wid] & 8 != 0) {
                                if (var19.hasColl(var9, var10 + 1)) {
                                    var24 = var9 >= 0 && var9 < var19.wid && var10 - 1 >= 0 && var10 - 1 < var19.hei && var19.collisions[var9 + (var10 - 1) * var19.wid] & 512 != 0;
                                } else {
                                    var24 = true;
                                }
                            } else {
                                var24 = false;
                            }
                        } else {
                            var24 = false;
                        }
                    } else {
                        var24 = false;
                    }
                } else {
                    var24 = true;
                }
            } else {
                if (false) {
                    if (owner2._level == null) {
                        var19 = null;
                    } else {
                        var19 = owner2._level.map;
                    }
                    if (var9 >= 0 && var9 < var19.wid && var10 >= 0 && var10 < var19.hei) {
                        if (var19.collisions[var9 + var10 * var19.wid] & 8 != 0) {
                            if (var19.hasColl(var9, var10 + 1)) {
                                var24 = var9 >= 0 && var9 < var19.wid && var10 - 1 >= 0 && var10 - 1 < var19.hei && var19.collisions[var9 + (var10 - 1) * var19.wid] & 512 != 0;
                            } else {
                                var24 = true;
                            }
                        } else {
                            var24 = false;
                        }
                    } else {
                        var24 = false;
                    }
                } else {
                    var24 = false;
                }
            }
            if (!var24) {
                if (null != null) {
                    var var142: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var var144: Int;
                    var144 = cast(null, Int);
                    var var147: Int;
                    var147 = var9 + var10 * var142.wid;
                    if (var147 >= var142.fastSpots.length) {
                        var15 = false;
                    } else {
                        var var27: SpotFlags;
                        var27 = var142.fastSpots[var147];
                        var var158: Bool;
                        if (var27 != null && (var144 > 31 ? var27.high : var27.low) & 1 << var144 != 0) { var158 = true; } else { var158 = false; }
                        var15 = var158;
                    }
                } else {
                    var15 = false;
                }
            } else {
                var15 = true;
            }
        }
        var var283: Bool;
        if (var15) {
            var var162: LevelMap = (owner2._level == null ? null : owner2._level.map);
            var var165: Bool;
            if (var162 == null) {
                var165 = true;
            } else {
                var var167: LevelMap = (owner2._level == null ? null : owner2._level.map);
                var var203: LevelMap;
                var var30: Bool;
                if (cx >= 0 && cx < var167.wid && cy >= 0 && cy < var167.hei) {
                    if (var167.hasColl(cx, cy) && var167.collisions[cx + cy * var167.wid] & 4 == 0) {
                        if (false) {
                            if (owner2._level == null) {
                                var203 = null;
                            } else {
                                var203 = owner2._level.map;
                            }
                            if (cx >= 0 && cx < var203.wid && cy >= 0 && cy < var203.hei) {
                                if (var203.collisions[cx + cy * var203.wid] & 8 != 0) {
                                    if (var203.hasColl(cx, cy + 1)) {
                                        var30 = cx >= 0 && cx < var203.wid && cy - 1 >= 0 && cy - 1 < var203.hei && var203.collisions[cx + (cy - 1) * var203.wid] & 512 != 0;
                                    } else {
                                        var30 = true;
                                    }
                                } else {
                                    var30 = false;
                                }
                            } else {
                                var30 = false;
                            }
                        } else {
                            var30 = false;
                        }
                    } else {
                        var30 = true;
                    }
                } else {
                    if (false) {
                        if (owner2._level == null) {
                            var203 = null;
                        } else {
                            var203 = owner2._level.map;
                        }
                        if (cx >= 0 && cx < var203.wid && cy >= 0 && cy < var203.hei) {
                            if (var203.collisions[cx + cy * var203.wid] & 8 != 0) {
                                if (var203.hasColl(cx, cy + 1)) {
                                    var30 = cx >= 0 && cx < var203.wid && cy - 1 >= 0 && cy - 1 < var203.hei && var203.collisions[cx + (cy - 1) * var203.wid] & 512 != 0;
                                } else {
                                    var30 = true;
                                }
                            } else {
                                var30 = false;
                            }
                        } else {
                            var30 = false;
                        }
                    } else {
                        var30 = false;
                    }
                }
                if (!var30) {
                    if (null != null) {
                        var var259: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var var261: Int;
                        var261 = cast(null, Int);
                        var var264: Int;
                        var264 = cx + cy * var259.wid;
                        if (var264 >= var259.fastSpots.length) {
                            var165 = false;
                        } else {
                            var var270: SpotFlags;
                            var270 = var259.fastSpots[var264];
                            var var279: Bool;
                            if (var270 != null && (var261 > 31 ? var270.high : var270.low) & 1 << var261 != 0) { var279 = true; } else { var279 = false; }
                            var165 = var279;
                        }
                    } else {
                        var165 = false;
                    }
                } else {
                    var165 = true;
                }
            }
            var283 = !var165;
        } else {
            var283 = true;
        }
        var var286: Bool;
        if (var283) {
            var286 = false;
        } else {
            var var287: Int = cy - var10;
            var var288: Int = cx - var9;
            var var290: Int = (var287 < 0 ? -var287 : var287);
            var var292: Int = (var288 < 0 ? -var288 : var288);
            var var293: Bool = var290 > var292;
            if (var290 > var292) {
                var var294: Int;
                var294 = var9;
                var9 = var10;
                var10 = var294;
                var11 = cy;
                var12 = cx;
            }
            if (var11 < var9) {
                var var295: Int;
                var295 = var9;
                var9 = var11;
                var11 = var295;
                var var296: Int;
                var296 = var10;
                var10 = var12;
                var12 = var296;
            }
            var var297: Int = var11 - var9;
            var var298: Int = var12 - var10;
            var var299T: Int = (var298 < 0 ? -var298 : var298);
            var var299: Int = Math.floor(var299T);
            var var302: Int = Math.floor(var297 / 2.0);
            var var36: Int = var10;
            var var37: Int = (var10 < var12 ? 1 : -1);
            var var31: Bool = true;
            if (var293) {
                var var40: Int;
                var40 = var11 + 1;
                for (var303 in var9...var40) {
                    var var305: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var var39: Bool;
                    if (var305 == null) {
                        var39 = true;
                    } else {
                        var var308: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var var341: LevelMap;
                        var var47: Bool;
                        if (var36 >= 0 && var36 < var308.wid && var303 >= 0 && var303 < var308.hei) {
                            if (var308.hasColl(var36, var303) && var308.collisions[var36 + var303 * var308.wid] & 4 == 0) {
                                if (false) {
                                    if (owner2._level == null) {
                                        var341 = null;
                                    } else {
                                        var341 = owner2._level.map;
                                    }
                                    if (var36 >= 0 && var36 < var341.wid && var303 >= 0 && var303 < var341.hei) {
                                        if (var341.collisions[var36 + var303 * var341.wid] & 8 != 0) {
                                            if (var341.hasColl(var36, var303 + 1)) {
                                                var47 = var36 >= 0 && var36 < var341.wid && var303 - 1 >= 0 && var303 - 1 < var341.hei && var341.collisions[var36 + (var303 - 1) * var341.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = true;
                            }
                        } else {
                            if (false) {
                                if (owner2._level == null) {
                                    var341 = null;
                                } else {
                                    var341 = owner2._level.map;
                                }
                                if (var36 >= 0 && var36 < var341.wid && var303 >= 0 && var303 < var341.hei) {
                                    if (var341.collisions[var36 + var303 * var341.wid] & 8 != 0) {
                                        if (var341.hasColl(var36, var303 + 1)) {
                                            var47 = var36 >= 0 && var36 < var341.wid && var303 - 1 >= 0 && var303 - 1 < var341.hei && var341.collisions[var36 + (var303 - 1) * var341.wid] & 512 != 0;
                                        } else {
                                            var47 = true;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        }
                        if (!var47) {
                            if (null != null) {
                                var var395: LevelMap = (owner2._level == null ? null : owner2._level.map);
                                var var397: Int;
                                var397 = cast(null, Int);
                                var var400: Int;
                                var400 = var36 + var303 * var395.wid;
                                if (var400 >= var395.fastSpots.length) {
                                    var39 = false;
                                } else {
                                    var var406: SpotFlags;
                                    var406 = var395.fastSpots[var400];
                                    var var415: Bool;
                                    if (var406 != null && (var397 > 31 ? var406.high : var406.low) & 1 << var397 != 0) { var415 = true; } else { var415 = false; }
                                    var39 = var415;
                                }
                            } else {
                                var39 = false;
                            }
                        } else {
                            var39 = true;
                        }
                    }
                    if (!var39) {
                        var31 = false;
                        break;
                    }
                    var var419: Int;
                    var419 = var302 - var299;
                    var302 = var419;
                    if (var419 < 0) {
                        var36 += var37;
                        var302 += var297;
                    }
                }
            } else {
                var var425: Int;
                var425 = var11 + 1;
                for (var426 in var9...var425) {
                    var var428: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var var431: Bool;
                    if (var428 == null) {
                        var431 = true;
                    } else {
                        var var433: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var var469: LevelMap;
                        var var524: Bool;
                        if (var426 >= 0 && var426 < var433.wid && var36 >= 0 && var36 < var433.hei) {
                            if (var433.hasColl(var426, var36) && var433.collisions[var426 + var36 * var433.wid] & 4 == 0) {
                                if (false) {
                                    if (owner2._level == null) {
                                        var469 = null;
                                    } else {
                                        var469 = owner2._level.map;
                                    }
                                    if (var426 >= 0 && var426 < var469.wid && var36 >= 0 && var36 < var469.hei) {
                                        if (var469.collisions[var426 + var36 * var469.wid] & 8 != 0) {
                                            if (var469.hasColl(var426, var36 + 1)) {
                                                var524 = var426 >= 0 && var426 < var469.wid && var36 - 1 >= 0 && var36 - 1 < var469.hei && var469.collisions[var426 + (var36 - 1) * var469.wid] & 512 != 0;
                                            } else {
                                                var524 = true;
                                            }
                                        } else {
                                            var524 = false;
                                        }
                                    } else {
                                        var524 = false;
                                    }
                                } else {
                                    var524 = false;
                                }
                            } else {
                                var524 = true;
                            }
                        } else {
                            if (false) {
                                if (owner2._level == null) {
                                    var469 = null;
                                } else {
                                    var469 = owner2._level.map;
                                }
                                if (var426 >= 0 && var426 < var469.wid && var36 >= 0 && var36 < var469.hei) {
                                    if (var469.collisions[var426 + var36 * var469.wid] & 8 != 0) {
                                        if (var469.hasColl(var426, var36 + 1)) {
                                            var524 = var426 >= 0 && var426 < var469.wid && var36 - 1 >= 0 && var36 - 1 < var469.hei && var469.collisions[var426 + (var36 - 1) * var469.wid] & 512 != 0;
                                        } else {
                                            var524 = true;
                                        }
                                    } else {
                                        var524 = false;
                                    }
                                } else {
                                    var524 = false;
                                }
                            } else {
                                var524 = false;
                            }
                        }
                        if (!var524) {
                            if (null != null) {
                                var var526: LevelMap = (owner2._level == null ? null : owner2._level.map);
                                var var528: Int;
                                var528 = cast(null, Int);
                                var var531: Int;
                                var531 = var426 + var36 * var526.wid;
                                if (var531 >= var526.fastSpots.length) {
                                    var431 = false;
                                } else {
                                    var var537: SpotFlags;
                                    var537 = var526.fastSpots[var531];
                                    var var546: Bool;
                                    if (var537 != null && (var528 > 31 ? var537.high : var537.low) & 1 << var528 != 0) { var546 = true; } else { var546 = false; }
                                    var431 = var546;
                                }
                            } else {
                                var431 = false;
                            }
                        } else {
                            var431 = true;
                        }
                    }
                    if (!var431) {
                        var31 = false;
                        break;
                    }
                    var var550: Int;
                    var550 = var302 - var299;
                    var302 = var550;
                    if (var550 < 0) {
                        var36 += var37;
                        var302 += var297;
                    }
                }
            }
            var286 = var31;
        }
        if (var286) {
            (switch (cycleInf) { case __ClosureCtx_22834.Ctx(_, _, _, __param): __param; }).owner._level.addAreaAffectS(cx, cy, (0.8 + Math.random() * 0.19999999999999996) * cast((switch (cycleInf) { case __ClosureCtx_22834.Ctx(__param, _, _, _): __param; }).props.aoeDuration, Float), 88, cast((switch (cycleInf) { case __ClosureCtx_22834.Ctx(__param, _, _, _): __param; }).props.duration, Float), Const.scaleHeroValueToTier((switch (cycleInf) { case __ClosureCtx_22834.Ctx(__param, _, _, _): __param; }).props.dps, (switch (cycleInf) { case __ClosureCtx_22834.Ctx(_, _, _, __param): __param; }).owner.getRelevantTierFor((switch (cycleInf) { case __ClosureCtx_22834.Ctx(_, _, _, __param): __param; }).item)) * (1.0 + (switch (cycleInf) { case __ClosureCtx_22834.Ctx(_, _, _, __param): __param; }).item.getDamageBonus()), cast (switch (cycleInf) { case __ClosureCtx_22834.Ctx(_, _, _, __param): __param; }).item.affixes);
        }
    }
}
