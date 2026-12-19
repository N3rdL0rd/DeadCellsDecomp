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
        var pivot2: SpritePivot;
        var var86: LibGroup;
        var var90: LibGroup;
        var var27: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var lib2: SpriteLib = spr2.lib;
        if (0 < 0 || !lib2.groups.exists("torchBullet") || (lib2.groups.get("torchBullet") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "torchBullet";
        }
        var var19: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
        var var9: Int = (lib2.groups.get("torchBullet") : LibGroup).frames.length;
        var9 = var19(var9);
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "torchBullet") {
            spr2.groupName = "torchBullet";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib4: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var86 = lib4.currentGroup;
            } else {
                var86 = lib4.groups.get(groupName2);
            }
            spr2.group = var86;
            var lib3: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var90 = lib3.currentGroup;
            } else {
                var90 = lib3.groups.get(groupName3);
            }
            if (var90 == null) {
                var27 = null;
            } else {
                var27 = var90.frames[var9];
            }
            spr2.frameData = var27;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var9)';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(var9);
        } else {
            spr2.setEmptyTexture();
        }
        super.set_sprAlpha(0.9);
        this.tail = en.BulletTail.Line(16757504, 1.0, cast 2);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements2.groups.exists("torchBullet") || (assetsGameElements2.groups.get("torchBullet") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "torchBullet";
        }
        var var141: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
        var9 = (assetsGameElements2.groups.get("torchBullet") : LibGroup).frames.length;
        var9 = var141(var9);
        var var40: Null<Int> = var9;
        if (var40 == null) {
            var40 = 0;
        }
        var hSprite: HSprite = new HSprite(assetsGameElements2, "torchBullet", var40, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.sec = hSprite;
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
        var var35: String = "";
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
                if (var12 != null) {
                    if (31 < 5) {
                        var47 = var12.high;
                    } else {
                        var47 = var12.low;
                    }
                    var11 = var47 & 1 << 5 != 0;
                } else {
                    var11 = false;
                }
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
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = weaponItem2.kind;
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
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = weaponItem2._itemData;
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf.props.distance, Float)), (this_, x) -> {
        var var13: LevelMap;
        var var15: Bool;
        var var61: LevelMap;
        var var19: LevelMap;
        var var24: Bool;
        var var145: LevelMap;
        var var147: Int;
        var var150: Int;
        var var27: SpotFlags;
        var var156: Int;
        var var161: Bool;
        var var165: LevelMap;
        var var168: Bool;
        var var170: LevelMap;
        var var206: LevelMap;
        var weaponItem2: Bool;
        var var262: LevelMap;
        var var264: Int;
        var var267: Int;
        var var273: SpotFlags;
        var var277: Int;
        var var282: Bool;
        var var286: Bool;
        var var289: Bool;
        var var297: Int;
        var var298: Int;
        var var299: Int;
        var var40: Int;
        var var308: LevelMap;
        var var39: Bool;
        var var311: LevelMap;
        var var344: LevelMap;
        var var47: Bool;
        var var398: LevelMap;
        var var400: Int;
        var var403: Int;
        var var409: SpotFlags;
        var var413: Int;
        var var418: Bool;
        var var422: Int;
        var var428: Int;
        var var431: LevelMap;
        var var434: Bool;
        var var436: LevelMap;
        var var472: LevelMap;
        var var527: Bool;
        var var529: LevelMap;
        var var531: Int;
        var var534: Int;
        var var540: SpotFlags;
        var var544: Int;
        var var549: Bool;
        var var553: Int;
        var var7: Entity = this;
        var var8: Int = this.lastStablePt.cx;
        var var10: Int = this.lastStablePt.cy;
        var var11: Int = this_;
        var var12: Int = x;
        if (var7._level == null) {
            var13 = null;
        } else {
            var13 = var7._level.map;
        }
        if (var13 == null) {
            var15 = true;
        } else {
            if (var7._level == null) {
                var61 = null;
            } else {
                var61 = var7._level.map;
            }
            if (var8 >= 0 && var8 < var61.wid && var10 >= 0 && var10 < var61.hei) {
                if (var8 < 0 || var8 >= var61.wid || var10 < 0 || var10 >= var61.hei || var61.collisions[var8 + var10 * var61.wid] & 1 != 0 && var61.collisions[var8 + var10 * var61.wid] & 4 == 0) {
                    if (false) {
                        if (var7._level == null) {
                            var19 = null;
                        } else {
                            var19 = var7._level.map;
                        }
                        if (var8 >= 0 && var8 < var19.wid && var10 >= 0 && var10 < var19.hei) {
                            if (var19.collisions[var8 + var10 * var19.wid] & 8 != 0) {
                                if (var8 < 0 || var8 >= var19.wid || var10 + 1 < 0 || var10 + 1 >= var19.hei || var19.collisions[var8 + (var10 + 1) * var19.wid] & 1 != 0) {
                                    var24 = var8 >= 0 && var8 < var19.wid && var10 - 1 >= 0 && var10 - 1 < var19.hei && var19.collisions[var8 + (var10 - 1) * var19.wid] & 512 != 0;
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
                    if (var7._level == null) {
                        var19 = null;
                    } else {
                        var19 = var7._level.map;
                    }
                    if (var8 >= 0 && var8 < var19.wid && var10 >= 0 && var10 < var19.hei) {
                        if (var19.collisions[var8 + var10 * var19.wid] & 8 != 0) {
                            if (var8 < 0 || var8 >= var19.wid || var10 + 1 < 0 || var10 + 1 >= var19.hei || var19.collisions[var8 + (var10 + 1) * var19.wid] & 1 != 0) {
                                var24 = var8 >= 0 && var8 < var19.wid && var10 - 1 >= 0 && var10 - 1 < var19.hei && var19.collisions[var8 + (var10 - 1) * var19.wid] & 512 != 0;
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
                    if (var7._level == null) {
                        var145 = null;
                    } else {
                        var145 = var7._level.map;
                    }
                    var147 = cast(null, Int);
                    var150 = var8 + var10 * var145.wid;
                    if (var150 >= var145.fastSpots.length) {
                        var15 = false;
                    } else {
                        var27 = var145.fastSpots[var150];
                        if (var27 != null) {
                            if (var147 > 31) {
                                var156 = var27.high;
                            } else {
                                var156 = var27.low;
                            }
                            var161 = var156 & 1 << var147 != 0;
                        } else {
                            var161 = false;
                        }
                        var15 = var161;
                    }
                } else {
                    var15 = false;
                }
            } else {
                var15 = true;
            }
        }
        if (var15) {
            if (var7._level == null) {
                var165 = null;
            } else {
                var165 = var7._level.map;
            }
            if (var165 == null) {
                var168 = true;
            } else {
                if (var7._level == null) {
                    var170 = null;
                } else {
                    var170 = var7._level.map;
                }
                if (this_ >= 0 && this_ < var170.wid && x >= 0 && x < var170.hei) {
                    if (this_ < 0 || this_ >= var170.wid || x < 0 || x >= var170.hei || var170.collisions[this_ + x * var170.wid] & 1 != 0 && var170.collisions[this_ + x * var170.wid] & 4 == 0) {
                        if (false) {
                            if (var7._level == null) {
                                var206 = null;
                            } else {
                                var206 = var7._level.map;
                            }
                            if (this_ >= 0 && this_ < var206.wid && x >= 0 && x < var206.hei) {
                                if (var206.collisions[this_ + x * var206.wid] & 8 != 0) {
                                    if (this_ < 0 || this_ >= var206.wid || x + 1 < 0 || x + 1 >= var206.hei || var206.collisions[this_ + (x + 1) * var206.wid] & 1 != 0) {
                                        weaponItem2 = this_ >= 0 && this_ < var206.wid && x - 1 >= 0 && x - 1 < var206.hei && var206.collisions[this_ + (x - 1) * var206.wid] & 512 != 0;
                                    } else {
                                        weaponItem2 = true;
                                    }
                                } else {
                                    weaponItem2 = false;
                                }
                            } else {
                                weaponItem2 = false;
                            }
                        } else {
                            weaponItem2 = false;
                        }
                    } else {
                        weaponItem2 = true;
                    }
                } else {
                    if (false) {
                        if (var7._level == null) {
                            var206 = null;
                        } else {
                            var206 = var7._level.map;
                        }
                        if (this_ >= 0 && this_ < var206.wid && x >= 0 && x < var206.hei) {
                            if (var206.collisions[this_ + x * var206.wid] & 8 != 0) {
                                if (this_ < 0 || this_ >= var206.wid || x + 1 < 0 || x + 1 >= var206.hei || var206.collisions[this_ + (x + 1) * var206.wid] & 1 != 0) {
                                    weaponItem2 = this_ >= 0 && this_ < var206.wid && x - 1 >= 0 && x - 1 < var206.hei && var206.collisions[this_ + (x - 1) * var206.wid] & 512 != 0;
                                } else {
                                    weaponItem2 = true;
                                }
                            } else {
                                weaponItem2 = false;
                            }
                        } else {
                            weaponItem2 = false;
                        }
                    } else {
                        weaponItem2 = false;
                    }
                }
                if (!weaponItem2) {
                    if (null != null) {
                        if (var7._level == null) {
                            var262 = null;
                        } else {
                            var262 = var7._level.map;
                        }
                        var264 = cast(null, Int);
                        var267 = this_ + x * var262.wid;
                        if (var267 >= var262.fastSpots.length) {
                            var168 = false;
                        } else {
                            var273 = var262.fastSpots[var267];
                            if (var273 != null) {
                                if (var264 > 31) {
                                    var277 = var273.high;
                                } else {
                                    var277 = var273.low;
                                }
                                var282 = var277 & 1 << var264 != 0;
                            } else {
                                var282 = false;
                            }
                            var168 = var282;
                        }
                    } else {
                        var168 = false;
                    }
                } else {
                    var168 = true;
                }
            }
            var286 = !var168;
        } else {
            var286 = true;
        }
        if (var286) {
            var289 = false;
        } else {
            var var290: Int = x - var10;
            var var291: Int = this_ - var8;
            var var293: Int = (var290 < 0 ? -var290 : var290);
            var var295: Int = (var291 < 0 ? -var291 : var291);
            var var296: Bool = var293 > var295;
            if (var293 > var295) {
                var297 = var8;
                var8 = var10;
                var10 = var297;
                var11 = x;
                var12 = this_;
            }
            if (var11 < var8) {
                var298 = var8;
                var8 = var11;
                var11 = var298;
                var299 = var10;
                var10 = var12;
                var12 = var299;
            }
            var var300: Int = var11 - var8;
            var var301: Int = var12 - var10;
            var var302: Int = Math.floor((var12 - var10 < 0 ? -var301 : var301));
            var var305: Int = Math.floor(var300 / 2.0);
            var var36: Int = var10;
            var var37: Int = (var10 < var12 ? 1 : -1);
            var var31: Bool = true;
            if (var296) {
                var40 = var11 + 1;
                for (var306 in var8...var40) {
                    if (var7._level == null) {
                        var308 = null;
                    } else {
                        var308 = var7._level.map;
                    }
                    if (var308 == null) {
                        var39 = true;
                    } else {
                        if (var7._level == null) {
                            var311 = null;
                        } else {
                            var311 = var7._level.map;
                        }
                        if (var36 >= 0 && var36 < var311.wid && var306 >= 0 && var306 < var311.hei) {
                            if (var36 < 0 || var36 >= var311.wid || var306 < 0 || var306 >= var311.hei || var311.collisions[var36 + var306 * var311.wid] & 1 != 0 && var311.collisions[var36 + var306 * var311.wid] & 4 == 0) {
                                if (false) {
                                    if (var7._level == null) {
                                        var344 = null;
                                    } else {
                                        var344 = var7._level.map;
                                    }
                                    if (var36 >= 0 && var36 < var344.wid && var306 >= 0 && var306 < var344.hei) {
                                        if (var344.collisions[var36 + var306 * var344.wid] & 8 != 0) {
                                            if (var36 < 0 || var36 >= var344.wid || var306 + 1 < 0 || var306 + 1 >= var344.hei || var344.collisions[var36 + (var306 + 1) * var344.wid] & 1 != 0) {
                                                var47 = var36 >= 0 && var36 < var344.wid && var306 - 1 >= 0 && var306 - 1 < var344.hei && var344.collisions[var36 + (var306 - 1) * var344.wid] & 512 != 0;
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
                                if (var7._level == null) {
                                    var344 = null;
                                } else {
                                    var344 = var7._level.map;
                                }
                                if (var36 >= 0 && var36 < var344.wid && var306 >= 0 && var306 < var344.hei) {
                                    if (var344.collisions[var36 + var306 * var344.wid] & 8 != 0) {
                                        if (var36 < 0 || var36 >= var344.wid || var306 + 1 < 0 || var306 + 1 >= var344.hei || var344.collisions[var36 + (var306 + 1) * var344.wid] & 1 != 0) {
                                            var47 = var36 >= 0 && var36 < var344.wid && var306 - 1 >= 0 && var306 - 1 < var344.hei && var344.collisions[var36 + (var306 - 1) * var344.wid] & 512 != 0;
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
                                if (var7._level == null) {
                                    var398 = null;
                                } else {
                                    var398 = var7._level.map;
                                }
                                var400 = cast(null, Int);
                                var403 = var36 + var306 * var398.wid;
                                if (var403 >= var398.fastSpots.length) {
                                    var39 = false;
                                } else {
                                    var409 = var398.fastSpots[var403];
                                    if (var409 != null) {
                                        if (var400 > 31) {
                                            var413 = var409.high;
                                        } else {
                                            var413 = var409.low;
                                        }
                                        var418 = var413 & 1 << var400 != 0;
                                    } else {
                                        var418 = false;
                                    }
                                    var39 = var418;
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
                    var422 = var305 - var302;
                    var305 = var422;
                    if (var422 < 0) {
                        var36 += var37;
                        var305 += var300;
                    }
                }
            } else {
                var428 = var11 + 1;
                for (var429 in var8...var428) {
                    if (var7._level == null) {
                        var431 = null;
                    } else {
                        var431 = var7._level.map;
                    }
                    if (var431 == null) {
                        var434 = true;
                    } else {
                        if (var7._level == null) {
                            var436 = null;
                        } else {
                            var436 = var7._level.map;
                        }
                        if (var429 >= 0 && var429 < var436.wid && var36 >= 0 && var36 < var436.hei) {
                            if (var429 < 0 || var429 >= var436.wid || var36 < 0 || var36 >= var436.hei || var436.collisions[var429 + var36 * var436.wid] & 1 != 0 && var436.collisions[var429 + var36 * var436.wid] & 4 == 0) {
                                if (false) {
                                    if (var7._level == null) {
                                        var472 = null;
                                    } else {
                                        var472 = var7._level.map;
                                    }
                                    if (var429 >= 0 && var429 < var472.wid && var36 >= 0 && var36 < var472.hei) {
                                        if (var472.collisions[var429 + var36 * var472.wid] & 8 != 0) {
                                            if (var429 < 0 || var429 >= var472.wid || var36 + 1 < 0 || var36 + 1 >= var472.hei || var472.collisions[var429 + (var36 + 1) * var472.wid] & 1 != 0) {
                                                var527 = var429 >= 0 && var429 < var472.wid && var36 - 1 >= 0 && var36 - 1 < var472.hei && var472.collisions[var429 + (var36 - 1) * var472.wid] & 512 != 0;
                                            } else {
                                                var527 = true;
                                            }
                                        } else {
                                            var527 = false;
                                        }
                                    } else {
                                        var527 = false;
                                    }
                                } else {
                                    var527 = false;
                                }
                            } else {
                                var527 = true;
                            }
                        } else {
                            if (false) {
                                if (var7._level == null) {
                                    var472 = null;
                                } else {
                                    var472 = var7._level.map;
                                }
                                if (var429 >= 0 && var429 < var472.wid && var36 >= 0 && var36 < var472.hei) {
                                    if (var472.collisions[var429 + var36 * var472.wid] & 8 != 0) {
                                        if (var429 < 0 || var429 >= var472.wid || var36 + 1 < 0 || var36 + 1 >= var472.hei || var472.collisions[var429 + (var36 + 1) * var472.wid] & 1 != 0) {
                                            var527 = var429 >= 0 && var429 < var472.wid && var36 - 1 >= 0 && var36 - 1 < var472.hei && var472.collisions[var429 + (var36 - 1) * var472.wid] & 512 != 0;
                                        } else {
                                            var527 = true;
                                        }
                                    } else {
                                        var527 = false;
                                    }
                                } else {
                                    var527 = false;
                                }
                            } else {
                                var527 = false;
                            }
                        }
                        if (!var527) {
                            if (null != null) {
                                if (var7._level == null) {
                                    var529 = null;
                                } else {
                                    var529 = var7._level.map;
                                }
                                var531 = cast(null, Int);
                                var534 = var429 + var36 * var529.wid;
                                if (var534 >= var529.fastSpots.length) {
                                    var434 = false;
                                } else {
                                    var540 = var529.fastSpots[var534];
                                    if (var540 != null) {
                                        if (var531 > 31) {
                                            var544 = var540.high;
                                        } else {
                                            var544 = var540.low;
                                        }
                                        var549 = var544 & 1 << var531 != 0;
                                    } else {
                                        var549 = false;
                                    }
                                    var434 = var549;
                                }
                            } else {
                                var434 = false;
                            }
                        } else {
                            var434 = true;
                        }
                    }
                    if (!var434) {
                        var31 = false;
                        break;
                    }
                    var553 = var305 - var302;
                    var305 = var553;
                    if (var553 < 0) {
                        var36 += var37;
                        var305 += var300;
                    }
                }
            }
            var289 = var31;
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
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (spr2.groupName != "torchBulletOff") {
                spr2.groupName = "torchBulletOff";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                var lib3: SpriteLib;
                lib3 = spr2.lib;
                var groupName2: String;
                groupName2 = spr2.groupName;
                var var17: LibGroup;
                if (groupName2 == null) {
                    var17 = lib3.currentGroup;
                } else {
                    var17 = lib3.groups.get(groupName2);
                }
                spr2.group = var17;
                var lib2: SpriteLib;
                lib2 = spr2.lib;
                var groupName3: String;
                groupName3 = spr2.groupName;
                var var59: LibGroup;
                if (groupName3 == null) {
                    var59 = lib2.currentGroup;
                } else {
                    var59 = lib2.groups.get(groupName3);
                }
                var var22: FrameData;
                if (var59 == null) {
                    var22 = null;
                } else {
                    var22 = var59.frames[0];
                }
                spr2.frameData = var22;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}(${0})';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(0);
            } else {
                spr2.setEmptyTexture();
            }
            var sec2: HSprite = this.sec;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (sec2.allocated && sec2.lib != null) {
                    sec2.lib.removeChild(sec2);
                }
                sec2.lib = null;
                if (sec2.allocated) {
                    sec2.lib.addChild(sec2);
                }
                if (sec2.pivot.isUndefined) {
                    var pivot3: SpritePivot;
                    pivot3 = sec2.pivot;
                    pivot3.centerFactorX = sec2.lib.defaultCenterX;
                    pivot3.centerFactorY = sec2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (sec2.groupName != "torchBulletOff") {
                sec2.groupName = "torchBulletOff";
            }
            if (!sec2.destroyed && sec2.lib != null && sec2.groupName != null) {
                var lib4: SpriteLib;
                lib4 = sec2.lib;
                var groupName4: String;
                groupName4 = sec2.groupName;
                var var128: LibGroup;
                if (groupName4 == null) {
                    var128 = lib4.currentGroup;
                } else {
                    var128 = lib4.groups.get(groupName4);
                }
                sec2.group = var128;
                var lib5: SpriteLib;
                lib5 = sec2.lib;
                var groupName5: String;
                groupName5 = sec2.groupName;
                var var133: LibGroup;
                if (groupName5 == null) {
                    var133 = lib5.currentGroup;
                } else {
                    var133 = lib5.groups.get(groupName5);
                }
                var var136: FrameData;
                if (var133 == null) {
                    var136 = null;
                } else {
                    var136 = var133.frames[0];
                }
                sec2.frameData = var136;
                if (sec2.frameData == null) {
                    throw 'Unknown frame: ${sec2.groupName}(${0})';
                }
                if (sec2.rawTile == null) {
                    sec2.rawTile = sec2.lib.pages[sec2.frameData.page].clone();
                } else {
                    sec2.rawTile.setTexture(sec2.lib.pages[sec2.frameData.page].innerTex);
                }
                if (sec2.lastPage != sec2.frameData.page && sec2.onPageChange != null) {
                    sec2.onPageChange();
                }
                sec2.lastPage = sec2.frameData.page;
                sec2.setFrame(0);
            } else {
                sec2.setEmptyTexture();
            }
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
        var var35: Float;
        if (this.spr != null) {
            var35 = this.spr.x;
        } else {
            var35 = (this.cx + this.xr) * 24.0;
        }
        sec2.x = var35;
        sec2.posChanged = true;
        var var44: Float;
        if (this.spr != null) {
            var44 = this.spr.y;
        } else {
            var44 = (this.cy + this.yr) * 24.0;
        }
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
            if (this._level != null) {
                var var5: LevelMap;
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                if (var5 != null) {
                    var var25: LevelMap;
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var27: Int;
                    var27 = this.cy + 1;
                    var var51: LevelMap;
                    var var53: Int;
                    var var54: Int;
                    if (cx2 < 0 || cx2 >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[cx2 + var27 * var25.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var11: LevelMap;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var51 = null;
                                } else {
                                    var51 = this._level.map;
                                }
                                var53 = this.cx;
                                var54 = this.cy;
                                var19 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var19 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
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
