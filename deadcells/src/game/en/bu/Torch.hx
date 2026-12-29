// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import level.LevelAudio.Event;
class Torch extends en.Bullet {
    public static var __eclids: Array<Int> = [29846, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(Torch);

    public var r: Float;
    public var sec: HSprite;
    public var weaponItem: tool.InventItem;
    public var fireActive: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, i: tool.InventItem) {
        this.r = 0.0;
        var ang: Float = (from.dir == 1 ? 0.0 : -3.14) - 0.45 * from.dir;
        this.weaponItem = i;
        super(from, atk, ang, 0.65, null);
        this.fireActive = true;
        this.radius = 14.399999999999999;
        this.maxDist = (cast 11) * 24.0;
        this.hasGravity = true;
        this.gravity = 0.065 * 0.85;
        this.endGravity = this.gravity * 1.3;
    }

    public override function init(): Void {
        super.init();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var loop: Event = la.playEventOn((cast loader.loadCache("sfx/weapon/weapon_throwtorch_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        var fadeOutTime: Null<Float> = null;
        loop.holdWhile(this.isAlive, true, fadeOutTime, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        {
            var spr2: HSprite = this.spr;
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var rtRandom = Std.random;
            var lib2: SpriteLib = spr2.lib;
            var rtFrame = 0;
            if (rtFrame < 0 || !lib2.groups.exists("torchBullet") || (lib2.groups.get("torchBullet") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "torchBullet";
            }
            var var9: Int = (rtRandom == null ? Std.random : rtRandom)((lib2.groups.get("torchBullet") : LibGroup).frames.length);
            spr2.set(assetsGameElements, "torchBullet", var9);
        }
        super.set_sprAlpha(0.9);
        this.tail = en.BulletTail.Line(16757504, 1.0, cast 2);
        {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var rtSpriteRandom19: ((Int) -> Int) = Std.random;
            var rtSpriteParent29: h2d.Object<Dynamic> = null;
            var rtSpriteZero19: Int = 0;
            if (rtSpriteZero19 < 0 || !assetsGameElements2.groups.exists("torchBullet") || rtSpriteZero19 >= (assetsGameElements2.groups.get("torchBullet") : LibGroup).frames.length) {
                throw "Unknown group " + "torchBullet";
            }
            var var40: Null<Int> = (rtSpriteRandom19 == null ? Std.random : rtSpriteRandom19)((assetsGameElements2.groups.get("torchBullet") : LibGroup).frames.length);
            var rtSpriteSmooth29: Null<Bool> = null;
            if (var40 == null) {
                var40 = 0;
            }
            var hSprite: HSprite = new HSprite(assetsGameElements2, "torchBullet", var40);
            if (rtSpriteParent29 != null) {
                rtSpriteParent29.addChild(hSprite);
            }
            var pivot3: SpritePivot = hSprite.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rtSpriteSmooth29 != null) {
                hSprite.smooth = rtSpriteSmooth29;
            }
            this.sec = hSprite;
        }
        this._level.scroller.addChildAt(this.sec, Const.DP_ROOM_BACK);
        var secPivot: SpritePivot = this.sec.pivot;
        secPivot.centerFactorX = 0.5;
        secPivot.centerFactorY = 0.5;
        secPivot.usingFactor = true;
        secPivot.isUndefined = false;
        this.sec.alpha = 0.3;
        this.sec.blendMode = h2d.BlendMode.Add;
        var var165: Null<Float> = cast 2;
        if (var165 == null) {
            var165 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(16724736, 1.2 * cast(var165, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.sec != null) {
            this.sec.set_visible(this.fireActive && !this.isOutOfGame && this.visible);
        }
    }

    public override function onReachSomething(): Void {
        var var35: String;
        super.onReachSomething();
        if (this.fireActive) {
            var map2: LevelMap = this._level.map;
            var var42: Int = this.lastStablePt.cx + this.lastStablePt.cy * map2.wid;
            var var11: Bool;
            var var12: SpotFlags;
            var var47: Int;
            if (var42 >= map2.fastSpots.length) {
                var11 = false;
            } else {
                var12 = map2.fastSpots[var42];
                var spotK: Int = 5;
                if (var12 != null && (spotK > 31 ? var12.high : var12.low) & 1 << spotK != 0) { var11 = true; } else { var11 = false; }
            }
            if (var11) {
                this._level.fx.fireWatered(this);
            } else {
                this._level.fx.fireSparks((this.lastStablePt.cx + 0.5) * 24.0, (this.lastStablePt.cy + 0.5) * 24.0);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_throwtorch_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.lastStablePt.cx + 0.5) * 24.0, (this.lastStablePt.cy + 0.5) * 24.0, null, null, null);
            }
            var weaponItem2: tool.InventItem = this.weaponItem;
            if (weaponItem2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = weaponItem2.kind;
                switch (kind2) {
                    case Weapon(enumParam104):
                        var35 = enumParam104;
                    case Active(enumParam105):
                        var35 = enumParam105;
                    case Talisman(enumParam106):
                        var35 = enumParam106;
                    case BagItem(enumParam107):
                        var35 = enumParam107;
                    case __D_Passive:
                        var35 = null;
                    case Consumable(enumParam108):
                        var35 = enumParam108;
                    case PreciousLoot(enumParam109):
                        var35 = enumParam109;
                    case Meta(enumParam110):
                        var35 = enumParam110;
                    case Perk(enumParam111):
                        var35 = enumParam111;
                    case Skin(enumParam112):
                        var35 = enumParam112;
                    case Head(enumParam113):
                        var35 = enumParam113;
                    case Aspect(enumParam114):
                        var35 = enumParam114;
                    case BossRushStatueUnlock(enumParam115):
                        var35 = enumParam115;
                }
                weaponItem2._itemData = dataItem.byId.get(var35);
            }
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast weaponItem2._itemData);
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf.props.distance, Float)), (this_, x) -> {
        var weaponItem2: Bool;
        var var277: Int;
        var var282: Bool;
        var var286: Bool;
        var var289: Bool;
        var var47: Bool;
        var var418: Bool;
        var var527: Bool;
        var ignoreOneWay: Bool = false;
        var ignoreSpotType: Null<Int> = null;
        var self: Entity = this;
        var var7: Int = this.lastStablePt.cx;
        var var8: Int = this.lastStablePt.cy;
        var var9: Int = this_;
        var var10: Int = x;
        var var11: LevelMap = (self._level == null ? null : self._level.map);
        var var13: Bool;
        if (var11 == null) {
            var13 = true;
        } else {
            var var48: LevelMap = (self._level == null ? null : self._level.map);
            var var17: LevelMap;
            var var22: Bool;
            var22 = (var7 >= 0 && var7 < var48.wid && var8 >= 0 && var8 < var48.hei) && (!(var48.hasColl(var7, var8) && var48.collisions[var7 + var8 * var48.wid] & 4 == 0)) || (ignoreOneWay && ({ var17 = (self._level == null ? null : self._level.map); var7 >= 0 && var7 < var17.wid && var8 >= 0 && var8 < var17.hei && (var17.collisions[var7 + var8 * var17.wid] & 8 != 0 && (!(var17.hasColl(var7, var8 + 1)) || ({ var probeY: Int = var8 - 1; var7 >= 0 && var7 < var17.wid && probeY >= 0 && probeY < var17.hei && var17.collisions[var7 + probeY * var17.wid] & 512 != 0; }))); }));
            if (!var22) {
                if (ignoreSpotType != null) {
                    var var132: LevelMap = (self._level == null ? null : self._level.map);
                    var var134: Int;
                    var134 = cast(ignoreSpotType, Int);
                    var var137: Int;
                    var137 = var7 + var8 * var132.wid;
                    if (var137 >= var132.fastSpots.length) {
                        var13 = false;
                    } else {
                        var var25: SpotFlags;
                        var25 = var132.fastSpots[var137];
                        var var148: Bool;
                        if (var25 != null && (var134 > 31 ? var25.high : var25.low) & 1 << var134 != 0) { var148 = true; } else { var148 = false; }
                        var13 = var148;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
        }
        var var273: Bool;
        if (var13) {
            var var152: LevelMap = (self._level == null ? null : self._level.map);
            var var155: Bool;
            if (var152 == null) {
                var155 = true;
            } else {
                var var157: LevelMap = (self._level == null ? null : self._level.map);
                var var193: LevelMap;
                var var28: Bool;
                var28 = (this_ >= 0 && this_ < var157.wid && x >= 0 && x < var157.hei) && (!(var157.hasColl(this_, x) && var157.collisions[this_ + x * var157.wid] & 4 == 0)) || (ignoreOneWay && ({ var193 = (self._level == null ? null : self._level.map); this_ >= 0 && this_ < var193.wid && x >= 0 && x < var193.hei && (var193.collisions[this_ + x * var193.wid] & 8 != 0 && (!(var193.hasColl(this_, x + 1)) || ({ var probeY: Int = x - 1; this_ >= 0 && this_ < var193.wid && probeY >= 0 && probeY < var193.hei && var193.collisions[this_ + probeY * var193.wid] & 512 != 0; }))); }));
                if (!var28) {
                    if (ignoreSpotType != null) {
                        var var249: LevelMap = (self._level == null ? null : self._level.map);
                        var var251: Int;
                        var251 = cast(ignoreSpotType, Int);
                        var var254: Int;
                        var254 = this_ + x * var249.wid;
                        if (var254 >= var249.fastSpots.length) {
                            var155 = false;
                        } else {
                            var var260: SpotFlags;
                            var260 = var249.fastSpots[var254];
                            var var269: Bool;
                            if (var260 != null && (var251 > 31 ? var260.high : var260.low) & 1 << var251 != 0) { var269 = true; } else { var269 = false; }
                            var155 = var269;
                        }
                    } else {
                        var155 = false;
                    }
                } else {
                    var155 = true;
                }
            }
            var273 = !var155;
        } else {
            var273 = true;
        }
var var289: Bool;
        if (var273) {
            var289 = false;
        } else {
        var var276: Int = x - var8;
        var var277: Int = this_ - var7;
        var var279: Int = (var276 < 0 ? -var276 : var276);
        var var281: Int = (var277 < 0 ? -var277 : var277);
        var var282: Bool = var279 > var281;
        if (var282) {
            var var283: Int = var7;
            var7 = var8;
            var8 = var283;
            var9 = x;
            var10 = this_;
        }
        if (var9 < var7) {
            var var284: Int = var7;
            var7 = var9;
            var9 = var284;
            var var285: Int = var8;
            var8 = var10;
            var10 = var285;
        }
        var var286: Int = var9 - var7;
        var var287: Int = var10 - var8;
        var var288T: Int = (var287 < 0 ? -var287 : var287);
        var var288: Int = Math.floor(var288T);
        var var291: Int = Math.floor(var286 / 2.0);
        var var33: Int = var8;
        var var34: Int = (var8 < var10 ? 1 : -1);
        var var292: Bool = true;
        if (var282) {
            for (var293 in var7...var9 + 1) {
                var var295: LevelMap = (self._level == null ? null : self._level.map);
                var var36: Bool;
                if (var295 == null) {
                    var36 = true;
                } else {
                    var var298: LevelMap = (self._level == null ? null : self._level.map);
                    var var331: LevelMap;
                    var var44: Bool;
                    var44 = (var33 >= 0 && var33 < var298.wid && var293 >= 0 && var293 < var298.hei) && (!(var298.hasColl(var33, var293) && var298.collisions[var33 + var293 * var298.wid] & 4 == 0)) || (ignoreOneWay && ({ var331 = (self._level == null ? null : self._level.map); var33 >= 0 && var33 < var331.wid && var293 >= 0 && var293 < var331.hei && (var331.collisions[var33 + var293 * var331.wid] & 8 != 0 && (!(var331.hasColl(var33, var293 + 1)) || ({ var probeY: Int = var293 - 1; var33 >= 0 && var33 < var331.wid && probeY >= 0 && probeY < var331.hei && var331.collisions[var33 + probeY * var331.wid] & 512 != 0; }))); }));
                    if (!var44) {
                        if (ignoreSpotType != null) {
                            var var385: LevelMap = (self._level == null ? null : self._level.map);
                            var var387: Int;
                            var387 = cast(ignoreSpotType, Int);
                            var var390: Int;
                            var390 = var33 + var293 * var385.wid;
                            if (var390 >= var385.fastSpots.length) {
                                var36 = false;
                            } else {
                                var var396: SpotFlags;
                                var396 = var385.fastSpots[var390];
                                var var405: Bool;
                                if (var396 != null && (var387 > 31 ? var396.high : var396.low) & 1 << var387 != 0) { var405 = true; } else { var405 = false; }
                                var36 = var405;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = true;
                    }
                }
                if (!var36) {
                    var292 = false;
                    break;
                }
                var var409: Int;
                var409 = var291 - var288;
                var291 = var409;
                if (var409 < 0) {
                    var33 += var34;
                    var291 += var286;
                }
            }
        } else {
            for (var416 in var7...var9 + 1) {
                var var418: LevelMap = (self._level == null ? null : self._level.map);
                var var421: Bool;
                if (var418 == null) {
                    var421 = true;
                } else {
                    var var423: LevelMap = (self._level == null ? null : self._level.map);
                    var var459: LevelMap;
                    var var514: Bool;
                    var514 = (var416 >= 0 && var416 < var423.wid && var33 >= 0 && var33 < var423.hei) && (!(var423.hasColl(var416, var33) && var423.collisions[var416 + var33 * var423.wid] & 4 == 0)) || (ignoreOneWay && ({ var459 = (self._level == null ? null : self._level.map); var416 >= 0 && var416 < var459.wid && var33 >= 0 && var33 < var459.hei && (var459.collisions[var416 + var33 * var459.wid] & 8 != 0 && (!(var459.hasColl(var416, var33 + 1)) || ({ var probeY: Int = var33 - 1; var416 >= 0 && var416 < var459.wid && probeY >= 0 && probeY < var459.hei && var459.collisions[var416 + probeY * var459.wid] & 512 != 0; }))); }));
                    if (!var514) {
                        if (ignoreSpotType != null) {
                            var var516: LevelMap = (self._level == null ? null : self._level.map);
                            var var518: Int;
                            var518 = cast(ignoreSpotType, Int);
                            var var521: Int;
                            var521 = var416 + var33 * var516.wid;
                            if (var521 >= var516.fastSpots.length) {
                                var421 = false;
                            } else {
                                var var527: SpotFlags;
                                var527 = var516.fastSpots[var521];
                                var var536: Bool;
                                if (var527 != null && (var518 > 31 ? var527.high : var527.low) & 1 << var518 != 0) { var536 = true; } else { var536 = false; }
                                var421 = var536;
                            }
                        } else {
                            var421 = false;
                        }
                    } else {
                        var421 = true;
                    }
                }
                if (!var421) {
                    var292 = false;
                    break;
                }
                var var540: Int;
                var540 = var291 - var288;
                var291 = var540;
                if (var540 < 0) {
                    var33 += var34;
                    var291 += var286;
                }
            }
        }
            var289 = var292;
        }

        if (var289) {
            this._level.addAreaAffectS(this_, x, cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.atk.sourceTier) * this.atk.dmgMultiplier, cast this.weaponItem.affixes);
        }
        return;
    });
        }
    }

    public override function reachMaxDist(): Void {
        super.reachMaxDist();
        if (this.fireActive && super.distToGroundCase() > 1.5) {
            this.fireActive = false;
            this.spr.set(null, "torchBulletOff");
            this.sec.set(null, "torchBulletOff");
            this.tail = en.BulletTail.None;
            this._level.fx.torchDepleted((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var sec2: HSprite = this.sec;
        if (sec2 != null && sec2.parent != null) {
            sec2.parent.removeChild(sec2);
        }
        this.sec = null;
    }

    public override function postUpdate(): Void {
        super.set_sprAlpha((this.fireActive ? 1.0 : 0.5));
        super.postUpdate();
        var var4: Int;
        if (this.dx > 0.0) {
            var4 = 1;
        } else {
            if (this.dx < 0.0) {
                var4 = -1;
            } else {
                var4 = this.dir;
            }
        }
        var var15: Int = (var4 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var15) {
            this.onDirChange(var15);
        }
        this.dir = var15;
        this.r += (this.dx + this.bdx) * 0.8 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.r;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.scaleX = this.dir;
        var sec2: HSprite = this.sec;
        sec2.posChanged = true;
        var var35: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        sec2.x = var35;
        sec2.posChanged = true;
        var var44: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        sec2.y = var44;
        var sec3: HSprite = this.sec;
        sec3.posChanged = true;
        sec3.rotation = this.r - this.dir * 1.3;
        var sec4: HSprite = this.sec;
        sec4.posChanged = true;
        sec4.scaleX = this.spr.scaleX;
        this.sec.alpha = this.sprAlpha * 0.4;
        this.sec.set_visible(this.fireActive);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var19: Bool;
        if (this.dy == 0.0) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var19 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var52: LevelMap = (this._level == null ? null : this._level.map);
                        var var54: Int = this.cx;
                        var var55: Int = this.cy;
                        var19 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var52b: LevelMap = (this._level == null ? null : this._level.map);
                    var var54b: Int = this.cx;
                    var var55b: Int = this.cy;
                    var19 = var54b >= 0 && var54b < var52b.wid && var55b >= 0 && var55b < var52b.hei && var52b.collisions[var54b + var55b * var52b.wid] & 512 != 0;
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19) {
            this.onReachSomething();
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return Torch.__eclids;
    }

    public override function getCLID(): Int {
        return Torch.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.fireActive ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("fireActive");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(Torch.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.r = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.fireActive = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        if (this.fireActive) {
            this.onReachSomething();
        } else {
            super.attachFakeBulletBounce();
        }
    }
}
