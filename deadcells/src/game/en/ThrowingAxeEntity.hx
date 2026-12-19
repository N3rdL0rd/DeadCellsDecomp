// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
class ThrowingAxeEntity extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ThrowingAxeEntity);
    public static var __eclids: Array<Int> = [37622, 38538];

    public var weapon: tool.Cooldown.Weapon;
    public var infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var attackData: tool.atk.AttackData;
    public var originCx: Int;
    public var originCy: Int;
    public var lastCx: Int;
    public var lastCy: Int;
    public var isGoingDown: Bool;
    public var canTouch: Bool;

    public function new(from: Entity, w: tool.Cooldown.Weapon, angle: Float) {
        var var16: String = "";
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
        this.onScreenPadding = 400;
        var weaponItem: tool.InventItem = this.weapon.item;
        if (weaponItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = weaponItem.kind;
            switch (kind2) {
                case Weapon(enumParam107):
                    var16 = enumParam107;
                case Active(enumParam108):
                    var16 = enumParam108;
                case Talisman(enumParam109):
                    var16 = enumParam109;
                case BagItem(enumParam110):
                    var16 = enumParam110;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam111):
                    var16 = enumParam111;
                case PreciousLoot(enumParam112):
                    var16 = enumParam112;
                case Meta(enumParam113):
                    var16 = enumParam113;
                case Perk(enumParam114):
                    var16 = enumParam114;
                case Skin(enumParam115):
                    var16 = enumParam115;
                case Head(enumParam116):
                    var16 = enumParam116;
                case Aspect(enumParam117):
                    var16 = enumParam117;
                case BossRushStatueUnlock(enumParam118):
                    var16 = enumParam118;
            }
            weaponItem._itemData = dataItem.byId.get(var16);
        }
        this.infos = weaponItem._itemData;
        this.radius = 0.5 * cast(this.infos.props.range, Float) * 24.0;
        this.hei = cast(this.infos.props.range, Float) * 24.0;
        super.setPosPixel(w.get_shootX(), w.get_shootY());
        this.lastCx = this.originCx = this.cx;
        this.lastCy = this.originCy = this.cy;
        this.updateStatus();
        var var61: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var61) {
            this.onDirChange(var61);
        }
        this.dir = var61;
        this.set_canTouch(true);
        var speed: Null<Float> = this.infos.props.speed;
        this.dx = Math.cos(angle) * 0.9 * cast(speed, Float) * this.dir;
        this.dy = Math.sin(angle) * 0.9 * cast(speed, Float);
        this.isGoingDown = false;
        this.frict = 1.0;
        this.hasGravity = true;
        this.gravity = cast(this.infos.props.power, Float);
        this.collisionMode = CollisionMode.None;
        this.attackData = tool.atk.AttackUtils.createFromHeroWeapon(this.weapon, null);
        this.attackData.carrier = this;
        this.attackData.addTag(7);
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                super.setAffectS(123, 99999.0, this.parent.getHighestAffectValue(123), null);
            }
        }
    }

    public function set_canTouch(v: Bool): Bool {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var53: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var55: LibGroup;
        var var58: FrameData;
        var var33: h2d.BlendMode;
        if (v != this.canTouch && this.spr != null) {
            var spr2: HSprite = this.spr;
            var var7: String = (v ? "throwingAxe" : "throwingAxeOff");
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (var7 == null) {
                    spr2.groupName = null;
                    spr2.group = null;
                    spr2.frameData = null;
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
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
            if (var7 != null && var7 != spr2.groupName) {
                spr2.groupName = var7;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var53 = lib3.currentGroup;
                } else {
                    var53 = lib3.groups.get(groupName2);
                }
                spr2.group = var53;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var55 = lib2.currentGroup;
                } else {
                    var55 = lib2.groups.get(groupName3);
                }
                if (var55 == null) {
                    var58 = null;
                } else {
                    var58 = var55.frames[0];
                }
                spr2.frameData = var58;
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
            var spr3: HSprite = this.spr;
            if (v) {
                var33 = h2d.BlendMode.None;
            } else {
                var33 = h2d.BlendMode.Add;
            }
            spr3.blendMode = var33;
        }
        this.canTouch = v;
        return v;
    }

    public function updateStatus(): Void {
        this.lastCx = this.cx;
        this.lastCy = this.cy;
        var var2: LevelMap;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var hardColl: Bool;
        if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
            if (cx2 < 0 || cx2 >= var2.wid || cy2 < 0 || cy2 >= var2.hei || var2.collisions[cx2 + cy2 * var2.wid] & 225 == 1) {
                var var14: Bool;
                if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
                    if (var2.collisions[cx2 + cy2 * var2.wid] & 8 != 0) {
                        if (cx2 < 0 || cx2 >= var2.wid || cy2 + 1 < 0 || cy2 + 1 >= var2.hei || var2.collisions[cx2 + (cy2 + 1) * var2.wid] & 1 != 0) {
                            var14 = cx2 >= 0 && cx2 < var2.wid && cy2 - 1 >= 0 && cy2 - 1 < var2.hei && var2.collisions[cx2 + (cy2 - 1) * var2.wid] & 512 != 0;
                        } else {
                            var14 = true;
                        }
                    } else {
                        var14 = false;
                    }
                } else {
                    var14 = false;
                }
                hardColl = !var14;
            } else {
                hardColl = false;
            }
        } else {
            hardColl = false;
        }
        if (this.canTouch && hardColl) {
            this.set_canTouch(false);
        } else {
            if (!this.canTouch && !hardColl) {
                var var123: Int;
                var123 = this.originCx;
                var var124: Int;
                var124 = this.originCy;
                var var125: Int;
                var125 = this.cx;
                var var126: Int;
                var126 = this.cy;
                var var8: LevelMap;
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                var var130: Bool;
                if (var8 == null) {
                    var130 = true;
                } else {
                    var var132: LevelMap;
                    if (this._level == null) {
                        var132 = null;
                    } else {
                        var132 = this._level.map;
                    }
                    var var20: LevelMap;
                    var var23: Bool;
                    if (var123 >= 0 && var123 < var132.wid && var124 >= 0 && var124 < var132.hei) {
                        if (var123 < 0 || var123 >= var132.wid || var124 < 0 || var124 >= var132.hei || var132.collisions[var123 + var124 * var132.wid] & 1 != 0 && var132.collisions[var123 + var124 * var132.wid] & 4 == 0) {
                            if (this._level == null) {
                                var20 = null;
                            } else {
                                var20 = this._level.map;
                            }
                            if (var123 >= 0 && var123 < var20.wid && var124 >= 0 && var124 < var20.hei) {
                                if (var20.collisions[var123 + var124 * var20.wid] & 8 != 0) {
                                    if (var123 < 0 || var123 >= var20.wid || var124 + 1 < 0 || var124 + 1 >= var20.hei || var20.collisions[var123 + (var124 + 1) * var20.wid] & 1 != 0) {
                                        var23 = var123 >= 0 && var123 < var20.wid && var124 - 1 >= 0 && var124 - 1 < var20.hei && var20.collisions[var123 + (var124 - 1) * var20.wid] & 512 != 0;
                                    } else {
                                        var23 = true;
                                    }
                                } else {
                                    var23 = false;
                                }
                            } else {
                                var23 = false;
                            }
                        } else {
                            var23 = true;
                        }
                    } else {
                        if (this._level == null) {
                            var20 = null;
                        } else {
                            var20 = this._level.map;
                        }
                        if (var123 >= 0 && var123 < var20.wid && var124 >= 0 && var124 < var20.hei) {
                            if (var20.collisions[var123 + var124 * var20.wid] & 8 != 0) {
                                if (var123 < 0 || var123 >= var20.wid || var124 + 1 < 0 || var124 + 1 >= var20.hei || var20.collisions[var123 + (var124 + 1) * var20.wid] & 1 != 0) {
                                    var23 = var123 >= 0 && var123 < var20.wid && var124 - 1 >= 0 && var124 - 1 < var20.hei && var20.collisions[var123 + (var124 - 1) * var20.wid] & 512 != 0;
                                } else {
                                    var23 = true;
                                }
                            } else {
                                var23 = false;
                            }
                        } else {
                            var23 = false;
                        }
                    }
                    if (!var23) {
                        if (null != null) {
                            var var219: LevelMap;
                            if (this._level == null) {
                                var219 = null;
                            } else {
                                var219 = this._level.map;
                            }
                            var var221: Int;
                            var221 = cast(null, Int);
                            var var224: Int;
                            var224 = var123 + var124 * var219.wid;
                            if (var224 >= var219.fastSpots.length) {
                                var130 = false;
                            } else {
                                var var26: SpotFlags;
                                var26 = var219.fastSpots[var224];
                                var var235: Bool;
                                if (var26 != null) {
                                    var var230: Int;
                                    if (var221 > 31) {
                                        var230 = var26.high;
                                    } else {
                                        var230 = var26.low;
                                    }
                                    var235 = var230 & 1 << var221 != 0;
                                } else {
                                    var235 = false;
                                }
                                var130 = var235;
                            }
                        } else {
                            var130 = false;
                        }
                    } else {
                        var130 = true;
                    }
                }
                var var360: Bool;
                if (var130) {
                    var var239: LevelMap;
                    if (this._level == null) {
                        var239 = null;
                    } else {
                        var239 = this._level.map;
                    }
                    var var242: Bool;
                    if (var239 == null) {
                        var242 = true;
                    } else {
                        var var244: LevelMap;
                        if (this._level == null) {
                            var244 = null;
                        } else {
                            var244 = this._level.map;
                        }
                        var var280: LevelMap;
                        var var29: Bool;
                        if (var125 >= 0 && var125 < var244.wid && var126 >= 0 && var126 < var244.hei) {
                            if (var125 < 0 || var125 >= var244.wid || var126 < 0 || var126 >= var244.hei || var244.collisions[var125 + var126 * var244.wid] & 1 != 0 && var244.collisions[var125 + var126 * var244.wid] & 4 == 0) {
                                if (this._level == null) {
                                    var280 = null;
                                } else {
                                    var280 = this._level.map;
                                }
                                if (var125 >= 0 && var125 < var280.wid && var126 >= 0 && var126 < var280.hei) {
                                    if (var280.collisions[var125 + var126 * var280.wid] & 8 != 0) {
                                        if (var125 < 0 || var125 >= var280.wid || var126 + 1 < 0 || var126 + 1 >= var280.hei || var280.collisions[var125 + (var126 + 1) * var280.wid] & 1 != 0) {
                                            var29 = var125 >= 0 && var125 < var280.wid && var126 - 1 >= 0 && var126 - 1 < var280.hei && var280.collisions[var125 + (var126 - 1) * var280.wid] & 512 != 0;
                                        } else {
                                            var29 = true;
                                        }
                                    } else {
                                        var29 = false;
                                    }
                                } else {
                                    var29 = false;
                                }
                            } else {
                                var29 = true;
                            }
                        } else {
                            if (this._level == null) {
                                var280 = null;
                            } else {
                                var280 = this._level.map;
                            }
                            if (var125 >= 0 && var125 < var280.wid && var126 >= 0 && var126 < var280.hei) {
                                if (var280.collisions[var125 + var126 * var280.wid] & 8 != 0) {
                                    if (var125 < 0 || var125 >= var280.wid || var126 + 1 < 0 || var126 + 1 >= var280.hei || var280.collisions[var125 + (var126 + 1) * var280.wid] & 1 != 0) {
                                        var29 = var125 >= 0 && var125 < var280.wid && var126 - 1 >= 0 && var126 - 1 < var280.hei && var280.collisions[var125 + (var126 - 1) * var280.wid] & 512 != 0;
                                    } else {
                                        var29 = true;
                                    }
                                } else {
                                    var29 = false;
                                }
                            } else {
                                var29 = false;
                            }
                        }
                        if (!var29) {
                            if (null != null) {
                                var var336: LevelMap;
                                if (this._level == null) {
                                    var336 = null;
                                } else {
                                    var336 = this._level.map;
                                }
                                var var338: Int;
                                var338 = cast(null, Int);
                                var var341: Int;
                                var341 = var125 + var126 * var336.wid;
                                if (var341 >= var336.fastSpots.length) {
                                    var242 = false;
                                } else {
                                    var var347: SpotFlags;
                                    var347 = var336.fastSpots[var341];
                                    var var356: Bool;
                                    if (var347 != null) {
                                        var var351: Int;
                                        if (var338 > 31) {
                                            var351 = var347.high;
                                        } else {
                                            var351 = var347.low;
                                        }
                                        var356 = var351 & 1 << var338 != 0;
                                    } else {
                                        var356 = false;
                                    }
                                    var242 = var356;
                                }
                            } else {
                                var242 = false;
                            }
                        } else {
                            var242 = true;
                        }
                    }
                    var360 = !var242;
                } else {
                    var360 = true;
                }
                var var363: Bool;
                if (var360) {
                    var363 = false;
                } else {
                    var var364: Int;
                    var364 = var126 - var124;
                    var var365: Int;
                    var365 = var125 - var123;
                    var var367: Int;
                    var367 = (var364 < 0 ? -var364 : var364);
                    var var369: Int;
                    var369 = (var365 < 0 ? -var365 : var365);
                    var var370: Bool;
                    var370 = var367 > var369;
                    if (var367 > var369) {
                        var var371: Int;
                        var371 = var123;
                        var123 = var124;
                        var124 = var371;
                        var var372: Int;
                        var372 = var125;
                        var125 = var126;
                        var126 = var372;
                    }
                    if (var125 < var123) {
                        var var373: Int;
                        var373 = var123;
                        var123 = var125;
                        var125 = var373;
                        var var374: Int;
                        var374 = var124;
                        var124 = var126;
                        var126 = var374;
                    }
                    var var375: Int;
                    var375 = var125 - var123;
                    var var376: Int;
                    var376 = var126 - var124;
                    var var377: Int;
                    var377 = Math.floor((var126 - var124 < 0 ? -var376 : var376));
                    var var380: Int;
                    var380 = Math.floor(var375 / 2.0);
                    var var35: Int;
                    var35 = var124;
                    var var36: Int;
                    var36 = (var124 < var126 ? 1 : -1);
                    var var30: Bool;
                    var30 = true;
                    if (var370) {
                        var var39: Int;
                        var39 = var125 + 1;
                        for (var381 in var123...var39) {
                            var var383: LevelMap;
                            if (this._level == null) {
                                var383 = null;
                            } else {
                                var383 = this._level.map;
                            }
                            var var38: Bool;
                            if (var383 == null) {
                                var38 = true;
                            } else {
                                var var386: LevelMap;
                                if (this._level == null) {
                                    var386 = null;
                                } else {
                                    var386 = this._level.map;
                                }
                                var var419: LevelMap;
                                var var46: Bool;
                                if (var35 >= 0 && var35 < var386.wid && var381 >= 0 && var381 < var386.hei) {
                                    if (var35 < 0 || var35 >= var386.wid || var381 < 0 || var381 >= var386.hei || var386.collisions[var35 + var381 * var386.wid] & 1 != 0 && var386.collisions[var35 + var381 * var386.wid] & 4 == 0) {
                                        if (this._level == null) {
                                            var419 = null;
                                        } else {
                                            var419 = this._level.map;
                                        }
                                        if (var35 >= 0 && var35 < var419.wid && var381 >= 0 && var381 < var419.hei) {
                                            if (var419.collisions[var35 + var381 * var419.wid] & 8 != 0) {
                                                if (var35 < 0 || var35 >= var419.wid || var381 + 1 < 0 || var381 + 1 >= var419.hei || var419.collisions[var35 + (var381 + 1) * var419.wid] & 1 != 0) {
                                                    var46 = var35 >= 0 && var35 < var419.wid && var381 - 1 >= 0 && var381 - 1 < var419.hei && var419.collisions[var35 + (var381 - 1) * var419.wid] & 512 != 0;
                                                } else {
                                                    var46 = true;
                                                }
                                            } else {
                                                var46 = false;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var419 = null;
                                    } else {
                                        var419 = this._level.map;
                                    }
                                    if (var35 >= 0 && var35 < var419.wid && var381 >= 0 && var381 < var419.hei) {
                                        if (var419.collisions[var35 + var381 * var419.wid] & 8 != 0) {
                                            if (var35 < 0 || var35 >= var419.wid || var381 + 1 < 0 || var381 + 1 >= var419.hei || var419.collisions[var35 + (var381 + 1) * var419.wid] & 1 != 0) {
                                                var46 = var35 >= 0 && var35 < var419.wid && var381 - 1 >= 0 && var381 - 1 < var419.hei && var419.collisions[var35 + (var381 - 1) * var419.wid] & 512 != 0;
                                            } else {
                                                var46 = true;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                }
                                if (!var46) {
                                    if (null != null) {
                                        var var473: LevelMap;
                                        if (this._level == null) {
                                            var473 = null;
                                        } else {
                                            var473 = this._level.map;
                                        }
                                        var var475: Int;
                                        var475 = cast(null, Int);
                                        var var478: Int;
                                        var478 = var35 + var381 * var473.wid;
                                        if (var478 >= var473.fastSpots.length) {
                                            var38 = false;
                                        } else {
                                            var var484: SpotFlags;
                                            var484 = var473.fastSpots[var478];
                                            var var493: Bool;
                                            if (var484 != null) {
                                                var var488: Int;
                                                if (var475 > 31) {
                                                    var488 = var484.high;
                                                } else {
                                                    var488 = var484.low;
                                                }
                                                var493 = var488 & 1 << var475 != 0;
                                            } else {
                                                var493 = false;
                                            }
                                            var38 = var493;
                                        }
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = true;
                                }
                            }
                            if (!var38) {
                                var30 = false;
                                break;
                            }
                            var var497: Int;
                            var497 = var380 - var377;
                            var380 = var497;
                            if (var497 < 0) {
                                var35 += var36;
                                var380 += var375;
                            }
                        }
                    } else {
                        var var503: Int;
                        var503 = var125 + 1;
                        for (var504 in var123...var503) {
                            var var506: LevelMap;
                            if (this._level == null) {
                                var506 = null;
                            } else {
                                var506 = this._level.map;
                            }
                            var var509: Bool;
                            if (var506 == null) {
                                var509 = true;
                            } else {
                                var var511: LevelMap;
                                if (this._level == null) {
                                    var511 = null;
                                } else {
                                    var511 = this._level.map;
                                }
                                var var547: LevelMap;
                                var var602: Bool;
                                if (var504 >= 0 && var504 < var511.wid && var35 >= 0 && var35 < var511.hei) {
                                    if (var504 < 0 || var504 >= var511.wid || var35 < 0 || var35 >= var511.hei || var511.collisions[var504 + var35 * var511.wid] & 1 != 0 && var511.collisions[var504 + var35 * var511.wid] & 4 == 0) {
                                        if (this._level == null) {
                                            var547 = null;
                                        } else {
                                            var547 = this._level.map;
                                        }
                                        if (var504 >= 0 && var504 < var547.wid && var35 >= 0 && var35 < var547.hei) {
                                            if (var547.collisions[var504 + var35 * var547.wid] & 8 != 0) {
                                                if (var504 < 0 || var504 >= var547.wid || var35 + 1 < 0 || var35 + 1 >= var547.hei || var547.collisions[var504 + (var35 + 1) * var547.wid] & 1 != 0) {
                                                    var602 = var504 >= 0 && var504 < var547.wid && var35 - 1 >= 0 && var35 - 1 < var547.hei && var547.collisions[var504 + (var35 - 1) * var547.wid] & 512 != 0;
                                                } else {
                                                    var602 = true;
                                                }
                                            } else {
                                                var602 = false;
                                            }
                                        } else {
                                            var602 = false;
                                        }
                                    } else {
                                        var602 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var547 = null;
                                    } else {
                                        var547 = this._level.map;
                                    }
                                    if (var504 >= 0 && var504 < var547.wid && var35 >= 0 && var35 < var547.hei) {
                                        if (var547.collisions[var504 + var35 * var547.wid] & 8 != 0) {
                                            if (var504 < 0 || var504 >= var547.wid || var35 + 1 < 0 || var35 + 1 >= var547.hei || var547.collisions[var504 + (var35 + 1) * var547.wid] & 1 != 0) {
                                                var602 = var504 >= 0 && var504 < var547.wid && var35 - 1 >= 0 && var35 - 1 < var547.hei && var547.collisions[var504 + (var35 - 1) * var547.wid] & 512 != 0;
                                            } else {
                                                var602 = true;
                                            }
                                        } else {
                                            var602 = false;
                                        }
                                    } else {
                                        var602 = false;
                                    }
                                }
                                if (!var602) {
                                    if (null != null) {
                                        var var604: LevelMap;
                                        if (this._level == null) {
                                            var604 = null;
                                        } else {
                                            var604 = this._level.map;
                                        }
                                        var var606: Int;
                                        var606 = cast(null, Int);
                                        var var609: Int;
                                        var609 = var504 + var35 * var604.wid;
                                        if (var609 >= var604.fastSpots.length) {
                                            var509 = false;
                                        } else {
                                            var var615: SpotFlags;
                                            var615 = var604.fastSpots[var609];
                                            var var624: Bool;
                                            if (var615 != null) {
                                                var var619: Int;
                                                if (var606 > 31) {
                                                    var619 = var615.high;
                                                } else {
                                                    var619 = var615.low;
                                                }
                                                var624 = var619 & 1 << var606 != 0;
                                            } else {
                                                var624 = false;
                                            }
                                            var509 = var624;
                                        }
                                    } else {
                                        var509 = false;
                                    }
                                } else {
                                    var509 = true;
                                }
                            }
                            if (!var509) {
                                var30 = false;
                                break;
                            }
                            var var628: Int;
                            var628 = var380 - var377;
                            var380 = var628;
                            if (var628 < 0) {
                                var35 += var36;
                                var380 += var375;
                            }
                        }
                    }
                    var363 = var30;
                }
                if (var363) {
                    this.set_canTouch(true);
                }
            }
        }
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "throwingAxe", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        super.setGlowColor(cast(this.infos.props.color, Int), null, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = Math.PI;
        super.set_easeSpritePos(true);
    }

    public override function onTouch(e: Entity): Void {
        var var13: Bool;
        var var9: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var88: Bool;
        var var95: Int;
        var var106: Int;
        var var115: Int;
        var var126: Int;
        var var127: Int;
        var var29: Int;
        var var30: Int;
        var var31: Int;
        var var129: LevelMap;
        var var16: LevelMap;
        var var37: Bool;
        var var215: LevelMap;
        var var217: Int;
        var var220: Int;
        var var40: Bool;
        var var41: SpotFlags;
        var var225: Int;
        var var231: LevelMap;
        var var35: LevelMap;
        var var44: Bool;
        var var322: LevelMap;
        var var324: Int;
        var var327: Int;
        var var45: Bool;
        var var332: SpotFlags;
        var var336: Int;
        var var341: Bool;
        var var344: Int;
        var var345: Int;
        var var347: Int;
        var var349: Int;
        var var350: Bool;
        var var351: Int;
        var var352: Int;
        var var353: Int;
        var var354: Int;
        var var356: Int;
        var var360: Int;
        var var49: Int;
        var var50: Int;
        var var361: Bool;
        var var52: Int;
        var var364: LevelMap;
        var wid2: Int;
        var var383: Bool;
        var wid3: Int;
        var var397: LevelMap;
        var var58: Bool;
        var var451: LevelMap;
        var var453: Int;
        var wid4: Int;
        var var456: Int;
        var var60: Bool;
        var var461: SpotFlags;
        var var465: Int;
        var var471: Int;
        var var477: Int;
        var var480: LevelMap;
        var wid5: Int;
        var var502: Bool;
        var wid6: Int;
        var var516: LevelMap;
        var var571: Bool;
        var var573: LevelMap;
        var var575: Int;
        var wid7: Int;
        var var578: Int;
        var var581: Bool;
        var var584: SpotFlags;
        var var588: Int;
        var var594: Int;
        var var598: Int;
        var var599: Int;
        var var600: Int;
        var var601: Int;
        var var61: ((Int, Int) -> Bool);
        var var605: Int;
        var var606: Int;
        var var608: Int;
        var var610: Int;
        var var611: Bool;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var615: Int;
        var var619: Int;
        var var623: Int;
        var var624: Int;
        var var625: Int;
        var var626: Bool;
        var var629: Int;
        var var633: Int;
        var var639: Int;
        var var643: Int;
        super.onTouch(e);
        if (this.canTouch) {
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var13 = false;
            } else {
                if (this._level == null) {
                    var9 = null;
                } else {
                    var9 = this._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var13 = eCx < 0 || eCx >= var9.wid || eCy < 0 || eCy >= var9.hei || var9.collisions[eCx + eCy * var9.wid] & 1 != 0;
            }
            if (var13) {
                var88 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var95 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var106 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var115 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var126 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var127 = var95;
                    var29 = var106;
                    var30 = var115;
                    var31 = var126;
                    if (this._level == null) {
                        var129 = null;
                    } else {
                        var129 = this._level.map;
                    }
                    if (var95 >= 0 && var95 < var129.wid && var106 >= 0 && var106 < var129.hei) {
                        if (var95 < 0 || var95 >= var129.wid || var106 < 0 || var106 >= var129.hei || var129.collisions[var95 + var106 * var129.wid] & 1 != 0 && var129.collisions[var95 + var106 * var129.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var16 = null;
                                } else {
                                    var16 = this._level.map;
                                }
                                if (var95 >= 0 && var95 < var16.wid && var106 >= 0 && var106 < var16.hei) {
                                    if (var16.collisions[var95 + var106 * var16.wid] & 8 != 0) {
                                        if (var95 < 0 || var95 >= var16.wid || var106 + 1 < 0 || var106 + 1 >= var16.hei || var16.collisions[var95 + (var106 + 1) * var16.wid] & 1 != 0) {
                                            var37 = var95 >= 0 && var95 < var16.wid && var106 - 1 >= 0 && var106 - 1 < var16.hei && var16.collisions[var95 + (var106 - 1) * var16.wid] & 512 != 0;
                                        } else {
                                            var37 = true;
                                        }
                                    } else {
                                        var37 = false;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var16 = null;
                            } else {
                                var16 = this._level.map;
                            }
                            if (var95 >= 0 && var95 < var16.wid && var106 >= 0 && var106 < var16.hei) {
                                if (var16.collisions[var95 + var106 * var16.wid] & 8 != 0) {
                                    if (var95 < 0 || var95 >= var16.wid || var106 + 1 < 0 || var106 + 1 >= var16.hei || var16.collisions[var95 + (var106 + 1) * var16.wid] & 1 != 0) {
                                        var37 = var95 >= 0 && var95 < var16.wid && var106 - 1 >= 0 && var106 - 1 < var16.hei && var16.collisions[var95 + (var106 - 1) * var16.wid] & 512 != 0;
                                    } else {
                                        var37 = true;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = false;
                        }
                    }
                    if (!var37) {
                        if (this._level == null) {
                            var215 = null;
                        } else {
                            var215 = this._level.map;
                        }
                        var217 = cast(null, Int);
                        var220 = var95 + var106 * var215.wid;
                        if (var220 >= var215.fastSpots.length) {
                            var40 = false;
                        } else {
                            var41 = var215.fastSpots[var220];
                            if (var41 != null) {
                                if (var217 > 31) {
                                    var225 = var41.high;
                                } else {
                                    var225 = var41.low;
                                }
                                var40 = var225 & 1 << var217 != 0;
                            } else {
                                var40 = false;
                            }
                        }
                    } else {
                        var40 = true;
                    }
                    if (var40) {
                        if (this._level == null) {
                            var231 = null;
                        } else {
                            var231 = this._level.map;
                        }
                        if (var115 >= 0 && var115 < var231.wid && var126 >= 0 && var126 < var231.hei) {
                            if (var115 < 0 || var115 >= var231.wid || var126 < 0 || var126 >= var231.hei || var231.collisions[var115 + var126 * var231.wid] & 1 != 0 && var231.collisions[var115 + var126 * var231.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var35 = null;
                                    } else {
                                        var35 = this._level.map;
                                    }
                                    if (var115 >= 0 && var115 < var35.wid && var126 >= 0 && var126 < var35.hei) {
                                        if (var35.collisions[var115 + var126 * var35.wid] & 8 != 0) {
                                            if (var115 < 0 || var115 >= var35.wid || var126 + 1 < 0 || var126 + 1 >= var35.hei || var35.collisions[var115 + (var126 + 1) * var35.wid] & 1 != 0) {
                                                var44 = var115 >= 0 && var115 < var35.wid && var126 - 1 >= 0 && var126 - 1 < var35.hei && var35.collisions[var115 + (var126 - 1) * var35.wid] & 512 != 0;
                                            } else {
                                                var44 = true;
                                            }
                                        } else {
                                            var44 = false;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = this._level.map;
                                }
                                if (var115 >= 0 && var115 < var35.wid && var126 >= 0 && var126 < var35.hei) {
                                    if (var35.collisions[var115 + var126 * var35.wid] & 8 != 0) {
                                        if (var115 < 0 || var115 >= var35.wid || var126 + 1 < 0 || var126 + 1 >= var35.hei || var35.collisions[var115 + (var126 + 1) * var35.wid] & 1 != 0) {
                                            var44 = var115 >= 0 && var115 < var35.wid && var126 - 1 >= 0 && var126 - 1 < var35.hei && var35.collisions[var115 + (var126 - 1) * var35.wid] & 512 != 0;
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        }
                        if (!var44) {
                            if (this._level == null) {
                                var322 = null;
                            } else {
                                var322 = this._level.map;
                            }
                            var324 = cast(null, Int);
                            var327 = var115 + var126 * var322.wid;
                            if (var327 >= var322.fastSpots.length) {
                                var45 = false;
                            } else {
                                var332 = var322.fastSpots[var327];
                                if (var332 != null) {
                                    if (var324 > 31) {
                                        var336 = var332.high;
                                    } else {
                                        var336 = var332.low;
                                    }
                                    var45 = var336 & 1 << var324 != 0;
                                } else {
                                    var45 = false;
                                }
                            }
                        } else {
                            var45 = true;
                        }
                        var341 = !var45;
                    } else {
                        var341 = true;
                    }
                    if (var341) {
                        var88 = false;
                    } else {
                        var344 = var126 - var106;
                        var345 = var115 - var95;
                        var347 = (var344 < 0 ? -var344 : var344);
                        var349 = (var345 < 0 ? -var345 : var345);
                        var350 = var347 > var349;
                        if (var347 > var349) {
                            var127 = var106;
                            var29 = var95;
                            var30 = var126;
                            var31 = var115;
                        }
                        if (var30 < var127) {
                            var351 = var127;
                            var127 = var30;
                            var30 = var351;
                            var352 = var29;
                            var29 = var31;
                            var31 = var352;
                        }
                        var353 = var30 - var127;
                        var354 = var31 - var29;
                        var356 = Math.floor((var31 - var29 < 0 ? -var354 : var354));
                        var360 = Math.floor(var353 / 2.0);
                        var49 = var29;
                        var50 = (var29 < var31 ? 1 : -1);
                        var361 = true;
                        if (var350) {
                            var52 = var30 + 1;
                            for (var362 in var127...var52) {
                                if (this._level == null) {
                                    var364 = null;
                                } else {
                                    var364 = this._level.map;
                                }
                                if (var49 >= 0 && var49 < var364.wid && var362 >= 0 && var362 < var364.hei) {
                                    if (var49 >= 0 && var49 < var364.wid && var362 >= 0 && var362 < var364.hei) {
                                        wid2 = var364.wid;
                                        var383 = var364.collisions[var49 + var362 * var364.wid] & 1 != 0;
                                    } else {
                                        var383 = true;
                                    }
                                    if (var383) {
                                        wid3 = var364.wid;
                                        if (var364.collisions[var49 + var362 * var364.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var397 = null;
                                                } else {
                                                    var397 = this._level.map;
                                                }
                                                if (var49 >= 0 && var49 < var397.wid && var362 >= 0 && var362 < var397.hei) {
                                                    if (var397.collisions[var49 + var362 * var397.wid] & 8 != 0) {
                                                        if (var49 < 0 || var49 >= var397.wid || var362 + 1 < 0 || var362 + 1 >= var397.hei || var397.collisions[var49 + (var362 + 1) * var397.wid] & 1 != 0) {
                                                            var58 = var49 >= 0 && var49 < var397.wid && var362 - 1 >= 0 && var362 - 1 < var397.hei && var397.collisions[var49 + (var362 - 1) * var397.wid] & 512 != 0;
                                                        } else {
                                                            var58 = true;
                                                        }
                                                    } else {
                                                        var58 = false;
                                                    }
                                                } else {
                                                    var58 = false;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        var58 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var397 = null;
                                        } else {
                                            var397 = this._level.map;
                                        }
                                        if (var49 >= 0 && var49 < var397.wid && var362 >= 0 && var362 < var397.hei) {
                                            if (var397.collisions[var49 + var362 * var397.wid] & 8 != 0) {
                                                if (var49 < 0 || var49 >= var397.wid || var362 + 1 < 0 || var362 + 1 >= var397.hei || var397.collisions[var49 + (var362 + 1) * var397.wid] & 1 != 0) {
                                                    var58 = var49 >= 0 && var49 < var397.wid && var362 - 1 >= 0 && var362 - 1 < var397.hei && var397.collisions[var49 + (var362 - 1) * var397.wid] & 512 != 0;
                                                } else {
                                                    var58 = true;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                }
                                if (!var58) {
                                    if (this._level == null) {
                                        var451 = null;
                                    } else {
                                        var451 = this._level.map;
                                    }
                                    var453 = cast(null, Int);
                                    wid4 = var451.wid;
                                    var456 = var49 + var362 * var451.wid;
                                    if (var456 >= var451.fastSpots.length) {
                                        var60 = false;
                                    } else {
                                        var461 = var451.fastSpots[var456];
                                        if (var461 != null) {
                                            if (var453 > 31) {
                                                var465 = var461.high;
                                            } else {
                                                var465 = var461.low;
                                            }
                                            var60 = var465 & 1 << var453 != 0;
                                        } else {
                                            var60 = false;
                                        }
                                    }
                                } else {
                                    var60 = true;
                                }
                                if (!var60) {
                                    var361 = false;
                                    break;
                                }
                                var471 = var360 - var356;
                                var360 = var471;
                                if (var471 < 0) {
                                    var49 += var50;
                                    var360 += var353;
                                }
                            }
                        } else {
                            var477 = var30 + 1;
                            for (var478 in var127...var477) {
                                if (this._level == null) {
                                    var480 = null;
                                } else {
                                    var480 = this._level.map;
                                }
                                if (var478 >= 0 && var478 < var480.wid && var49 >= 0 && var49 < var480.hei) {
                                    if (var478 >= 0 && var478 < var480.wid && var49 >= 0 && var49 < var480.hei) {
                                        wid5 = var480.wid;
                                        var502 = var480.collisions[var478 + var49 * var480.wid] & 1 != 0;
                                    } else {
                                        var502 = true;
                                    }
                                    if (var502) {
                                        wid6 = var480.wid;
                                        if (var480.collisions[var478 + var49 * var480.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var516 = null;
                                                } else {
                                                    var516 = this._level.map;
                                                }
                                                if (var478 >= 0 && var478 < var516.wid && var49 >= 0 && var49 < var516.hei) {
                                                    if (var516.collisions[var478 + var49 * var516.wid] & 8 != 0) {
                                                        if (var478 < 0 || var478 >= var516.wid || var49 + 1 < 0 || var49 + 1 >= var516.hei || var516.collisions[var478 + (var49 + 1) * var516.wid] & 1 != 0) {
                                                            var571 = var478 >= 0 && var478 < var516.wid && var49 - 1 >= 0 && var49 - 1 < var516.hei && var516.collisions[var478 + (var49 - 1) * var516.wid] & 512 != 0;
                                                        } else {
                                                            var571 = true;
                                                        }
                                                    } else {
                                                        var571 = false;
                                                    }
                                                } else {
                                                    var571 = false;
                                                }
                                            } else {
                                                var571 = false;
                                            }
                                        } else {
                                            var571 = true;
                                        }
                                    } else {
                                        var571 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var516 = null;
                                        } else {
                                            var516 = this._level.map;
                                        }
                                        if (var478 >= 0 && var478 < var516.wid && var49 >= 0 && var49 < var516.hei) {
                                            if (var516.collisions[var478 + var49 * var516.wid] & 8 != 0) {
                                                if (var478 < 0 || var478 >= var516.wid || var49 + 1 < 0 || var49 + 1 >= var516.hei || var516.collisions[var478 + (var49 + 1) * var516.wid] & 1 != 0) {
                                                    var571 = var478 >= 0 && var478 < var516.wid && var49 - 1 >= 0 && var49 - 1 < var516.hei && var516.collisions[var478 + (var49 - 1) * var516.wid] & 512 != 0;
                                                } else {
                                                    var571 = true;
                                                }
                                            } else {
                                                var571 = false;
                                            }
                                        } else {
                                            var571 = false;
                                        }
                                    } else {
                                        var571 = false;
                                    }
                                }
                                if (!var571) {
                                    if (this._level == null) {
                                        var573 = null;
                                    } else {
                                        var573 = this._level.map;
                                    }
                                    var575 = cast(null, Int);
                                    wid7 = var573.wid;
                                    var578 = var478 + var49 * var573.wid;
                                    if (var578 >= var573.fastSpots.length) {
                                        var581 = false;
                                    } else {
                                        var584 = var573.fastSpots[var578];
                                        if (var584 != null) {
                                            if (var575 > 31) {
                                                var588 = var584.high;
                                            } else {
                                                var588 = var584.low;
                                            }
                                            var581 = var588 & 1 << var575 != 0;
                                        } else {
                                            var581 = false;
                                        }
                                    }
                                } else {
                                    var581 = true;
                                }
                                if (!var581) {
                                    var361 = false;
                                    break;
                                }
                                var594 = var360 - var356;
                                var360 = var594;
                                if (var594 < 0) {
                                    var49 += var50;
                                    var360 += var353;
                                }
                            }
                        }
                        var88 = var361;
                    }
                } else {
                    var598 = var95;
                    var599 = var106;
                    var600 = var115;
                    var601 = var126;
                    if (false) {
                        var61 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var61 = this.isPositionEmpty;
                    }
                    if (var61(var95, var106) && var61(var115, var126)) {
                        var605 = var126 - var106;
                        var606 = var115 - var95;
                        var608 = (var605 < 0 ? -var605 : var605);
                        var610 = (var606 < 0 ? -var606 : var606);
                        var611 = var608 > var610;
                        if (var608 > var610) {
                            var598 = var106;
                            var599 = var95;
                            var600 = var126;
                            var601 = var115;
                        }
                        if (var600 < var598) {
                            var612 = var598;
                            var598 = var600;
                            var600 = var612;
                            var613 = var599;
                            var599 = var601;
                            var601 = var613;
                        }
                        var614 = var600 - var598;
                        var615 = var601 - var599;
                        var619 = Math.floor((var601 - var599 < 0 ? -var615 : var615));
                        var623 = Math.floor(var614 / 2.0);
                        var624 = var599;
                        var625 = (var599 < var601 ? 1 : -1);
                        var626 = true;
                        if (var611) {
                            var629 = var600 + 1;
                            for (var630 in var598...var629) {
                                if (!var61(var624, var630)) {
                                    var626 = false;
                                    break;
                                }
                                var633 = var623 - var619;
                                var623 = var633;
                                if (var633 < 0) {
                                    var624 += var625;
                                    var623 += var614;
                                }
                            }
                        } else {
                            var639 = var600 + 1;
                            for (var640 in var598...var639) {
                                if (!var61(var640, var624)) {
                                    var626 = false;
                                    break;
                                }
                                var643 = var623 - var619;
                                var623 = var643;
                                if (var643 < 0) {
                                    var624 += var625;
                                    var623 += var614;
                                }
                            }
                        }
                        var88 = var626;
                    } else {
                        var88 = false;
                    }
                }
            }
        } else {
            var88 = false;
        }
        if (var88) {
            this.onTouchValidEntity(e);
        }
    }

    public function onTouchValidEntity(e: Entity): Void {
        var var58: Bool;
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable) {
            var cd2: tool.Cooldown = this.cd;
            var var40: Int = 956301312 | (e.__uid & 2097151);
            var var41: Float = cast(this.infos.props.tick, Float) * this.cd.baseFps;
            var var17: Bool;
            if (cd2.fastCheck.exists(var40)) {
                var17 = true;
            } else {
                cd2._setF(var40, var41, false);
                var17 = false;
            }
            var58 = !var17;
        } else {
            var58 = false;
        }
        if (var58) {
            var attackData2: tool.atk.AttackData = this.attackData;
            var atk: tool.atk.AttackData = tool.atk.AttackData._create(attackData2.source, attackData2.baseDmg, attackData2.sourceTier);
            atk.carrier = attackData2.carrier;
            atk.lastHitTarget = attackData2.lastHitTarget;
            atk.rawFinalDmg = attackData2.rawFinalDmg;
            atk.dmgBonusMul = attackData2.dmgBonusMul;
            atk.dmgScaledAdd = attackData2.dmgScaledAdd;
            atk.breachBonus = attackData2.breachBonus;
            atk.targetFreezeCast = attackData2.targetFreezeCast;
            atk.dmgMultiplier = attackData2.dmgMultiplier;
            atk.useHeroScaling = attackData2.useHeroScaling;
            atk.critMul = attackData2.critMul;
            atk.hitResult = attackData2.hitResult;
            atk.dmgType = attackData2.dmgType;
            atk.affixes = attackData2.affixes;
            atk.sourceTier = attackData2.sourceTier;
            atk.onHit = attackData2.onHit;
            atk.volleyDmg = attackData2.volleyDmg;
            atk.inflictedDmg = attackData2.inflictedDmg;
            atk.tags = attackData2.tags.copy();
            atk.sourceItem = attackData2.sourceItem;
            atk.sourceWeapon = attackData2.sourceWeapon;
            tool.atk.AttackUtils.hit(atk, e);
            this._level.viewport.shakeS(0.2, 0.2, 0.2);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.destroy();
    }

    public override function onLeaveMap(): Void {
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.dy > 0.0 && !this.isGoingDown) {
            this.attackData.addTag(2);
            super.setGlowColor(cast(this.infos.props.color2, Int), null, null, null);
            this.isGoingDown = true;
        }
        if (this.cx != this.lastCx || this.cy != this.lastCy) {
            this.updateStatus();
        }
        if (!this.isOnScreen) {
            super.destroy();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var14: Float = spr2.rotation + cast(this.infos.props.speed2, Float) * super.get_tmod() * this.dir;
        spr2.posChanged = true;
        spr2.rotation = var14;
    }

    public override function getCLID(): Int {
        return en.ThrowingAxeEntity.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ThrowingAxeEntity.__eclids;
    }
}
