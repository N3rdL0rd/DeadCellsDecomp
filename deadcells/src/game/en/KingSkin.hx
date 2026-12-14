// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.RandDeck;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import shader.ColorMap;

class KingSkin extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.KingSkin);
    public static var __eclids: Array<Int> = [60313, 38538];

    public var runSpd: Float;
    public var runFrames: Int;
    public var runAnims: Array<String>;
    public var hasWineGlass: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.hasWineGlass = true;
        this.runFrames = 0;
        this.runSpd = 0.23;
        super(lvl, x, y);
        this.hei = 54.0;
    }

    public override function init(): Void {
        this.runAnims = ["run", "runB", "runDance", "runInjured", "runBInjured"].copy();
        super.init();
    }

    public override function initGfx(): Void {
        var anim2: AnimManager;
        var var35: Array<String>;
        var var309: Null<Float>;
        var anim3: AnimManager;
        var var339: Array<String>;
        var var341: Null<Float>;
        var anim4: AnimManager;
        var var374: Array<String>;
        var var376: Null<Float>;
        var anim5: AnimManager;
        var var409: Array<String>;
        var var411: Null<Float>;
        var anim6: AnimManager;
        var var487: Array<String>;
        var var490: Null<Float>;
        super.initGfx();
        var skin: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; } = null;
        for (s in (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; }>)) {
            if (s.item == "KingDefault") {
                skin = s;
                break;
            }
        }
        var defaultAnimGroup: String = "idle";
        var spriteLib: SpriteLib = Assets.getHeroLib(skin);
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(defaultAnimGroup);
        super.initSprite(spriteLib, defaultAnimGroup, 0.5, 0.5, Const.DP_ROOM_MAIN_HERO, true, null, normalTexture);
        this.spr.get_anim().registerStateAnim("rollEnd", 14, 0.6, function(): Bool {
        var var2: LevelMap;
        var var35: LevelMap;
        var arg0Cx: Int;
        var var37: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var60: LevelMap;
        var var62: Int;
        var var63: Int;
        var var26: Bool;
        var var92: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.map;
                }
                arg0Cx = this.cx;
                var37 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var35.wid || var37 < 0 || var37 >= var35.hei || var35.collisions[arg0Cx + var37 * var35.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var60 = null;
                            } else {
                                var60 = this._level.map;
                            }
                            var62 = this.cx;
                            var63 = this.cy;
                            var18 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var60 = null;
                        } else {
                            var60 = this._level.map;
                        }
                        var62 = this.cx;
                        var63 = this.cy;
                        var18 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            var26 = this.affects[3].length > 0 && this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("rollEnd") : LibGroup).anim.length / 60.0 * 0.5;
        } else {
            var26 = false;
        }
        if (var26) {
            if (this._level == null) {
                var92 = null;
            } else {
                var92 = this._level.map;
            }
        } else {
            return false;
        }
        var arg0Cx2: Int = this.cx;
        var arg0Cy: Int = this.cy;
        return !(arg0Cx2 >= 0 && arg0Cx2 < var92.wid && arg0Cy >= 0 && arg0Cy < var92.hei && var92.collisions[arg0Cx2 + arg0Cy * var92.wid] & 64 != 0);
    }, true, null);
        this.spr.get_anim().registerStateAnim("rolling", 12, null, () -> this.affects[3].length > 0, true, null);
        this.spr.get_anim().registerStateAnim("jumpDown", 11, null, function(): Bool {
        var var8: LevelMap;
        var var31: LevelMap;
        var arg0Cx: Int;
        var var34: Int;
        var arg0Yr: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var58: LevelMap;
        var var60: Int;
        var var61: Int;
        var var76: Bool;
        if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            if (this._level != null) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    if (this._level == null) {
                        var31 = null;
                    } else {
                        var31 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var34 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var31.wid || var34 < 0 || var34 >= var31.hei || var31.collisions[arg0Cx + var34 * var31.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var12 = null;
                        } else {
                            var12 = this._level.map;
                        }
                        groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (arg0Yr >= groundYr && this.dy == 0.0) {
                            var22 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var58 = null;
                                } else {
                                    var58 = this._level.map;
                                }
                                var60 = this.cx;
                                var61 = this.cy;
                                var22 = var60 >= 0 && var60 < var58.wid && var61 >= 0 && var61 < var58.hei && var58.collisions[var60 + var61 * var58.wid] & 512 != 0;
                            } else {
                                var22 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var58 = null;
                            } else {
                                var58 = this._level.map;
                            }
                            var60 = this.cx;
                            var61 = this.cy;
                            var22 = var60 >= 0 && var60 < var58.wid && var61 >= 0 && var61 < var58.hei && var58.collisions[var60 + var61 * var58.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    var22 = false;
                }
            } else {
                var22 = false;
            }
            var76 = !var22;
        } else {
            var76 = false;
        }
        if (var76 && this.dy >= 0.0) {
            return !this.cd.fastCheck.exists(734003200);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("jumpUp", 10, null, function(): Bool {
        var var8: LevelMap;
        var var30: LevelMap;
        var arg0Cx: Int;
        var var33: Int;
        var arg0Yr: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var57: LevelMap;
        var var59: Int;
        var var60: Int;
        if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            if (this._level != null) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    if (this._level == null) {
                        var30 = null;
                    } else {
                        var30 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var33 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var30.wid || var33 < 0 || var33 >= var30.hei || var30.collisions[arg0Cx + var33 * var30.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var12 = null;
                        } else {
                            var12 = this._level.map;
                        }
                        groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (arg0Yr >= groundYr && this.dy == 0.0) {
                            var22 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var57 = null;
                                } else {
                                    var57 = this._level.map;
                                }
                                var59 = this.cx;
                                var60 = this.cy;
                                var22 = var59 >= 0 && var59 < var57.wid && var60 >= 0 && var60 < var57.hei && var57.collisions[var59 + var60 * var57.wid] & 512 != 0;
                            } else {
                                var22 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var57 = null;
                            } else {
                                var57 = this._level.map;
                            }
                            var59 = this.cx;
                            var60 = this.cy;
                            var22 = var59 >= 0 && var59 < var57.wid && var60 >= 0 && var60 < var57.hei && var57.collisions[var59 + var60 * var57.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    var22 = false;
                }
            } else {
                var22 = false;
            }
        } else {
            return false;
        }
        return !var22;
    }, true, null);
        this.spr.get_anim().registerStateAnim("land", 7, null, () -> this.cd.fastCheck.exists(65011712), true, null);
        this.spr.get_anim().registerStateAnim("stun", 6, null, function(): Bool {
        var var2: LevelMap;
        var var27: LevelMap;
        var arg0Cx: Int;
        var var29: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var52: LevelMap;
        var var54: Int;
        var var55: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var27 = null;
                } else {
                    var27 = this._level.map;
                }
                arg0Cx = this.cx;
                var29 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var27.wid || var29 < 0 || var29 >= var27.hei || var27.collisions[arg0Cx + var29 * var27.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var52 = null;
                            } else {
                                var52 = this._level.map;
                            }
                            var54 = this.cx;
                            var55 = this.cy;
                            var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var52 = null;
                        } else {
                            var52 = this._level.map;
                        }
                        var54 = this.cx;
                        var55 = this.cy;
                        var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            if (this.affects[8].length > 0) {
                return this.getHighestAffectDurationS(8) > 0.15;
            }
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("crouch", 5, null, function(): Bool {
        var var13: Array<Dynamic>;
        if (this.affects[3].length <= 0) {
            var13 = this.affects[0];
        } else {
            return true;
        }
        return var13.length > 0;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 4, null, function(): Bool {
        var var2: LevelMap;
        var var29: LevelMap;
        var arg0Cx: Int;
        var var31: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var54: LevelMap;
        var var56: Int;
        var var57: Int;
        var var23: Bool;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                arg0Cx = this.cx;
                var31 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var29.wid || var31 < 0 || var31 >= var29.hei || var29.collisions[arg0Cx + var31 * var29.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var54 = null;
                            } else {
                                var54 = this._level.map;
                            }
                            var56 = this.cx;
                            var57 = this.cy;
                            var18 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var54 = null;
                        } else {
                            var54 = this._level.map;
                        }
                        var56 = this.cx;
                        var57 = this.cy;
                        var18 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18 && !this.cd.fastCheck.exists(1562378240)) {
            var23 = false;
        } else {
            var arg0Dx: Float = this.dx;
            var23 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= this.runSpd * 0.1;
        }
        if (var23) {
            return this.cd.fastCheck.exists(222298112);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("run", 2, null, function(): Bool {
        var var6: LevelMap;
        var var29: LevelMap;
        var arg0Cx: Int;
        var var31: Int;
        var arg0Yr: Float;
        var var12: LevelMap;
        var var19: Bool;
        var var56: LevelMap;
        var var58: Int;
        var var59: Int;
        var var76: Bool;
        var arg0Dx: Float = this.dx;
        var var2: Float = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx);
        var var3: Float = this.runSpd * 0.25;
        if (var2 >= var3) {
            if (this._level != null) {
                if (this._level == null) {
                    var6 = null;
                } else {
                    var6 = this._level.map;
                }
                if (var6 != null) {
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var29 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var31 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var29.wid || var31 < 0 || var31 >= var29.hei || var29.collisions[arg0Cx + var31 * var29.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var12 = null;
                        } else {
                            var12 = this._level.map;
                        }
                        var3 = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (arg0Yr >= var3 && this.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var56 = null;
                                } else {
                                    var56 = this._level.map;
                                }
                                var58 = this.cx;
                                var59 = this.cy;
                                var19 = var58 >= 0 && var58 < var56.wid && var59 >= 0 && var59 < var56.hei && var56.collisions[var58 + var59 * var56.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var56 = null;
                            } else {
                                var56 = this._level.map;
                            }
                            var58 = this.cx;
                            var59 = this.cy;
                            var19 = var58 >= 0 && var58 < var56.wid && var59 >= 0 && var59 < var56.hei && var56.collisions[var58 + var59 * var56.wid] & 512 != 0;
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
            var76 = var19 || this.cd.fastCheck.exists(1562378240);
        } else {
            var76 = false;
        }
        if (var76) {
            return this._level.game.hasCinematic();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("wallRun", 3, 1.5, function(): Bool {
        var var8: Float;
        if (this.collisionMode == CollisionMode.WallGrab) {
            var var7: Float = this.dy + this.bdy;
            var8 = (var7 < 0.0 ? -var7 : var7);
        } else {
            return false;
        }
        return var8 >= 0.1;
    }, true, null);
        this.spr.get_anim().registerStateAnim("wallIdle", 2, null, () -> this.collisionMode == CollisionMode.WallGrab, true, null);
        this.spr.get_anim().registerStateAnim("wineIdle", 1, null, () -> this.hasWineGlass, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> !this.hasWineGlass, true, null);
        this.spr.get_anim().registerTransition("dash", "crouch", "endDashCrouch", null, null, null);
        this.spr.get_anim().registerTransition("dash", "idle", "endDashCrouch", null, null, null);
        this.spr.get_anim().registerTransition("jumpUp", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("rollEnd", "idle", "rollIdle", 0.6, null, null);
        this.spr.get_anim().registerTransition("idle", "interact", "idleInteract", 2.5, null, null);
        this.spr.get_anim().registerTransition("interact", "idle", "interactIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("idle", "crouchInteract", "idleCrouchInteract", 2.5, null, null);
        this.spr.get_anim().registerTransition("crouchInteract", "idle", "crouchInteractIdle", cast 1, null, null);
        this.spr.get_anim().registerTransition("idle", "knocking", "idleKnocking", 1.5, null, null);
        this.spr.get_anim().registerTransition("knocking", "idle", "knockingIdle", 1.25, null, null);
        this.spr.get_anim().registerTransition("idle", "remain", "idleRemain", null, null, null);
        this.spr.get_anim().registerTransition("remain", "idle", "remainIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "stairs", "idleStairs", 1.5, null, null);
        this.spr.get_anim().registerTransition("idle", "castA", "idleCastA", 1.5, null, null);
        this.spr.get_anim().registerTransition("castA", "idle", "castAIdle", 1.5, null, null);
        for (id in this.runAnims) {
            anim2 = this.spr.get_anim();
            var35 = ["idle", id];
            var309 = 1.5;
            if (var309 == null) {
                var309 = 1.0;
            }
            var var314_src = ["castA"];
            for (var314 in var314_src) {
                for (var319 in var35) {
                    anim2.registerTransition(var314, var319, "castAIdle", var309, false, null);
                }
            }
            anim3 = this.spr.get_anim();
            var339 = ["idle", id];
            var341 = 1.5;
            if (var341 == null) {
                var341 = 1.0;
            }
            var var347_src = ["land"];
            for (var347 in var347_src) {
                for (var353 in var339) {
                    anim3.registerTransition(var347, var353, "rise", var341, false, null);
                }
            }
            anim4 = this.spr.get_anim();
            var374 = ["idle", id];
            var376 = 1.5;
            if (var376 == null) {
                var376 = 1.0;
            }
            var var382_src = ["crouch"];
            for (var382 in var382_src) {
                for (var388 in var374) {
                    anim4.registerTransition(var382, var388, "rise", var376, false, null);
                }
            }
            anim5 = this.spr.get_anim();
            var409 = ["idle", id];
            var411 = 1.25;
            if (var411 == null) {
                var411 = 1.0;
            }
            var var417_src = ["endClimb"];
            for (var417 in var417_src) {
                for (var423 in var409) {
                    anim5.registerTransition(var417, var423, "rise", var411, false, null);
                }
            }
            this.spr.get_anim().registerTransition("dash", id, "endDashRun", null, null, null);
            this.spr.get_anim().registerTransition(id, "jumpDown", "jumpTransition", null, null, null);
            this.spr.get_anim().registerTransition(id, "idle", "runIdle", 1.25, null, () -> this.runFrames >= 15.0);
            this.spr.get_anim().registerTransition("idle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("runIdle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("rollEnd", id, "rollRun", 0.75, null, null);
            anim6 = this.spr.get_anim();
            var487 = ["idle", id];
            var490 = cast 2;
            if (var490 == null) {
                var490 = 1.0;
            }
            var var496_src = ["blockDashShield"];
            for (var496 in var496_src) {
                for (var502 in var487) {
                    anim6.registerTransition(var496, var502, "blockEndDashShield", var490, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("atkPunchA", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("atkPunchB", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("atkPunchC", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("comboKickA", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("comboKickB", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("comboKickC", "*", "fightIdle", cast 2, null, null);
        super.set_easeSpritePos(true);
        this.initColorMap(skin);
    }

    public function initColorMap(inf: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; }): Void {
        var s: ColorMap = (cast this.spr.getShader(ColorMap) : ColorMap);
        if (s != null) {
            this.spr.removeShader(s);
        }
        var map: h3d.mat.Texture = Assets.getHeroColorMap(inf);
        if (map != null) {
            (cast this.spr.addShader(new ColorMap(map)) : ColorMap);
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_king1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_king2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_king3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_king4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_king5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_king6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_king7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_king8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public function isPlayingRunAnim(): Bool {
        var anim: AnimManager;
        for (id in this.runAnims) {
            anim = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == id) {
                    return true;
                }
            }
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isPlayingRunAnim()) {
            this.runFrames++;
        } else {
            this.runFrames = 0;
        }
    }

    public override function getCLID(): Int {
        return en.KingSkin.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var runSpd2: Float = this.runSpd;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), runSpd2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, runSpd2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var runFrames2: Int = this.runFrames;
        if (runFrames2 >= 0 && runFrames2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = runFrames2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), runFrames2);
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("runSpd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("runFrames");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.KingSkin.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.runSpd = 0.23;
        this.runFrames = 0;
        this.hasWineGlass = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.runSpd = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var12: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var14: Int = input2.get(inPos2);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.runFrames = var14;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.KingSkin.__eclids;
    }
}
