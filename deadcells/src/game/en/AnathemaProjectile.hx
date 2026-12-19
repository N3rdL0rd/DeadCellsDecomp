// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetAudio;
import libs.data.SoundType;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
class AnathemaProjectile extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.AnathemaProjectile);
    public static var __eclids: Array<Int> = [25512, 38538];

    public var weapon: tool.Cooldown.Weapon;
    public var infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var attackData: tool.atk.AttackData;
    public var originCx: Int;
    public var originCy: Int;
    public var lastCx: Int;
    public var lastCy: Int;
    public var isGoingDown: Bool;
    public var appliedCurse: Bool;
    public var canTouch: Bool;

    public function new(from: en.Hero, w: tool.Cooldown.Weapon, angle: Float) {
        var var17: String = "";
        this.appliedCurse = false;
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
        super.set_team(from._team);
        this.onScreenPadding = 400;
        var weaponItem: tool.InventItem = this.weapon.item;
        if (weaponItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = weaponItem.kind;
            switch (kind2) {
                case Weapon(enumParam111):
                    var17 = enumParam111;
                case Active(enumParam112):
                    var17 = enumParam112;
                case Talisman(enumParam113):
                    var17 = enumParam113;
                case BagItem(enumParam114):
                    var17 = enumParam114;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam115):
                    var17 = enumParam115;
                case PreciousLoot(enumParam116):
                    var17 = enumParam116;
                case Meta(enumParam117):
                    var17 = enumParam117;
                case Perk(enumParam118):
                    var17 = enumParam118;
                case Skin(enumParam119):
                    var17 = enumParam119;
                case Head(enumParam120):
                    var17 = enumParam120;
                case Aspect(enumParam121):
                    var17 = enumParam121;
                case BossRushStatueUnlock(enumParam122):
                    var17 = enumParam122;
            }
            weaponItem._itemData = dataItem.byId.get(var17);
        }
        this.infos = weaponItem._itemData;
        this.radius = 0.5 * cast(this.infos.props.range, Float) * 24.0;
        this.hei = cast(this.infos.props.range, Float) * 24.0;
        super.setPosPixel(w.get_shootX(), w.get_shootY());
        this.lastCx = this.originCx = this.cx;
        this.lastCy = this.originCy = this.cy;
        this.updateStatus();
        var var63: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var63) {
            this.onDirChange(var63);
        }
        this.dir = var63;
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
        this.ignoreSlopes = true;
    }

    public function get_parentHero(): en.Hero {
        return (cast this.parent : en.Hero);
    }

    public function set_canTouch(v: Bool): Bool {
        if (v != this.canTouch && this.spr != null) {
            super.set_sprAlpha((v ? 1.0 : 0.3));
        }
        this.canTouch = v;
        return v;
    }

    public function updateStatus(): Void {
        var var4: Int = this.lastCx;
        var var5: Int = this.lastCy;
        var var6: Int = this.cx;
        var var7: Int = this.cy;
        var var8: LevelMap;
        if (this._level == null) {
            var8 = null;
        } else {
            var8 = this._level.map;
        }
        var var11: Bool;
        if (var8 == null) {
            var11 = true;
        } else {
            var var57: LevelMap;
            if (this._level == null) {
                var57 = null;
            } else {
                var57 = this._level.map;
            }
            var var15: LevelMap;
            var var20: Bool;
            if (var4 >= 0 && var4 < var57.wid && var5 >= 0 && var5 < var57.hei) {
                if (var4 < 0 || var4 >= var57.wid || var5 < 0 || var5 >= var57.hei || var57.collisions[var4 + var5 * var57.wid] & 1 != 0 && var57.collisions[var4 + var5 * var57.wid] & 4 == 0) {
                    if (this._level == null) {
                        var15 = null;
                    } else {
                        var15 = this._level.map;
                    }
                    if (var4 >= 0 && var4 < var15.wid && var5 >= 0 && var5 < var15.hei) {
                        if (var15.collisions[var4 + var5 * var15.wid] & 8 != 0) {
                            if (var4 < 0 || var4 >= var15.wid || var5 + 1 < 0 || var5 + 1 >= var15.hei || var15.collisions[var4 + (var5 + 1) * var15.wid] & 1 != 0) {
                                var20 = var4 >= 0 && var4 < var15.wid && var5 - 1 >= 0 && var5 - 1 < var15.hei && var15.collisions[var4 + (var5 - 1) * var15.wid] & 512 != 0;
                            } else {
                                var20 = true;
                            }
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = false;
                    }
                } else {
                    var20 = true;
                }
            } else {
                if (this._level == null) {
                    var15 = null;
                } else {
                    var15 = this._level.map;
                }
                if (var4 >= 0 && var4 < var15.wid && var5 >= 0 && var5 < var15.hei) {
                    if (var15.collisions[var4 + var5 * var15.wid] & 8 != 0) {
                        if (var4 < 0 || var4 >= var15.wid || var5 + 1 < 0 || var5 + 1 >= var15.hei || var15.collisions[var4 + (var5 + 1) * var15.wid] & 1 != 0) {
                            var20 = var4 >= 0 && var4 < var15.wid && var5 - 1 >= 0 && var5 - 1 < var15.hei && var15.collisions[var4 + (var5 - 1) * var15.wid] & 512 != 0;
                        } else {
                            var20 = true;
                        }
                    } else {
                        var20 = false;
                    }
                } else {
                    var20 = false;
                }
            }
            if (!var20) {
                if (null != null) {
                    var var141: LevelMap;
                    if (this._level == null) {
                        var141 = null;
                    } else {
                        var141 = this._level.map;
                    }
                    var var143: Int;
                    var143 = cast(null, Int);
                    var var146: Int;
                    var146 = var4 + var5 * var141.wid;
                    if (var146 >= var141.fastSpots.length) {
                        var11 = false;
                    } else {
                        var var24: SpotFlags;
                        var24 = var141.fastSpots[var146];
                        var var157: Bool;
                        if (var24 != null) {
                            var var152: Int;
                            if (var143 > 31) {
                                var152 = var24.high;
                            } else {
                                var152 = var24.low;
                            }
                            var157 = var152 & 1 << var143 != 0;
                        } else {
                            var157 = false;
                        }
                        var11 = var157;
                    }
                } else {
                    var11 = false;
                }
            } else {
                var11 = true;
            }
        }
        var var282: Bool;
        if (var11) {
            var var161: LevelMap;
            if (this._level == null) {
                var161 = null;
            } else {
                var161 = this._level.map;
            }
            var var164: Bool;
            if (var161 == null) {
                var164 = true;
            } else {
                var var166: LevelMap;
                if (this._level == null) {
                    var166 = null;
                } else {
                    var166 = this._level.map;
                }
                var var202: LevelMap;
                var var27: Bool;
                if (var6 >= 0 && var6 < var166.wid && var7 >= 0 && var7 < var166.hei) {
                    if (var6 < 0 || var6 >= var166.wid || var7 < 0 || var7 >= var166.hei || var166.collisions[var6 + var7 * var166.wid] & 1 != 0 && var166.collisions[var6 + var7 * var166.wid] & 4 == 0) {
                        if (this._level == null) {
                            var202 = null;
                        } else {
                            var202 = this._level.map;
                        }
                        if (var6 >= 0 && var6 < var202.wid && var7 >= 0 && var7 < var202.hei) {
                            if (var202.collisions[var6 + var7 * var202.wid] & 8 != 0) {
                                if (var6 < 0 || var6 >= var202.wid || var7 + 1 < 0 || var7 + 1 >= var202.hei || var202.collisions[var6 + (var7 + 1) * var202.wid] & 1 != 0) {
                                    var27 = var6 >= 0 && var6 < var202.wid && var7 - 1 >= 0 && var7 - 1 < var202.hei && var202.collisions[var6 + (var7 - 1) * var202.wid] & 512 != 0;
                                } else {
                                    var27 = true;
                                }
                            } else {
                                var27 = false;
                            }
                        } else {
                            var27 = false;
                        }
                    } else {
                        var27 = true;
                    }
                } else {
                    if (this._level == null) {
                        var202 = null;
                    } else {
                        var202 = this._level.map;
                    }
                    if (var6 >= 0 && var6 < var202.wid && var7 >= 0 && var7 < var202.hei) {
                        if (var202.collisions[var6 + var7 * var202.wid] & 8 != 0) {
                            if (var6 < 0 || var6 >= var202.wid || var7 + 1 < 0 || var7 + 1 >= var202.hei || var202.collisions[var6 + (var7 + 1) * var202.wid] & 1 != 0) {
                                var27 = var6 >= 0 && var6 < var202.wid && var7 - 1 >= 0 && var7 - 1 < var202.hei && var202.collisions[var6 + (var7 - 1) * var202.wid] & 512 != 0;
                            } else {
                                var27 = true;
                            }
                        } else {
                            var27 = false;
                        }
                    } else {
                        var27 = false;
                    }
                }
                if (!var27) {
                    if (null != null) {
                        var var258: LevelMap;
                        if (this._level == null) {
                            var258 = null;
                        } else {
                            var258 = this._level.map;
                        }
                        var var260: Int;
                        var260 = cast(null, Int);
                        var var263: Int;
                        var263 = var6 + var7 * var258.wid;
                        if (var263 >= var258.fastSpots.length) {
                            var164 = false;
                        } else {
                            var var269: SpotFlags;
                            var269 = var258.fastSpots[var263];
                            var var278: Bool;
                            if (var269 != null) {
                                var var273: Int;
                                if (var260 > 31) {
                                    var273 = var269.high;
                                } else {
                                    var273 = var269.low;
                                }
                                var278 = var273 & 1 << var260 != 0;
                            } else {
                                var278 = false;
                            }
                            var164 = var278;
                        }
                    } else {
                        var164 = false;
                    }
                } else {
                    var164 = true;
                }
            }
            var282 = !var164;
        } else {
            var282 = true;
        }
        var var285: Bool;
        if (var282) {
            var285 = false;
        } else {
            var var286: Int = var7 - var5;
            var var287: Int = var6 - var4;
            var var289: Int = (var286 < 0 ? -var286 : var286);
            var var291: Int = (var287 < 0 ? -var287 : var287);
            var var292: Bool = var289 > var291;
            if (var289 > var291) {
                var var293: Int;
                var293 = var4;
                var4 = var5;
                var5 = var293;
                var var294: Int;
                var294 = var6;
                var6 = var7;
                var7 = var294;
            }
            if (var6 < var4) {
                var var295: Int;
                var295 = var4;
                var4 = var6;
                var6 = var295;
                var var296: Int;
                var296 = var5;
                var5 = var7;
                var7 = var296;
            }
            var var297: Int = var6 - var4;
            var var298: Int = var7 - var5;
            var var299: Int = Math.floor((var7 - var5 < 0 ? -var298 : var298));
            var var302: Int = Math.floor(var297 / 2.0);
            var var33: Int = var5;
            var var34: Int = (var5 < var7 ? 1 : -1);
            var var28: Bool = true;
            if (var292) {
                var var37: Int;
                var37 = var6 + 1;
                for (var303 in var4...var37) {
                    var var305: LevelMap;
                    if (this._level == null) {
                        var305 = null;
                    } else {
                        var305 = this._level.map;
                    }
                    var var36: Bool;
                    if (var305 == null) {
                        var36 = true;
                    } else {
                        var var308: LevelMap;
                        if (this._level == null) {
                            var308 = null;
                        } else {
                            var308 = this._level.map;
                        }
                        var var341: LevelMap;
                        var var347: Array<Int>;
                        var var348: Int;
                        var var350: Int;
                        var var352: Int;
                        var var44: Bool;
                        if (var33 >= 0 && var33 < var308.wid && var303 >= 0 && var303 < var308.hei) {
                            var var327: Bool;
                            if (var33 >= 0 && var33 < var308.wid && var303 >= 0 && var303 < var308.hei) {
                                var wid2: Int;
                                wid2 = var308.wid;
                                var327 = var308.collisions[var33 + var303 * var308.wid] & 1 != 0;
                            } else {
                                var327 = true;
                            }
                            if (var327) {
                                var wid4: Int;
                                wid4 = var308.wid;
                                if (var308.collisions[var33 + var303 * var308.wid] & 4 == 0) {
                                    if (this._level == null) {
                                        var341 = null;
                                    } else {
                                        var341 = this._level.map;
                                    }
                                    if (var33 >= 0 && var33 < var341.wid && var303 >= 0 && var303 < var341.hei) {
                                        var347 = var341.collisions;
                                        var348 = var341.wid;
                                        var350 = var33 + var303 * var348;
                                        var352 = var347[var350];
                                        if (var352 & 8 != 0) {
                                            if (var33 < 0 || var33 >= var341.wid || var303 + 1 < 0 || var303 + 1 >= var341.hei || var341.collisions[var33 + (var303 + 1) * var341.wid] & 1 != 0) {
                                                var44 = var33 >= 0 && var33 < var341.wid && var303 - 1 >= 0 && var303 - 1 < var341.hei && var341.collisions[var33 + (var303 - 1) * var341.wid] & 512 != 0;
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
                                    var44 = true;
                                }
                            } else {
                                var44 = true;
                            }
                        } else {
                            if (this._level == null) {
                                var341 = null;
                            } else {
                                var341 = this._level.map;
                            }
                            if (var33 >= 0 && var33 < var341.wid && var303 >= 0 && var303 < var341.hei) {
                                var347 = var341.collisions;
                                var348 = var341.wid;
                                var350 = var33 + var303 * var348;
                                var352 = var347[var350];
                                if (var352 & 8 != 0) {
                                    if (var33 < 0 || var33 >= var341.wid || var303 + 1 < 0 || var303 + 1 >= var341.hei || var341.collisions[var33 + (var303 + 1) * var341.wid] & 1 != 0) {
                                        var44 = var33 >= 0 && var33 < var341.wid && var303 - 1 >= 0 && var303 - 1 < var341.hei && var341.collisions[var33 + (var303 - 1) * var341.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        }
                        if (!var44) {
                            if (null != null) {
                                var var395: LevelMap;
                                if (this._level == null) {
                                    var395 = null;
                                } else {
                                    var395 = this._level.map;
                                }
                                var var397: Int;
                                var397 = cast(null, Int);
                                var wid5: Int;
                                wid5 = var395.wid;
                                var var400: Int;
                                var400 = var33 + var303 * var395.wid;
                                if (var400 >= var395.fastSpots.length) {
                                    var36 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var395.fastSpots;
                                    var var406: SpotFlags;
                                    var406 = var395.fastSpots[var400];
                                    var var415: Bool;
                                    if (var406 != null) {
                                        var var410: Int;
                                        if (var397 > 31) {
                                            var410 = var406.high;
                                        } else {
                                            var410 = var406.low;
                                        }
                                        var415 = var410 & 1 << var397 != 0;
                                    } else {
                                        var415 = false;
                                    }
                                    var36 = var415;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = true;
                        }
                    }
                    if (!var36) {
                        var28 = false;
                        break;
                    }
                    var var419: Int;
                    var419 = var302 - var299;
                    var302 = var419;
                    if (var419 < 0) {
                        var33 += var34;
                        var302 += var297;
                    }
                }
            } else {
                var var425: Int;
                var425 = var6 + 1;
                for (var426 in var4...var425) {
                    var var428: LevelMap;
                    if (this._level == null) {
                        var428 = null;
                    } else {
                        var428 = this._level.map;
                    }
                    var var431: Bool;
                    if (var428 == null) {
                        var431 = true;
                    } else {
                        var var433: LevelMap;
                        if (this._level == null) {
                            var433 = null;
                        } else {
                            var433 = this._level.map;
                        }
                        var var469: LevelMap;
                        var var475: Array<Int>;
                        var var476: Int;
                        var var478: Int;
                        var var480: Int;
                        var var524: Bool;
                        if (var426 >= 0 && var426 < var433.wid && var33 >= 0 && var33 < var433.hei) {
                            var var455: Bool;
                            if (var426 >= 0 && var426 < var433.wid && var33 >= 0 && var33 < var433.hei) {
                                var wid6: Int;
                                wid6 = var433.wid;
                                var455 = var433.collisions[var426 + var33 * var433.wid] & 1 != 0;
                            } else {
                                var455 = true;
                            }
                            if (var455) {
                                var wid7: Int;
                                wid7 = var433.wid;
                                if (var433.collisions[var426 + var33 * var433.wid] & 4 == 0) {
                                    if (this._level == null) {
                                        var469 = null;
                                    } else {
                                        var469 = this._level.map;
                                    }
                                    if (var426 >= 0 && var426 < var469.wid && var33 >= 0 && var33 < var469.hei) {
                                        var475 = var469.collisions;
                                        var476 = var469.wid;
                                        var478 = var426 + var33 * var476;
                                        var480 = var475[var478];
                                        if (var480 & 8 != 0) {
                                            if (var426 < 0 || var426 >= var469.wid || var33 + 1 < 0 || var33 + 1 >= var469.hei || var469.collisions[var426 + (var33 + 1) * var469.wid] & 1 != 0) {
                                                var524 = var426 >= 0 && var426 < var469.wid && var33 - 1 >= 0 && var33 - 1 < var469.hei && var469.collisions[var426 + (var33 - 1) * var469.wid] & 512 != 0;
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
                                    var524 = true;
                                }
                            } else {
                                var524 = true;
                            }
                        } else {
                            if (this._level == null) {
                                var469 = null;
                            } else {
                                var469 = this._level.map;
                            }
                            if (var426 >= 0 && var426 < var469.wid && var33 >= 0 && var33 < var469.hei) {
                                var475 = var469.collisions;
                                var476 = var469.wid;
                                var478 = var426 + var33 * var476;
                                var480 = var475[var478];
                                if (var480 & 8 != 0) {
                                    if (var426 < 0 || var426 >= var469.wid || var33 + 1 < 0 || var33 + 1 >= var469.hei || var469.collisions[var426 + (var33 + 1) * var469.wid] & 1 != 0) {
                                        var524 = var426 >= 0 && var426 < var469.wid && var33 - 1 >= 0 && var33 - 1 < var469.hei && var469.collisions[var426 + (var33 - 1) * var469.wid] & 512 != 0;
                                    } else {
                                        var524 = true;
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
                                var var526: LevelMap;
                                if (this._level == null) {
                                    var526 = null;
                                } else {
                                    var526 = this._level.map;
                                }
                                var var528: Int;
                                var528 = cast(null, Int);
                                var wid8: Int;
                                wid8 = var526.wid;
                                var var531: Int;
                                var531 = var426 + var33 * var526.wid;
                                if (var531 >= var526.fastSpots.length) {
                                    var431 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var526.fastSpots;
                                    var var537: SpotFlags;
                                    var537 = var526.fastSpots[var531];
                                    var var546: Bool;
                                    if (var537 != null) {
                                        var var541: Int;
                                        if (var528 > 31) {
                                            var541 = var537.high;
                                        } else {
                                            var541 = var537.low;
                                        }
                                        var546 = var541 & 1 << var528 != 0;
                                    } else {
                                        var546 = false;
                                    }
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
                        var28 = false;
                        break;
                    }
                    var var550: Int;
                    var550 = var302 - var299;
                    var302 = var550;
                    if (var550 < 0) {
                        var33 += var34;
                        var302 += var297;
                    }
                }
            }
            var285 = var28;
        }
        var hardColl: Bool = !var285;
        this.lastCx = this.cx;
        this.lastCy = this.cy;
        if (this.canTouch && hardColl) {
            this.set_canTouch(false);
        } else {
            if (!this.canTouch && !hardColl) {
                var var560: Int;
                var560 = this.originCx;
                var var561: Int;
                var561 = this.originCy;
                var var562: Int;
                var562 = this.cx;
                var var563: Int;
                var563 = this.cy;
                var var565: LevelMap;
                if (this._level == null) {
                    var565 = null;
                } else {
                    var565 = this._level.map;
                }
                var var568: Bool;
                if (var565 == null) {
                    var568 = true;
                } else {
                    var var570: LevelMap;
                    if (this._level == null) {
                        var570 = null;
                    } else {
                        var570 = this._level.map;
                    }
                    var var606: LevelMap;
                    var var661: Bool;
                    if (var560 >= 0 && var560 < var570.wid && var561 >= 0 && var561 < var570.hei) {
                        if (var560 < 0 || var560 >= var570.wid || var561 < 0 || var561 >= var570.hei || var570.collisions[var560 + var561 * var570.wid] & 1 != 0 && var570.collisions[var560 + var561 * var570.wid] & 4 == 0) {
                            if (this._level == null) {
                                var606 = null;
                            } else {
                                var606 = this._level.map;
                            }
                            if (var560 >= 0 && var560 < var606.wid && var561 >= 0 && var561 < var606.hei) {
                                if (var606.collisions[var560 + var561 * var606.wid] & 8 != 0) {
                                    if (var560 < 0 || var560 >= var606.wid || var561 + 1 < 0 || var561 + 1 >= var606.hei || var606.collisions[var560 + (var561 + 1) * var606.wid] & 1 != 0) {
                                        var661 = var560 >= 0 && var560 < var606.wid && var561 - 1 >= 0 && var561 - 1 < var606.hei && var606.collisions[var560 + (var561 - 1) * var606.wid] & 512 != 0;
                                    } else {
                                        var661 = true;
                                    }
                                } else {
                                    var661 = false;
                                }
                            } else {
                                var661 = false;
                            }
                        } else {
                            var661 = true;
                        }
                    } else {
                        if (this._level == null) {
                            var606 = null;
                        } else {
                            var606 = this._level.map;
                        }
                        if (var560 >= 0 && var560 < var606.wid && var561 >= 0 && var561 < var606.hei) {
                            if (var606.collisions[var560 + var561 * var606.wid] & 8 != 0) {
                                if (var560 < 0 || var560 >= var606.wid || var561 + 1 < 0 || var561 + 1 >= var606.hei || var606.collisions[var560 + (var561 + 1) * var606.wid] & 1 != 0) {
                                    var661 = var560 >= 0 && var560 < var606.wid && var561 - 1 >= 0 && var561 - 1 < var606.hei && var606.collisions[var560 + (var561 - 1) * var606.wid] & 512 != 0;
                                } else {
                                    var661 = true;
                                }
                            } else {
                                var661 = false;
                            }
                        } else {
                            var661 = false;
                        }
                    }
                    if (!var661) {
                        if (null != null) {
                            var var663: LevelMap;
                            if (this._level == null) {
                                var663 = null;
                            } else {
                                var663 = this._level.map;
                            }
                            var var665: Int;
                            var665 = cast(null, Int);
                            var var668: Int;
                            var668 = var560 + var561 * var663.wid;
                            if (var668 >= var663.fastSpots.length) {
                                var568 = false;
                            } else {
                                var var674: SpotFlags;
                                var674 = var663.fastSpots[var668];
                                var var683: Bool;
                                if (var674 != null) {
                                    var var678: Int;
                                    if (var665 > 31) {
                                        var678 = var674.high;
                                    } else {
                                        var678 = var674.low;
                                    }
                                    var683 = var678 & 1 << var665 != 0;
                                } else {
                                    var683 = false;
                                }
                                var568 = var683;
                            }
                        } else {
                            var568 = false;
                        }
                    } else {
                        var568 = true;
                    }
                }
                var var809: Bool;
                if (var568) {
                    var var687: LevelMap;
                    if (this._level == null) {
                        var687 = null;
                    } else {
                        var687 = this._level.map;
                    }
                    var var690: Bool;
                    if (var687 == null) {
                        var690 = true;
                    } else {
                        var var692: LevelMap;
                        if (this._level == null) {
                            var692 = null;
                        } else {
                            var692 = this._level.map;
                        }
                        var var728: LevelMap;
                        var var783: Bool;
                        if (var562 >= 0 && var562 < var692.wid && var563 >= 0 && var563 < var692.hei) {
                            if (var562 < 0 || var562 >= var692.wid || var563 < 0 || var563 >= var692.hei || var692.collisions[var562 + var563 * var692.wid] & 1 != 0 && var692.collisions[var562 + var563 * var692.wid] & 4 == 0) {
                                if (this._level == null) {
                                    var728 = null;
                                } else {
                                    var728 = this._level.map;
                                }
                                if (var562 >= 0 && var562 < var728.wid && var563 >= 0 && var563 < var728.hei) {
                                    if (var728.collisions[var562 + var563 * var728.wid] & 8 != 0) {
                                        if (var562 < 0 || var562 >= var728.wid || var563 + 1 < 0 || var563 + 1 >= var728.hei || var728.collisions[var562 + (var563 + 1) * var728.wid] & 1 != 0) {
                                            var783 = var562 >= 0 && var562 < var728.wid && var563 - 1 >= 0 && var563 - 1 < var728.hei && var728.collisions[var562 + (var563 - 1) * var728.wid] & 512 != 0;
                                        } else {
                                            var783 = true;
                                        }
                                    } else {
                                        var783 = false;
                                    }
                                } else {
                                    var783 = false;
                                }
                            } else {
                                var783 = true;
                            }
                        } else {
                            if (this._level == null) {
                                var728 = null;
                            } else {
                                var728 = this._level.map;
                            }
                            if (var562 >= 0 && var562 < var728.wid && var563 >= 0 && var563 < var728.hei) {
                                if (var728.collisions[var562 + var563 * var728.wid] & 8 != 0) {
                                    if (var562 < 0 || var562 >= var728.wid || var563 + 1 < 0 || var563 + 1 >= var728.hei || var728.collisions[var562 + (var563 + 1) * var728.wid] & 1 != 0) {
                                        var783 = var562 >= 0 && var562 < var728.wid && var563 - 1 >= 0 && var563 - 1 < var728.hei && var728.collisions[var562 + (var563 - 1) * var728.wid] & 512 != 0;
                                    } else {
                                        var783 = true;
                                    }
                                } else {
                                    var783 = false;
                                }
                            } else {
                                var783 = false;
                            }
                        }
                        if (!var783) {
                            if (null != null) {
                                var var785: LevelMap;
                                if (this._level == null) {
                                    var785 = null;
                                } else {
                                    var785 = this._level.map;
                                }
                                var var787: Int;
                                var787 = cast(null, Int);
                                var var790: Int;
                                var790 = var562 + var563 * var785.wid;
                                if (var790 >= var785.fastSpots.length) {
                                    var690 = false;
                                } else {
                                    var var796: SpotFlags;
                                    var796 = var785.fastSpots[var790];
                                    var var805: Bool;
                                    if (var796 != null) {
                                        var var800: Int;
                                        if (var787 > 31) {
                                            var800 = var796.high;
                                        } else {
                                            var800 = var796.low;
                                        }
                                        var805 = var800 & 1 << var787 != 0;
                                    } else {
                                        var805 = false;
                                    }
                                    var690 = var805;
                                }
                            } else {
                                var690 = false;
                            }
                        } else {
                            var690 = true;
                        }
                    }
                    var809 = !var690;
                } else {
                    var809 = true;
                }
                var var812: Bool;
                if (var809) {
                    var812 = false;
                } else {
                    var var813: Int;
                    var813 = var563 - var561;
                    var var814: Int;
                    var814 = var562 - var560;
                    var var816: Int;
                    var816 = (var813 < 0 ? -var813 : var813);
                    var var818: Int;
                    var818 = (var814 < 0 ? -var814 : var814);
                    var var819: Bool;
                    var819 = var816 > var818;
                    if (var816 > var818) {
                        var var820: Int;
                        var820 = var560;
                        var560 = var561;
                        var561 = var820;
                        var var821: Int;
                        var821 = var562;
                        var562 = var563;
                        var563 = var821;
                    }
                    if (var562 < var560) {
                        var var822: Int;
                        var822 = var560;
                        var560 = var562;
                        var562 = var822;
                        var var823: Int;
                        var823 = var561;
                        var561 = var563;
                        var563 = var823;
                    }
                    var var824: Int;
                    var824 = var562 - var560;
                    var var825: Int;
                    var825 = var563 - var561;
                    var var829: Int;
                    var829 = Math.floor((var563 - var561 < 0 ? -var825 : var825));
                    var var833: Int;
                    var833 = Math.floor(var824 / 2.0);
                    var var834: Int;
                    var834 = var561;
                    var var835: Int;
                    var835 = (var561 < var563 ? 1 : -1);
                    var var46: Bool;
                    var46 = true;
                    if (var819) {
                        var var838: Int;
                        var838 = var562 + 1;
                        for (var839 in var560...var838) {
                            var var841: LevelMap;
                            if (this._level == null) {
                                var841 = null;
                            } else {
                                var841 = this._level.map;
                            }
                            var var47: Bool;
                            if (var841 == null) {
                                var47 = true;
                            } else {
                                var var844: LevelMap;
                                if (this._level == null) {
                                    var844 = null;
                                } else {
                                    var844 = this._level.map;
                                }
                                var var878: LevelMap;
                                var var884: Array<Int>;
                                var var885: Int;
                                var var887: Int;
                                var var889: Int;
                                var var52: Bool;
                                if (var834 >= 0 && var834 < var844.wid && var839 >= 0 && var839 < var844.hei) {
                                    var var864: Bool;
                                    if (var834 >= 0 && var834 < var844.wid && var839 >= 0 && var839 < var844.hei) {
                                        var wid3: Int;
                                        wid3 = var844.wid;
                                        var864 = var844.collisions[var834 + var839 * var844.wid] & 1 != 0;
                                    } else {
                                        var864 = true;
                                    }
                                    if (var864) {
                                        var wid9: Int;
                                        wid9 = var844.wid;
                                        if (var844.collisions[var834 + var839 * var844.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var878 = null;
                                            } else {
                                                var878 = this._level.map;
                                            }
                                            if (var834 >= 0 && var834 < var878.wid && var839 >= 0 && var839 < var878.hei) {
                                                var884 = var878.collisions;
                                                var885 = var878.wid;
                                                var887 = var834 + var839 * var885;
                                                var889 = var884[var887];
                                                if (var889 & 8 != 0) {
                                                    if (var834 < 0 || var834 >= var878.wid || var839 + 1 < 0 || var839 + 1 >= var878.hei || var878.collisions[var834 + (var839 + 1) * var878.wid] & 1 != 0) {
                                                        var52 = var834 >= 0 && var834 < var878.wid && var839 - 1 >= 0 && var839 - 1 < var878.hei && var878.collisions[var834 + (var839 - 1) * var878.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var878 = null;
                                    } else {
                                        var878 = this._level.map;
                                    }
                                    if (var834 >= 0 && var834 < var878.wid && var839 >= 0 && var839 < var878.hei) {
                                        var884 = var878.collisions;
                                        var885 = var878.wid;
                                        var887 = var834 + var839 * var885;
                                        var889 = var884[var887];
                                        if (var889 & 8 != 0) {
                                            if (var834 < 0 || var834 >= var878.wid || var839 + 1 < 0 || var839 + 1 >= var878.hei || var878.collisions[var834 + (var839 + 1) * var878.wid] & 1 != 0) {
                                                var52 = var834 >= 0 && var834 < var878.wid && var839 - 1 >= 0 && var839 - 1 < var878.hei && var878.collisions[var834 + (var839 - 1) * var878.wid] & 512 != 0;
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                }
                                if (!var52) {
                                    if (null != null) {
                                        var var932: LevelMap;
                                        if (this._level == null) {
                                            var932 = null;
                                        } else {
                                            var932 = this._level.map;
                                        }
                                        var var934: Int;
                                        var934 = cast(null, Int);
                                        var wid10: Int;
                                        wid10 = var932.wid;
                                        var var937: Int;
                                        var937 = var834 + var839 * var932.wid;
                                        if (var937 >= var932.fastSpots.length) {
                                            var47 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var932.fastSpots;
                                            var var943: SpotFlags;
                                            var943 = var932.fastSpots[var937];
                                            var var952: Bool;
                                            if (var943 != null) {
                                                var var947: Int;
                                                if (var934 > 31) {
                                                    var947 = var943.high;
                                                } else {
                                                    var947 = var943.low;
                                                }
                                                var952 = var947 & 1 << var934 != 0;
                                            } else {
                                                var952 = false;
                                            }
                                            var47 = var952;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = true;
                                }
                            }
                            if (!var47) {
                                var46 = false;
                                break;
                            }
                            var var956: Int;
                            var956 = var833 - var829;
                            var833 = var956;
                            if (var956 < 0) {
                                var834 += var835;
                                var833 += var824;
                            }
                        }
                    } else {
                        var var962: Int;
                        var962 = var562 + 1;
                        for (var963 in var560...var962) {
                            var var965: LevelMap;
                            if (this._level == null) {
                                var965 = null;
                            } else {
                                var965 = this._level.map;
                            }
                            var var968: Bool;
                            if (var965 == null) {
                                var968 = true;
                            } else {
                                var var970: LevelMap;
                                if (this._level == null) {
                                    var970 = null;
                                } else {
                                    var970 = this._level.map;
                                }
                                var var1006: LevelMap;
                                var var1012: Array<Int>;
                                var var1013: Int;
                                var var1015: Int;
                                var var1017: Int;
                                var var1061: Bool;
                                if (var963 >= 0 && var963 < var970.wid && var834 >= 0 && var834 < var970.hei) {
                                    var var992: Bool;
                                    if (var963 >= 0 && var963 < var970.wid && var834 >= 0 && var834 < var970.hei) {
                                        var wid11: Int;
                                        wid11 = var970.wid;
                                        var992 = var970.collisions[var963 + var834 * var970.wid] & 1 != 0;
                                    } else {
                                        var992 = true;
                                    }
                                    if (var992) {
                                        var wid12: Int;
                                        wid12 = var970.wid;
                                        if (var970.collisions[var963 + var834 * var970.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var1006 = null;
                                            } else {
                                                var1006 = this._level.map;
                                            }
                                            if (var963 >= 0 && var963 < var1006.wid && var834 >= 0 && var834 < var1006.hei) {
                                                var1012 = var1006.collisions;
                                                var1013 = var1006.wid;
                                                var1015 = var963 + var834 * var1013;
                                                var1017 = var1012[var1015];
                                                if (var1017 & 8 != 0) {
                                                    if (var963 < 0 || var963 >= var1006.wid || var834 + 1 < 0 || var834 + 1 >= var1006.hei || var1006.collisions[var963 + (var834 + 1) * var1006.wid] & 1 != 0) {
                                                        var1061 = var963 >= 0 && var963 < var1006.wid && var834 - 1 >= 0 && var834 - 1 < var1006.hei && var1006.collisions[var963 + (var834 - 1) * var1006.wid] & 512 != 0;
                                                    } else {
                                                        var1061 = true;
                                                    }
                                                } else {
                                                    var1061 = false;
                                                }
                                            } else {
                                                var1061 = false;
                                            }
                                        } else {
                                            var1061 = true;
                                        }
                                    } else {
                                        var1061 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var1006 = null;
                                    } else {
                                        var1006 = this._level.map;
                                    }
                                    if (var963 >= 0 && var963 < var1006.wid && var834 >= 0 && var834 < var1006.hei) {
                                        var1012 = var1006.collisions;
                                        var1013 = var1006.wid;
                                        var1015 = var963 + var834 * var1013;
                                        var1017 = var1012[var1015];
                                        if (var1017 & 8 != 0) {
                                            if (var963 < 0 || var963 >= var1006.wid || var834 + 1 < 0 || var834 + 1 >= var1006.hei || var1006.collisions[var963 + (var834 + 1) * var1006.wid] & 1 != 0) {
                                                var1061 = var963 >= 0 && var963 < var1006.wid && var834 - 1 >= 0 && var834 - 1 < var1006.hei && var1006.collisions[var963 + (var834 - 1) * var1006.wid] & 512 != 0;
                                            } else {
                                                var1061 = true;
                                            }
                                        } else {
                                            var1061 = false;
                                        }
                                    } else {
                                        var1061 = false;
                                    }
                                }
                                if (!var1061) {
                                    if (null != null) {
                                        var var1063: LevelMap;
                                        if (this._level == null) {
                                            var1063 = null;
                                        } else {
                                            var1063 = this._level.map;
                                        }
                                        var var1065: Int;
                                        var1065 = cast(null, Int);
                                        var wid13: Int;
                                        wid13 = var1063.wid;
                                        var var1068: Int;
                                        var1068 = var963 + var834 * var1063.wid;
                                        if (var1068 >= var1063.fastSpots.length) {
                                            var968 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var1063.fastSpots;
                                            var var1074: SpotFlags;
                                            var1074 = var1063.fastSpots[var1068];
                                            var var1083: Bool;
                                            if (var1074 != null) {
                                                var var1078: Int;
                                                if (var1065 > 31) {
                                                    var1078 = var1074.high;
                                                } else {
                                                    var1078 = var1074.low;
                                                }
                                                var1083 = var1078 & 1 << var1065 != 0;
                                            } else {
                                                var1083 = false;
                                            }
                                            var968 = var1083;
                                        }
                                    } else {
                                        var968 = false;
                                    }
                                } else {
                                    var968 = true;
                                }
                            }
                            if (!var968) {
                                var46 = false;
                                break;
                            }
                            var var1087: Int;
                            var1087 = var833 - var829;
                            var833 = var1087;
                            if (var1087 < 0) {
                                var834 += var835;
                                var833 += var824;
                            }
                        }
                    }
                    var812 = var46;
                }
                if (var812) {
                    this.set_canTouch(true);
                }
            }
        }
        var var54: CollisionMode;
        if (this.isGoingDown && this.canTouch) {
            var54 = CollisionMode.Normal;
        } else {
            var54 = CollisionMode.None;
        }
        this.collisionMode = var54;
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

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "skullArrow", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Add;
        var propsColor: Int = cast(this.infos.props.color, Int);
        var sprColor: h3d.Vector = this.spr.color;
        var var32: Null<Float> = 1.0;
        if (var32 == null) {
            var32 = 1.0;
        }
        var var38: Int = Std.int(cast(var32, Float) * 255.0) << 24 | propsColor;
        sprColor.x = (var38 >> 16 & 255) / 255.0;
        sprColor.y = (var38 >> 8 & 255) / 255.0;
        sprColor.z = (var38 & 255) / 255.0;
        sprColor.w = (var38 >>> 24) / 255.0;
        super.removeAllLights(true);
        super.createLight(cast(this.infos.props.color, Int), 2.5, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.explode();
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        this.explode();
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
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable) {
            tool.atk.AttackUtils.hit(this.attackData, e);
            if (this.attackData.isSuccess() && Std.is(e, en.Mob) && !(cast e : en.Mob).isTrashMob()) {
                if (this.weapon.item.hasAffix("FakeBlood") && e.life <= 0) {
                    this.appliedCurse = true;
                }
                this.tryApplyCurse();
            }
            this._level.viewport.shakeS(0.2, 0.2, 0.2);
            this.explode();
        }
    }

    public function explode(): Void {
        if (this.destroyed) {
            return;
        }
        var r: Null<Float> = this.infos.props.distance;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(r, Float), cast(this.infos.props.color, Int), cast(this.infos.props.color2, Int));
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(this.infos.props.color, Int), 24.0 * cast(r, Float) * 2.0, cast 2, null, null);
        var var98: Null<Float> = 0.1;
        if (var98 == null) {
            var98 = 0.35;
        }
        this._level.fx.customMask(cast(this.infos.props.color, Int), cast(var98, Float), 0.04, 0.1, 0.15000000000000002, null);
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, false, null);
        th.filterByGrenadeDistance(cast(r, Float), null);
        var var26: Array<Entity> = ([] : Array<Entity>);
        for (var32 in th.currents) {
            if (!var32.out) {
                var26.push(var32.e);
            }
        }
        var targets: Array<Entity> = var26;
        var attacks: Array<{ var a: tool.atk.AttackData; var target: Entity; }> = ([] : Array<{ var a: tool.atk.AttackData; var target: Entity; }>);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this.weapon, null);
        a.overrideBaseDamage(this.infos.props.dps);
        for (target in targets) {
            tool.atk.AttackUtils.hit(a, target);
            attacks.push({ a: a, target: target });
            var var134: Int;
            if (target == null) {
                var134 = this.dir;
            } else {
                var134 = ((target.cx + target.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var147: Float;
            var147 = var134;
            var var149: Float;
            var149 = (a.isSuccess() ? 0.3 : 0.1);
            target.bump(var147 * var149, 0.0, null);
        }
        if (!this.appliedCurse && attacks.length > 0) {
            var oneDied: Bool = false;
            for (attack in attacks) {
                if (attack.a.isSuccess() && Std.is(attack.target, en.Mob) && !(cast attack.target : en.Mob).isTrashMob()) {
                    if (attack.target.life <= 0) {
                        oneDied = true;
                    }
                    if (!this.weapon.item.hasAffix("FakeBlood")) {
                        this.tryApplyCurse();
                        break;
                    }
                }
            }
            if (!oneDied && this.weapon.item.hasAffix("FakeBlood")) {
                this.tryApplyCurse();
            }
        }
        this._level.lAudio.playEventAt(GetAudio.inlineL62(Audio.a, "anathema_explosion", SoundType.Weapon), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        super.destroy();
    }

    public function tryApplyCurse(): Void {
        if (!this.appliedCurse) {
            this.appliedCurse = true;
            this.get_parentHero().curse(cast(this.infos.props.count, Int), null, true, true);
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
        if (this.dx != 0.0 || this.dy != 0.0) {
            var spr2: HSprite = this.spr;
            var var27: Float = Math.atan2(this.dy, this.dx);
            spr2.posChanged = true;
            spr2.rotation = var27;
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.scaleX = 1.0;
            if (this.dir > 0) {
                var spr4: HSprite;
                spr4 = this.spr;
                spr4.posChanged = true;
                spr4.scaleY = -1.0;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = 0.03 * this.cd.baseFps;
        var var11: Bool;
        if (cd2.fastCheck.exists(377487360)) {
            var11 = true;
        } else {
            cd2._setF(377487360, var36, false);
            var11 = false;
        }
        if (!var11 && this.canTouch) {
            this._level.fx.tailAnathema(this, cast(this.infos.props.color, Int), cast(this.infos.props.color2, Int));
        }
    }

    public override function getCLID(): Int {
        return en.AnathemaProjectile.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.appliedCurse = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.AnathemaProjectile.__eclids;
    }
}
