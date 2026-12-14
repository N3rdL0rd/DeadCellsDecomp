// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;
class FireBall extends en.Bullet {
    public static var __eclids: Array<Int> = [64847, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.FireBall);

    public var legAffixRadius: Int;
    public var legAffixMult: Float;
    public var legDmgMult: Float;
    public var useAreaFire: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float) {
        this.useAreaFire = false;
        this.legDmgMult = 1.0;
        super(from, atk, ang, spd, null);
        this.radius = 14.399999999999999;
        var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("FireVacuum");
        this.legAffixRadius = Std.int(cast(inf.props.radius, Float));
        this.legAffixMult = cast(inf.props.prct, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "bodyPart", 0.5, 0.5, Const.DP_ROOM_MAIN, null, null, null);
        var sprColor: h3d.Vector = this.spr.color;
        var var26: Null<Float> = 1.0;
        if (var26 == null) {
            var26 = 1.0;
        }
        var var34: Int = Std.int(cast(var26, Float) * 255.0) << 24 | 4133906;
        sprColor.x = (var34 >> 16 & 255) / 255.0;
        sprColor.y = (var34 >> 8 & 255) / 255.0;
        sprColor.z = (var34 & 255) / 255.0;
        sprColor.w = (var34 >>> 24) / 255.0;
        var var60: Null<Float> = cast 4;
        if (var60 == null) {
            var60 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(14097169, 1.2 * cast(var60, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function vanish(): Void {
        this._level.fx.fireBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.destroy();
    }

    public override function onStep(): Void {
        var var9: Bool;
        var var24: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var40: Bool;
        super.onStep();
        if (this.useAreaFire) {
            var cd2: tool.Cooldown = this.cd;
            var var20: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1468006400)) {
                var9 = true;
            } else {
                var24 = Math.ffloor(var20 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1468006400);
                if (get2 == null || var24 >= get2.frames || !false) {
                    if (var24 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var24;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1468006400, var24);
                            cd2.fastCheck.set(1468006400, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var40 = !var9;
        } else {
            var40 = false;
        }
        if (var40 && !this.destroyed) {
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(this.legAffixRadius), function(x: Int, y: Int) {
        var var11: LevelMap;
        var get2: Bool;
        var var56: LevelMap;
        var var17: LevelMap;
        var var22: Bool;
        var var140: LevelMap;
        var var142: Int;
        var var145: Int;
        var var25: SpotFlags;
        var var151: Int;
        var var156: Bool;
        var var160: LevelMap;
        var var163: Bool;
        var var165: LevelMap;
        var var201: LevelMap;
        var var28: Bool;
        var var257: LevelMap;
        var var259: Int;
        var var262: Int;
        var var268: SpotFlags;
        var var272: Int;
        var var277: Bool;
        var var281: Bool;
        var var284: Bool;
        var var292: Int;
        var var293: Int;
        var var294: Int;
        var var38: Int;
        var var303: LevelMap;
        var var37: Bool;
        var var306: LevelMap;
        var var339: LevelMap;
        var var45: Bool;
        var var393: LevelMap;
        var var395: Int;
        var var398: Int;
        var var404: SpotFlags;
        var var408: Int;
        var var413: Bool;
        var var417: Int;
        var var423: Int;
        var var426: LevelMap;
        var var429: Bool;
        var var431: LevelMap;
        var var467: LevelMap;
        var var522: Bool;
        var var524: LevelMap;
        var var526: Int;
        var var529: Int;
        var var535: SpotFlags;
        var var539: Int;
        var var544: Bool;
        var var548: Int;
        var effect: tool.LevelAreaAffect;
        var atk: tool.atk.AttackData;
        var var607: Float;
        var var609: Float;
        var var7: Int = this.cx;
        var var8: Int = this.cy;
        var var9: Int = x;
        var var10: Int = y;
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.map;
        }
        if (var11 == null) {
            get2 = true;
        } else {
            if (this._level == null) {
                var56 = null;
            } else {
                var56 = this._level.map;
            }
            if (var7 >= 0 && var7 < var56.wid && var8 >= 0 && var8 < var56.hei) {
                if (var7 < 0 || var7 >= var56.wid || var8 < 0 || var8 >= var56.hei || var56.collisions[var7 + var8 * var56.wid] & 1 != 0 && var56.collisions[var7 + var8 * var56.wid] & 4 == 0) {
                    if (false) {
                        if (this._level == null) {
                            var17 = null;
                        } else {
                            var17 = this._level.map;
                        }
                        if (var7 >= 0 && var7 < var17.wid && var8 >= 0 && var8 < var17.hei) {
                            if (var17.collisions[var7 + var8 * var17.wid] & 8 != 0) {
                                if (var7 < 0 || var7 >= var17.wid || var8 + 1 < 0 || var8 + 1 >= var17.hei || var17.collisions[var7 + (var8 + 1) * var17.wid] & 1 != 0) {
                                    var22 = var7 >= 0 && var7 < var17.wid && var8 - 1 >= 0 && var8 - 1 < var17.hei && var17.collisions[var7 + (var8 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var22 = true;
                                }
                            } else {
                                var22 = false;
                            }
                        } else {
                            var22 = false;
                        }
                    } else {
                        var22 = false;
                    }
                } else {
                    var22 = true;
                }
            } else {
                if (false) {
                    if (this._level == null) {
                        var17 = null;
                    } else {
                        var17 = this._level.map;
                    }
                    if (var7 >= 0 && var7 < var17.wid && var8 >= 0 && var8 < var17.hei) {
                        if (var17.collisions[var7 + var8 * var17.wid] & 8 != 0) {
                            if (var7 < 0 || var7 >= var17.wid || var8 + 1 < 0 || var8 + 1 >= var17.hei || var17.collisions[var7 + (var8 + 1) * var17.wid] & 1 != 0) {
                                var22 = var7 >= 0 && var7 < var17.wid && var8 - 1 >= 0 && var8 - 1 < var17.hei && var17.collisions[var7 + (var8 - 1) * var17.wid] & 512 != 0;
                            } else {
                                var22 = true;
                            }
                        } else {
                            var22 = false;
                        }
                    } else {
                        var22 = false;
                    }
                } else {
                    var22 = false;
                }
            }
            if (!var22) {
                if (null != null) {
                    if (this._level == null) {
                        var140 = null;
                    } else {
                        var140 = this._level.map;
                    }
                    var142 = cast(null, Int);
                    var145 = var7 + var8 * var140.wid;
                    if (var145 >= var140.fastSpots.length) {
                        get2 = false;
                    } else {
                        var25 = var140.fastSpots[var145];
                        if (var25 != null) {
                            if (var142 > 31) {
                                var151 = var25.high;
                            } else {
                                var151 = var25.low;
                            }
                            var156 = var151 & 1 << var142 != 0;
                        } else {
                            var156 = false;
                        }
                        get2 = var156;
                    }
                } else {
                    get2 = false;
                }
            } else {
                get2 = true;
            }
        }
        if (get2) {
            if (this._level == null) {
                var160 = null;
            } else {
                var160 = this._level.map;
            }
            if (var160 == null) {
                var163 = true;
            } else {
                if (this._level == null) {
                    var165 = null;
                } else {
                    var165 = this._level.map;
                }
                if (x >= 0 && x < var165.wid && y >= 0 && y < var165.hei) {
                    if (x < 0 || x >= var165.wid || y < 0 || y >= var165.hei || var165.collisions[x + y * var165.wid] & 1 != 0 && var165.collisions[x + y * var165.wid] & 4 == 0) {
                        if (false) {
                            if (this._level == null) {
                                var201 = null;
                            } else {
                                var201 = this._level.map;
                            }
                            if (x >= 0 && x < var201.wid && y >= 0 && y < var201.hei) {
                                if (var201.collisions[x + y * var201.wid] & 8 != 0) {
                                    if (x < 0 || x >= var201.wid || y + 1 < 0 || y + 1 >= var201.hei || var201.collisions[x + (y + 1) * var201.wid] & 1 != 0) {
                                        var28 = x >= 0 && x < var201.wid && y - 1 >= 0 && y - 1 < var201.hei && var201.collisions[x + (y - 1) * var201.wid] & 512 != 0;
                                    } else {
                                        var28 = true;
                                    }
                                } else {
                                    var28 = false;
                                }
                            } else {
                                var28 = false;
                            }
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = true;
                    }
                } else {
                    if (false) {
                        if (this._level == null) {
                            var201 = null;
                        } else {
                            var201 = this._level.map;
                        }
                        if (x >= 0 && x < var201.wid && y >= 0 && y < var201.hei) {
                            if (var201.collisions[x + y * var201.wid] & 8 != 0) {
                                if (x < 0 || x >= var201.wid || y + 1 < 0 || y + 1 >= var201.hei || var201.collisions[x + (y + 1) * var201.wid] & 1 != 0) {
                                    var28 = x >= 0 && x < var201.wid && y - 1 >= 0 && y - 1 < var201.hei && var201.collisions[x + (y - 1) * var201.wid] & 512 != 0;
                                } else {
                                    var28 = true;
                                }
                            } else {
                                var28 = false;
                            }
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = false;
                    }
                }
                if (!var28) {
                    if (null != null) {
                        if (this._level == null) {
                            var257 = null;
                        } else {
                            var257 = this._level.map;
                        }
                        var259 = cast(null, Int);
                        var262 = x + y * var257.wid;
                        if (var262 >= var257.fastSpots.length) {
                            var163 = false;
                        } else {
                            var268 = var257.fastSpots[var262];
                            if (var268 != null) {
                                if (var259 > 31) {
                                    var272 = var268.high;
                                } else {
                                    var272 = var268.low;
                                }
                                var277 = var272 & 1 << var259 != 0;
                            } else {
                                var277 = false;
                            }
                            var163 = var277;
                        }
                    } else {
                        var163 = false;
                    }
                } else {
                    var163 = true;
                }
            }
            var281 = !var163;
        } else {
            var281 = true;
        }
        if (var281) {
            var284 = false;
        } else {
            var var285: Int = y - var8;
            var var286: Int = x - var7;
            var var288: Int = (var285 < 0 ? -var285 : var285);
            var var290: Int = (var286 < 0 ? -var286 : var286);
            var var291: Bool = var288 > var290;
            if (var288 > var290) {
                var292 = var7;
                var7 = var8;
                var8 = var292;
                var9 = y;
                var10 = x;
            }
            if (var9 < var7) {
                var293 = var7;
                var7 = var9;
                var9 = var293;
                var294 = var8;
                var8 = var10;
                var10 = var294;
            }
            var var295: Int = var9 - var7;
            var var296: Int = var10 - var8;
            var var297: Int = Math.floor((var10 - var8 < 0 ? -var296 : var296));
            var var300: Int = Math.floor(var295 / 2.0);
            var var34: Int = var8;
            var var35: Int = (var8 < var10 ? 1 : -1);
            var var29: Bool = true;
            if (var291) {
                var38 = var9 + 1;
                for (var301 in var7...var38) {
                    if (this._level == null) {
                        var303 = null;
                    } else {
                        var303 = this._level.map;
                    }
                    if (var303 == null) {
                        var37 = true;
                    } else {
                        if (this._level == null) {
                            var306 = null;
                        } else {
                            var306 = this._level.map;
                        }
                        if (var34 >= 0 && var34 < var306.wid && var301 >= 0 && var301 < var306.hei) {
                            if (var34 < 0 || var34 >= var306.wid || var301 < 0 || var301 >= var306.hei || var306.collisions[var34 + var301 * var306.wid] & 1 != 0 && var306.collisions[var34 + var301 * var306.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var339 = null;
                                    } else {
                                        var339 = this._level.map;
                                    }
                                    if (var34 >= 0 && var34 < var339.wid && var301 >= 0 && var301 < var339.hei) {
                                        if (var339.collisions[var34 + var301 * var339.wid] & 8 != 0) {
                                            if (var34 < 0 || var34 >= var339.wid || var301 + 1 < 0 || var301 + 1 >= var339.hei || var339.collisions[var34 + (var301 + 1) * var339.wid] & 1 != 0) {
                                                var45 = var34 >= 0 && var34 < var339.wid && var301 - 1 >= 0 && var301 - 1 < var339.hei && var339.collisions[var34 + (var301 - 1) * var339.wid] & 512 != 0;
                                            } else {
                                                var45 = true;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var339 = null;
                                } else {
                                    var339 = this._level.map;
                                }
                                if (var34 >= 0 && var34 < var339.wid && var301 >= 0 && var301 < var339.hei) {
                                    if (var339.collisions[var34 + var301 * var339.wid] & 8 != 0) {
                                        if (var34 < 0 || var34 >= var339.wid || var301 + 1 < 0 || var301 + 1 >= var339.hei || var339.collisions[var34 + (var301 + 1) * var339.wid] & 1 != 0) {
                                            var45 = var34 >= 0 && var34 < var339.wid && var301 - 1 >= 0 && var301 - 1 < var339.hei && var339.collisions[var34 + (var301 - 1) * var339.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        if (!var45) {
                            if (null != null) {
                                if (this._level == null) {
                                    var393 = null;
                                } else {
                                    var393 = this._level.map;
                                }
                                var395 = cast(null, Int);
                                var398 = var34 + var301 * var393.wid;
                                if (var398 >= var393.fastSpots.length) {
                                    var37 = false;
                                } else {
                                    var404 = var393.fastSpots[var398];
                                    if (var404 != null) {
                                        if (var395 > 31) {
                                            var408 = var404.high;
                                        } else {
                                            var408 = var404.low;
                                        }
                                        var413 = var408 & 1 << var395 != 0;
                                    } else {
                                        var413 = false;
                                    }
                                    var37 = var413;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = true;
                        }
                    }
                    if (!var37) {
                        var29 = false;
                        break;
                    }
                    var417 = var300 - var297;
                    var300 = var417;
                    if (var417 < 0) {
                        var34 += var35;
                        var300 += var295;
                    }
                }
            } else {
                var423 = var9 + 1;
                for (var424 in var7...var423) {
                    if (this._level == null) {
                        var426 = null;
                    } else {
                        var426 = this._level.map;
                    }
                    if (var426 == null) {
                        var429 = true;
                    } else {
                        if (this._level == null) {
                            var431 = null;
                        } else {
                            var431 = this._level.map;
                        }
                        if (var424 >= 0 && var424 < var431.wid && var34 >= 0 && var34 < var431.hei) {
                            if (var424 < 0 || var424 >= var431.wid || var34 < 0 || var34 >= var431.hei || var431.collisions[var424 + var34 * var431.wid] & 1 != 0 && var431.collisions[var424 + var34 * var431.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var467 = null;
                                    } else {
                                        var467 = this._level.map;
                                    }
                                    if (var424 >= 0 && var424 < var467.wid && var34 >= 0 && var34 < var467.hei) {
                                        if (var467.collisions[var424 + var34 * var467.wid] & 8 != 0) {
                                            if (var424 < 0 || var424 >= var467.wid || var34 + 1 < 0 || var34 + 1 >= var467.hei || var467.collisions[var424 + (var34 + 1) * var467.wid] & 1 != 0) {
                                                var522 = var424 >= 0 && var424 < var467.wid && var34 - 1 >= 0 && var34 - 1 < var467.hei && var467.collisions[var424 + (var34 - 1) * var467.wid] & 512 != 0;
                                            } else {
                                                var522 = true;
                                            }
                                        } else {
                                            var522 = false;
                                        }
                                    } else {
                                        var522 = false;
                                    }
                                } else {
                                    var522 = false;
                                }
                            } else {
                                var522 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var467 = null;
                                } else {
                                    var467 = this._level.map;
                                }
                                if (var424 >= 0 && var424 < var467.wid && var34 >= 0 && var34 < var467.hei) {
                                    if (var467.collisions[var424 + var34 * var467.wid] & 8 != 0) {
                                        if (var424 < 0 || var424 >= var467.wid || var34 + 1 < 0 || var34 + 1 >= var467.hei || var467.collisions[var424 + (var34 + 1) * var467.wid] & 1 != 0) {
                                            var522 = var424 >= 0 && var424 < var467.wid && var34 - 1 >= 0 && var34 - 1 < var467.hei && var467.collisions[var424 + (var34 - 1) * var467.wid] & 512 != 0;
                                        } else {
                                            var522 = true;
                                        }
                                    } else {
                                        var522 = false;
                                    }
                                } else {
                                    var522 = false;
                                }
                            } else {
                                var522 = false;
                            }
                        }
                        if (!var522) {
                            if (null != null) {
                                if (this._level == null) {
                                    var524 = null;
                                } else {
                                    var524 = this._level.map;
                                }
                                var526 = cast(null, Int);
                                var529 = var424 + var34 * var524.wid;
                                if (var529 >= var524.fastSpots.length) {
                                    var429 = false;
                                } else {
                                    var535 = var524.fastSpots[var529];
                                    if (var535 != null) {
                                        if (var526 > 31) {
                                            var539 = var535.high;
                                        } else {
                                            var539 = var535.low;
                                        }
                                        var544 = var539 & 1 << var526 != 0;
                                    } else {
                                        var544 = false;
                                    }
                                    var429 = var544;
                                }
                            } else {
                                var429 = false;
                            }
                        } else {
                            var429 = true;
                        }
                    }
                    if (!var429) {
                        var29 = false;
                        break;
                    }
                    var548 = var300 - var297;
                    var300 = var548;
                    if (var548 < 0) {
                        var34 += var35;
                        var300 += var295;
                    }
                }
            }
            var284 = var29;
        }
        if (var284) {
            var var552: pr.Level = this._level;
            if (x >= 0 && x < var552.map.wid && y >= 0 && y < var552.map.hei) {
                effect = var552.fastAoeAccess[x + y * var552.map.wid];
            } else {
                effect = null;
            }
            if (effect != null && effect.a == 88 && effect.frames > 0.0) {
                effect.setDurationS(0.0);
                this._level.fx.fireVacuum(x * 24, y * 24, this.cx * 24, this.cy * 24, 16777215, 13369344);
                atk = this.atk;
                this.legDmgMult += this.legAffixMult;
                atk.dmgMultiplier += this.legAffixMult;
                atk.setTag(2, this.legDmgMult >= 2.0);
                atk.critMul = 0.75;
                this.maxDist += 12.0;
                var607 = (this.sprScaleX + this.sprScaleY) * 0.5 + this.legAffixMult / 2.0;
                var609 = (var607 < 0.0 ? 0.0 : (var607 > 3.0 ? 3.0 : var607));
                this.sprScaleY = var609;
                this.sprScaleX = var609;
                this._level.fx.fireBall(this, (this.sprScaleX + this.sprScaleY) * 0.5);
            }
        }
    });
        }
    }

    public override function playBlockSound(): Void {
        var var10: Float;
        var var23: Float;
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/env/hit_fire.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.spr != null) {
            var10 = this.spr.x;
        } else {
            var10 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var23 = this.spr.y;
        } else {
            var23 = (this.cy + this.yr) * 24.0;
        }
        lAudio2.playEventAt(loadCache2, var10, var23, null, null, null);
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(423624704)) {
            var9 = true;
        } else {
            var var22: Float = Math.ffloor(var19 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
            if (get2 == null || var22 >= get2.frames || !false) {
                if (var22 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var22;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(423624704, var22);
                        cd2.fastCheck.set(423624704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.fireBall(this, (this.sprScaleX + this.sprScaleY) * 0.5);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.FireBall.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.FireBall.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.legDmgMult = 1.0;
        this.useAreaFire = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
