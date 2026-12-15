// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import tool.Cooldown.__ClosureCtx_23316;
import tool.Cooldown.Weapon;
import en.Active;
class AlchemicGun extends tool.weap.BaseBow {
    public var gunCycle: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.gunCycle = 0;
    }

    public override function initAnimIds(): Void {
        super.initAnimIds();
        this.chargeAnims = ["gunA", "gunB", "gunC", "gunCrouch"];
        this.shootAnims = ["gunShootA", "gunShootB", "gunShootC", "gunCrouchShoot"];
        this.overlapAnimSpeed = 0.8;
    }

    public override function getAnimId(): String {
        if (this.owner.affects[0].length > 0) {
            return this.chargeAnims[this.chargeAnims.length - 1];
        }
        return this.chargeAnims[(this.gunCycle : Int) % 3];
    }

    public override function getShootAnimId(): String {
        if (this.owner.affects[0].length > 0) {
            return this.shootAnims[this.shootAnims.length - 1];
        }
        return this.shootAnims[(this.gunCycle : Int) % 3];
    }

    public override function get_shootY(): Float {
        if (this.owner.affects[0].length > 0) {
            var owner2: en.Hero = this.owner;
            return (owner2.cy + owner2.yr) * 24.0 - 24.0;
        }
        var owner3: en.Hero = this.owner;
        var var24: Float = owner3.cy + owner3.yr;
        var var29: Int = (this.gunCycle : Int) % 3;
        var var30: Int = switch (var29) {
            case 0: 40;
            case 1: 42;
            default: 50;
        }
        return var24 * 24.0 - var30;
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        var var14: Int = (this.gunCycle : Int) % 3;
        switch (var14) {
            case 0:
                this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 30, this.get_shootY(), 20.0, r, super.get_curSkillInf().glowColor, null);
            case 1:
                this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 35, this.get_shootY(), 20.0, r, super.get_curSkillInf().glowColor, null);
            default:
                this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 28, this.get_shootY(), 20.0, r, super.get_curSkillInf().glowColor, null);
        }
    }

    public function explode(b: en.Bullet, te: Entity): Void {
        var dotDmg: Float;
        if (this.destroyed || super.get_curSkill() == null) {
            return;
        }
        super.playHitSfx(null, null, false, null, null);
        this.owner._level.fx.brokenGlass((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5);
        this.owner._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 24.0 * cast(super.get_curSkillInf().props.range, Float), 9749053, 5404333);
        this.owner._level.fx.slimeExplosion((b.lastStablePt.cx + 0.5) * 24.0, (b.lastStablePt.cy + 0.5) * 24.0, 24.0, -b.dir, 5353062, 9520745);
        this.owner._level.viewport.shakeS(0.6, 0.2, 0.5);
        Bresenham.iterateDisc(b.cx, b.cy, Std.int(cast(super.get_curSkillInf().props.range, Float)), (this_, x) -> {
        var var13: LevelMap;
        var var15: Bool;
        var var74: LevelMap;
        var var19: LevelMap;
        var var24: Bool;
        var var158: LevelMap;
        var var160: Int;
        var var163: Int;
        var var27: SpotFlags;
        var var169: Int;
        var var174: Bool;
        var var178: LevelMap;
        var var181: Bool;
        var var183: LevelMap;
        var var219: LevelMap;
        var var30: Bool;
        var var275: LevelMap;
        var var277: Int;
        var var280: Int;
        var var286: SpotFlags;
        var var290: Int;
        var var295: Bool;
        var var299: Bool;
        var var302: Bool;
        var var310: Int;
        var var311: Int;
        var var312: Int;
        var var40: Int;
        var var321: LevelMap;
        var var39: Bool;
        var var324: LevelMap;
        var wid2: Int;
        var var343: Bool;
        var wid3: Int;
        var var357: LevelMap;
        var var47: Bool;
        var var411: LevelMap;
        var var413: Int;
        var wid4: Int;
        var var416: Int;
        var var422: SpotFlags;
        var var426: Int;
        var var431: Bool;
        var var435: Int;
        var var441: Int;
        var var444: LevelMap;
        var var447: Bool;
        var var449: LevelMap;
        var wid5: Int;
        var var471: Bool;
        var wid6: Int;
        var var485: LevelMap;
        var var540: Bool;
        var var542: LevelMap;
        var var544: Int;
        var wid7: Int;
        var var547: Int;
        var var553: SpotFlags;
        var var557: Int;
        var var562: Bool;
        var var566: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var60: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var7: Entity = b;
        var var8: Int = b.lastStablePt.cx;
        var var10: Int = b.lastStablePt.cy;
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
                var74 = null;
            } else {
                var74 = var7._level.map;
            }
            if (var8 >= 0 && var8 < var74.wid && var10 >= 0 && var10 < var74.hei) {
                if (var8 < 0 || var8 >= var74.wid || var10 < 0 || var10 >= var74.hei || var74.collisions[var8 + var10 * var74.wid] & 1 != 0 && var74.collisions[var8 + var10 * var74.wid] & 4 == 0) {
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
                        var158 = null;
                    } else {
                        var158 = var7._level.map;
                    }
                    var160 = cast(null, Int);
                    var163 = var8 + var10 * var158.wid;
                    if (var163 >= var158.fastSpots.length) {
                        var15 = false;
                    } else {
                        var27 = var158.fastSpots[var163];
                        if (var27 != null) {
                            if (var160 > 31) {
                                var169 = var27.high;
                            } else {
                                var169 = var27.low;
                            }
                            var174 = var169 & 1 << var160 != 0;
                        } else {
                            var174 = false;
                        }
                        var15 = var174;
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
                var178 = null;
            } else {
                var178 = var7._level.map;
            }
            if (var178 == null) {
                var181 = true;
            } else {
                if (var7._level == null) {
                    var183 = null;
                } else {
                    var183 = var7._level.map;
                }
                if (this_ >= 0 && this_ < var183.wid && x >= 0 && x < var183.hei) {
                    if (this_ < 0 || this_ >= var183.wid || x < 0 || x >= var183.hei || var183.collisions[this_ + x * var183.wid] & 1 != 0 && var183.collisions[this_ + x * var183.wid] & 4 == 0) {
                        if (false) {
                            if (var7._level == null) {
                                var219 = null;
                            } else {
                                var219 = var7._level.map;
                            }
                            if (this_ >= 0 && this_ < var219.wid && x >= 0 && x < var219.hei) {
                                if (var219.collisions[this_ + x * var219.wid] & 8 != 0) {
                                    if (this_ < 0 || this_ >= var219.wid || x + 1 < 0 || x + 1 >= var219.hei || var219.collisions[this_ + (x + 1) * var219.wid] & 1 != 0) {
                                        var30 = this_ >= 0 && this_ < var219.wid && x - 1 >= 0 && x - 1 < var219.hei && var219.collisions[this_ + (x - 1) * var219.wid] & 512 != 0;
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
                        if (var7._level == null) {
                            var219 = null;
                        } else {
                            var219 = var7._level.map;
                        }
                        if (this_ >= 0 && this_ < var219.wid && x >= 0 && x < var219.hei) {
                            if (var219.collisions[this_ + x * var219.wid] & 8 != 0) {
                                if (this_ < 0 || this_ >= var219.wid || x + 1 < 0 || x + 1 >= var219.hei || var219.collisions[this_ + (x + 1) * var219.wid] & 1 != 0) {
                                    var30 = this_ >= 0 && this_ < var219.wid && x - 1 >= 0 && x - 1 < var219.hei && var219.collisions[this_ + (x - 1) * var219.wid] & 512 != 0;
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
                        if (var7._level == null) {
                            var275 = null;
                        } else {
                            var275 = var7._level.map;
                        }
                        var277 = cast(null, Int);
                        var280 = this_ + x * var275.wid;
                        if (var280 >= var275.fastSpots.length) {
                            var181 = false;
                        } else {
                            var286 = var275.fastSpots[var280];
                            if (var286 != null) {
                                if (var277 > 31) {
                                    var290 = var286.high;
                                } else {
                                    var290 = var286.low;
                                }
                                var295 = var290 & 1 << var277 != 0;
                            } else {
                                var295 = false;
                            }
                            var181 = var295;
                        }
                    } else {
                        var181 = false;
                    }
                } else {
                    var181 = true;
                }
            }
            var299 = !var181;
        } else {
            var299 = true;
        }
        if (var299) {
            var302 = false;
        } else {
            var var303: Int = x - var10;
            var var304: Int = this_ - var8;
            var var306: Int = (var303 < 0 ? -var303 : var303);
            var var308: Int = (var304 < 0 ? -var304 : var304);
            var var309: Bool = var306 > var308;
            if (var306 > var308) {
                var310 = var8;
                var8 = var10;
                var10 = var310;
                var11 = x;
                var12 = this_;
            }
            if (var11 < var8) {
                var311 = var8;
                var8 = var11;
                var11 = var311;
                var312 = var10;
                var10 = var12;
                var12 = var312;
            }
            var var313: Int = var11 - var8;
            var var314: Int = var12 - var10;
            var var315: Int = Math.floor((var12 - var10 < 0 ? -var314 : var314));
            var var318: Int = Math.floor(var313 / 2.0);
            var var36: Int = var10;
            var var37: Int = (var10 < var12 ? 1 : -1);
            var var31: Bool = true;
            if (var309) {
                var40 = var11 + 1;
                for (var319 in var8...var40) {
                    if (var7._level == null) {
                        var321 = null;
                    } else {
                        var321 = var7._level.map;
                    }
                    if (var321 == null) {
                        var39 = true;
                    } else {
                        if (var7._level == null) {
                            var324 = null;
                        } else {
                            var324 = var7._level.map;
                        }
                        if (var36 >= 0 && var36 < var324.wid && var319 >= 0 && var319 < var324.hei) {
                            if (var36 >= 0 && var36 < var324.wid && var319 >= 0 && var319 < var324.hei) {
                                wid2 = var324.wid;
                                var343 = var324.collisions[var36 + var319 * var324.wid] & 1 != 0;
                            } else {
                                var343 = true;
                            }
                            if (var343) {
                                wid3 = var324.wid;
                                if (var324.collisions[var36 + var319 * var324.wid] & 4 == 0) {
                                    if (false) {
                                        if (var7._level == null) {
                                            var357 = null;
                                        } else {
                                            var357 = var7._level.map;
                                        }
                                        if (var36 >= 0 && var36 < var357.wid && var319 >= 0 && var319 < var357.hei) {
                                            if (var357.collisions[var36 + var319 * var357.wid] & 8 != 0) {
                                                if (var36 < 0 || var36 >= var357.wid || var319 + 1 < 0 || var319 + 1 >= var357.hei || var357.collisions[var36 + (var319 + 1) * var357.wid] & 1 != 0) {
                                                    var47 = var36 >= 0 && var36 < var357.wid && var319 - 1 >= 0 && var319 - 1 < var357.hei && var357.collisions[var36 + (var319 - 1) * var357.wid] & 512 != 0;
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
                                var47 = true;
                            }
                        } else {
                            if (false) {
                                if (var7._level == null) {
                                    var357 = null;
                                } else {
                                    var357 = var7._level.map;
                                }
                                if (var36 >= 0 && var36 < var357.wid && var319 >= 0 && var319 < var357.hei) {
                                    if (var357.collisions[var36 + var319 * var357.wid] & 8 != 0) {
                                        if (var36 < 0 || var36 >= var357.wid || var319 + 1 < 0 || var319 + 1 >= var357.hei || var357.collisions[var36 + (var319 + 1) * var357.wid] & 1 != 0) {
                                            var47 = var36 >= 0 && var36 < var357.wid && var319 - 1 >= 0 && var319 - 1 < var357.hei && var357.collisions[var36 + (var319 - 1) * var357.wid] & 512 != 0;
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
                                    var411 = null;
                                } else {
                                    var411 = var7._level.map;
                                }
                                var413 = cast(null, Int);
                                wid4 = var411.wid;
                                var416 = var36 + var319 * var411.wid;
                                if (var416 >= var411.fastSpots.length) {
                                    var39 = false;
                                } else {
                                    var422 = var411.fastSpots[var416];
                                    if (var422 != null) {
                                        if (var413 > 31) {
                                            var426 = var422.high;
                                        } else {
                                            var426 = var422.low;
                                        }
                                        var431 = var426 & 1 << var413 != 0;
                                    } else {
                                        var431 = false;
                                    }
                                    var39 = var431;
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
                    var435 = var318 - var315;
                    var318 = var435;
                    if (var435 < 0) {
                        var36 += var37;
                        var318 += var313;
                    }
                }
            } else {
                var441 = var11 + 1;
                for (var442 in var8...var441) {
                    if (var7._level == null) {
                        var444 = null;
                    } else {
                        var444 = var7._level.map;
                    }
                    if (var444 == null) {
                        var447 = true;
                    } else {
                        if (var7._level == null) {
                            var449 = null;
                        } else {
                            var449 = var7._level.map;
                        }
                        if (var442 >= 0 && var442 < var449.wid && var36 >= 0 && var36 < var449.hei) {
                            if (var442 >= 0 && var442 < var449.wid && var36 >= 0 && var36 < var449.hei) {
                                wid5 = var449.wid;
                                var471 = var449.collisions[var442 + var36 * var449.wid] & 1 != 0;
                            } else {
                                var471 = true;
                            }
                            if (var471) {
                                wid6 = var449.wid;
                                if (var449.collisions[var442 + var36 * var449.wid] & 4 == 0) {
                                    if (false) {
                                        if (var7._level == null) {
                                            var485 = null;
                                        } else {
                                            var485 = var7._level.map;
                                        }
                                        if (var442 >= 0 && var442 < var485.wid && var36 >= 0 && var36 < var485.hei) {
                                            if (var485.collisions[var442 + var36 * var485.wid] & 8 != 0) {
                                                if (var442 < 0 || var442 >= var485.wid || var36 + 1 < 0 || var36 + 1 >= var485.hei || var485.collisions[var442 + (var36 + 1) * var485.wid] & 1 != 0) {
                                                    var540 = var442 >= 0 && var442 < var485.wid && var36 - 1 >= 0 && var36 - 1 < var485.hei && var485.collisions[var442 + (var36 - 1) * var485.wid] & 512 != 0;
                                                } else {
                                                    var540 = true;
                                                }
                                            } else {
                                                var540 = false;
                                            }
                                        } else {
                                            var540 = false;
                                        }
                                    } else {
                                        var540 = false;
                                    }
                                } else {
                                    var540 = true;
                                }
                            } else {
                                var540 = true;
                            }
                        } else {
                            if (false) {
                                if (var7._level == null) {
                                    var485 = null;
                                } else {
                                    var485 = var7._level.map;
                                }
                                if (var442 >= 0 && var442 < var485.wid && var36 >= 0 && var36 < var485.hei) {
                                    if (var485.collisions[var442 + var36 * var485.wid] & 8 != 0) {
                                        if (var442 < 0 || var442 >= var485.wid || var36 + 1 < 0 || var36 + 1 >= var485.hei || var485.collisions[var442 + (var36 + 1) * var485.wid] & 1 != 0) {
                                            var540 = var442 >= 0 && var442 < var485.wid && var36 - 1 >= 0 && var36 - 1 < var485.hei && var485.collisions[var442 + (var36 - 1) * var485.wid] & 512 != 0;
                                        } else {
                                            var540 = true;
                                        }
                                    } else {
                                        var540 = false;
                                    }
                                } else {
                                    var540 = false;
                                }
                            } else {
                                var540 = false;
                            }
                        }
                        if (!var540) {
                            if (null != null) {
                                if (var7._level == null) {
                                    var542 = null;
                                } else {
                                    var542 = var7._level.map;
                                }
                                var544 = cast(null, Int);
                                wid7 = var542.wid;
                                var547 = var442 + var36 * var542.wid;
                                if (var547 >= var542.fastSpots.length) {
                                    var447 = false;
                                } else {
                                    var553 = var542.fastSpots[var547];
                                    if (var553 != null) {
                                        if (var544 > 31) {
                                            var557 = var553.high;
                                        } else {
                                            var557 = var553.low;
                                        }
                                        var562 = var557 & 1 << var544 != 0;
                                    } else {
                                        var562 = false;
                                    }
                                    var447 = var562;
                                }
                            } else {
                                var447 = false;
                            }
                        } else {
                            var447 = true;
                        }
                    }
                    if (!var447) {
                        var31 = false;
                        break;
                    }
                    var566 = var318 - var315;
                    var318 = var566;
                    if (var566 < 0) {
                        var36 += var37;
                        var318 += var313;
                    }
                }
            }
            var302 = var31;
        }
        if (var302) {
            var var571: pr.Level = b._level;
            var propsAoeDuration: Null<Float> = this.get_curSkillInf().props.aoeDuration;
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam628):
                        var60 = enumParam628;
                    case Active(enumParam629):
                        var60 = enumParam629;
                    case Talisman(enumParam630):
                        var60 = enumParam630;
                    case BagItem(enumParam631):
                        var60 = enumParam631;
                    case __D_Passive:
                        var60 = null;
                    case Consumable(enumParam632):
                        var60 = enumParam632;
                    case PreciousLoot(enumParam633):
                        var60 = enumParam633;
                    case Meta(enumParam634):
                        var60 = enumParam634;
                    case Perk(enumParam635):
                        var60 = enumParam635;
                    case Skin(enumParam636):
                        var60 = enumParam636;
                    case Head(enumParam637):
                        var60 = enumParam637;
                    case Aspect(enumParam638):
                        var60 = enumParam638;
                    case BossRushStatueUnlock(enumParam639):
                        var60 = enumParam639;
                }
                item2._itemData = dataItem.byId.get(var60);
            }
            var propsDuration: Null<Float> = item2._itemData.props.duration;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item3.kind;
                switch (kind3) {
                    case Weapon(enumParam640):
                        var60 = enumParam640;
                    case Active(enumParam641):
                        var60 = enumParam641;
                    case Talisman(enumParam642):
                        var60 = enumParam642;
                    case BagItem(enumParam643):
                        var60 = enumParam643;
                    case __D_Passive:
                        var60 = null;
                    case Consumable(enumParam644):
                        var60 = enumParam644;
                    case PreciousLoot(enumParam645):
                        var60 = enumParam645;
                    case Meta(enumParam646):
                        var60 = enumParam646;
                    case Perk(enumParam647):
                        var60 = enumParam647;
                    case Skin(enumParam648):
                        var60 = enumParam648;
                    case Head(enumParam649):
                        var60 = enumParam649;
                    case Aspect(enumParam650):
                        var60 = enumParam650;
                    case BossRushStatueUnlock(enumParam651):
                        var60 = enumParam651;
                }
                item3._itemData = dataItem2.byId.get(var60);
            }
            var571.addAreaAffectS(this_, x, cast(propsAoeDuration, Float), 90, cast(propsDuration, Float), Const.scaleHeroValueToTier(item3._itemData.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
        return;
    });
        if (te != null) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            a.carrier = b;
            tool.atk.AttackUtils.hit(a, te);
            if (a.isSuccess()) {
                dotDmg = this.owner.getDoTValue(this.item, this.itemInf.props.dps, te, this);
                te.setAffectS(90, cast(this.itemInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public override function shoot(bulletsOut: Array<Dynamic>): Void {
        var pivot2: SpritePivot;
        var var32: LibGroup;
        var var95: LibGroup;
        var var37: FrameData;
        super.shoot(cast bulletsOut);
        var ang: Float = super.getBowTargetAng(cast 11, null, false);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.overrideBaseDamage(0);
        var var60: Null<Float> = cast 1;
        if (var60 == null) {
            var60 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var60, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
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
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "alchemyBullet") {
            bSpr.groupName = "alchemyBullet";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var32 = lib3.currentGroup;
            } else {
                var32 = lib3.groups.get(groupName2);
            }
            bSpr.group = var32;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var95 = lib2.currentGroup;
            } else {
                var95 = lib2.groups.get(groupName3);
            }
            if (var95 == null) {
                var37 = null;
            } else {
                var37 = var95.frames[0];
            }
            bSpr.frameData = var37;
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
        b.ammoSkin = "brokenExplosiveArrow";
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var137: Null<Float> = cast 2;
        if (var137 == null) {
            var137 = 1.0;
        }
        b.removeAllLights(true);
        var var143: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor2, 1.2 * cast(var137, Float), 5.0 * var143, 0.35);
        b.onBulletHit = (this_, e) -> {
        if (!this_.dontStopBullets) {
            this.explode(b, this_);
        }
        return;
    };
        var idx: Int = 0;
        b.onFixedUpdate = () -> {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var99: pr.Level;
        var cx2: Int;
        var var101: en.Bullet;
        var cy2: Int;
        var var102: Int;
        var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var110: Float;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var38: String;
        var var126: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var duration4: Null<Float>;
        var duration5: Float;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var153: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var propsDps: Dynamic;
        var owner2: en.Hero;
        var var158: tool.weap.bow.AlchemicGun;
        var item5: tool.InventItem;
        var scaleHeroValueToTier2: Float;
        var var159: tool.weap.bow.AlchemicGun;
        var item6: tool.InventItem;
        var damageBonus: Float;
        var var163: tool.weap.bow.AlchemicGun;
        var item7: tool.InventItem;
        var var1: en.Bullet = b;
        var1.bulletRotation += 0.2 * b.dir;
        var cd2: tool.Cooldown = b.cd;
        var var53: Float = 0.06 * b.cd.baseFps;
        if (cd2.fastCheck.exists(1526726656)) {
            var12 = true;
        } else {
            var var58: Float = Math.ffloor(var53 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1526726656);
            if (get2 == null || !(var58 < get2.frames) || !false) {
                if (var58 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var58;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1526726656, var58);
                        cd2.fastCheck.set(1526726656, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            this.owner._level.fx.slimeTrail((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.dir, 6600567, 11491458);
        }
        for (off in 0...2) {
            var99 = b._level;
            cx2 = b.cx;
            var101 = b;
            cy2 = var101.cy;
            var102 = var101.cy + off;
            curSkillInf = this.get_curSkillInf();
            props2 = curSkillInf.props;
            var110 = cast(curSkillInf.props.aoeDuration, Float) * (0.15 + Math.random() * 0.1);
            item3 = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam168):
                        var38 = enumParam168;
                    case Active(enumParam169):
                        var38 = enumParam169;
                    case Talisman(enumParam170):
                        var38 = enumParam170;
                    case BagItem(enumParam171):
                        var38 = enumParam171;
                    case __D_Passive:
                        var38 = null;
                    case Consumable(enumParam172):
                        var38 = enumParam172;
                    case PreciousLoot(enumParam173):
                        var38 = enumParam173;
                    case Meta(enumParam174):
                        var38 = enumParam174;
                    case Perk(enumParam175):
                        var38 = enumParam175;
                    case Skin(enumParam176):
                        var38 = enumParam176;
                    case Head(enumParam177):
                        var38 = enumParam177;
                    case Aspect(enumParam178):
                        var38 = enumParam178;
                    case BossRushStatueUnlock(enumParam179):
                        var38 = enumParam179;
                }
                item3._itemData = dataItem.byId.get(var38);
            }
            var126 = item3._itemData;
            props3 = item3._itemData.props;
            duration4 = props3.duration;
            duration5 = cast(props3.duration, Float);
            item4 = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam180):
                        var38 = enumParam180;
                    case Active(enumParam181):
                        var38 = enumParam181;
                    case Talisman(enumParam182):
                        var38 = enumParam182;
                    case BagItem(enumParam183):
                        var38 = enumParam183;
                    case __D_Passive:
                        var38 = null;
                    case Consumable(enumParam184):
                        var38 = enumParam184;
                    case PreciousLoot(enumParam185):
                        var38 = enumParam185;
                    case Meta(enumParam186):
                        var38 = enumParam186;
                    case Perk(enumParam187):
                        var38 = enumParam187;
                    case Skin(enumParam188):
                        var38 = enumParam188;
                    case Head(enumParam189):
                        var38 = enumParam189;
                    case Aspect(enumParam190):
                        var38 = enumParam190;
                    case BossRushStatueUnlock(enumParam191):
                        var38 = enumParam191;
                }
                item4._itemData = dataItem2.byId.get(var38);
            }
            var153 = item4._itemData;
            propsDps = item4._itemData.props.dps;
            owner2 = this.owner;
            var158 = this;
            item5 = var158.item;
            scaleHeroValueToTier2 = Const.scaleHeroValueToTier(propsDps, owner2.getRelevantTierFor(var158.item));
            var159 = this;
            item6 = var159.item;
            damageBonus = var159.item.getDamageBonus();
            var163 = this;
            item7 = var163.item;
            var99.addAreaAffectS(cx2, var102, var110, 90, duration5 * 0.33, scaleHeroValueToTier2 * (1.0 + damageBonus), cast var163.item.affixes);
        }
        return;
    };
        b.onBlock = (__lam0: Bool) -> __anon_36311(__ClosureCtx_23316.Ctx(b, this), __lam0);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
        this.gunCycle++;
    }

    public static function __anon_36311(byEnt: __ClosureCtx_23316, b: Bool): Void {
        (switch (byEnt) { case __ClosureCtx_23316.Ctx(_, __param): __param; }).explode((switch (byEnt) { case __ClosureCtx_23316.Ctx(__param, _): __param; }), null);
    }
}
