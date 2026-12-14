// This file has been completely decompiled.
package en.hero;

import cine.RichterDeath;
import level.LevelMap;
import ui.HUD;
import libs.heaps.GamePad;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import shader.ColorBlend;
import shader.ColorMap;
import UserStats;
class Richter extends en.Hero {
    public static var __eclids: Array<Int> = [47917, 60929, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.hero.Richter);

    public var wasRunning: Bool;

    public function new(game: pr.Game) {
        this.wasRunning = false;
        super(game, "Richter");
        this.cells = 0;
        this.curseCounter = 0;
        this.weaponsManager = new tool.hero.weap.RichterWeaponsManager(this);
        this.mainSkillsManager = new tool.hero.mainSkills.RichterMainSkillsManager(this, game);
        this.activeSkillsManager = new tool.hero.activeSkills.RichterActiveSkillsManager(this);
        this.gravityFrict = 0.95;
    }

    public static function create(game: pr.Game): en.hero.Richter {
        var e: en.hero.Richter = new en.hero.Richter(game);
        e.init();
        return e;
    }

    public override function init(): Void {
        this.inventory.removeAllEquipments();
        this.runAnims = ["run", "runB", "runDance", "runInjured", "runBInjured"].copy();
        super.init();
        super.fullHeal();
        Cdb.NO_RANDOM = true;
    }

    public override function dispose(): Void {
        super.dispose();
        Cdb.NO_RANDOM = false;
    }

    public function getRunAnimId(): String {
        return (super.getLifeRatio() <= 0.33 ? "runInjured" : "run");
    }

    public override function getSkinInfo(): { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; } {
        for (s in (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; }>)) {
            if (s.item == "RichterROB") {
                return s;
            }
        }
        return null;
    }

    public override function initAnims(): Void {
        var anim2: AnimManager;
        var var40: Array<String>;
        var var347: Null<Float>;
        var anim3: AnimManager;
        var var377: Array<String>;
        var var379: Null<Float>;
        var anim4: AnimManager;
        var var412: Array<String>;
        var var414: Null<Float>;
        var anim5: AnimManager;
        var var447: Array<String>;
        var var449: Null<Float>;
        var anim6: AnimManager;
        var var525: Array<String>;
        var var528: Null<Float>;
        var anim7: AnimManager;
        var var561: Array<String>;
        var var564: Null<Float>;
        var anim8: AnimManager;
        var var597: Array<String>;
        var var600: Null<Float>;
        var anim9: AnimManager;
        var var633: Array<String>;
        var var636: Null<Float>;
        var anim10: AnimManager;
        var var669: Array<String>;
        var var672: Null<Float>;
        var anim11: AnimManager;
        var var705: Array<String>;
        var var708: Null<Float>;
        var anim12: AnimManager;
        var var741: Array<String>;
        var var744: Null<Float>;
        super.initAnims();
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/beheadedRichterROB_tracks.json"));
        var get2: SpriteLib = Assets.lib.get("atlas/beheadedRichterROB.atlas");
        var var9: Int = Const.DP_ROOM_MAIN_HERO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, var9, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beheadedRichterROB0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this.spr.get_anim().registerStateAnim("atkSpin", 16, null, () -> this.affects[62].length > 0, true, null);
        this.spr.get_anim().registerStateAnim("richterMode_tackle_end", 15, 0.6, function(): Bool {
        var var16: LevelMap;
        if (this.affects[3].length > 0 && this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("richterMode_tackle_end") : LibGroup).anim.length / 60.0 * 0.5) {
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
        } else {
            return false;
        }
        var arg0Cx: Int = this.cx;
        var arg0Cy: Int = this.cy;
        return !(arg0Cx >= 0 && arg0Cx < var16.wid && arg0Cy >= 0 && arg0Cy < var16.hei && var16.collisions[arg0Cx + arg0Cy * var16.wid] & 64 != 0);
    }, true, null);
        this.spr.get_anim().registerStateAnim("richterMode_tackle_loop", 12, null, () -> this.affects[3].length > 0, true, null);
        this.spr.get_anim().registerStateAnim("jumpDown", 11, null, function(): Bool {
        var var8: LevelMap;
        var var33: LevelMap;
        var arg0Cx: Int;
        var var36: Int;
        var arg0Yr: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var60: LevelMap;
        var var62: Int;
        var var63: Int;
        var var78: Bool;
        if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.collisionMode != CollisionMode.Pully) {
            if (this._level != null) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    if (this._level == null) {
                        var33 = null;
                    } else {
                        var33 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var36 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var33.wid || var36 < 0 || var36 >= var33.hei || var33.collisions[arg0Cx + var36 * var33.wid] & 1 != 0) {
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
                                    var60 = null;
                                } else {
                                    var60 = this._level.map;
                                }
                                var62 = this.cx;
                                var63 = this.cy;
                                var22 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                            } else {
                                var22 = false;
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
                            var22 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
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
            var78 = !var22;
        } else {
            var78 = false;
        }
        if (var78 && this.dy >= 0.0) {
            return !this.cd.fastCheck.exists(734003200);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("jumpUp", 10, null, function(): Bool {
        var var8: LevelMap;
        var var32: LevelMap;
        var arg0Cx: Int;
        var var35: Int;
        var arg0Yr: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var59: LevelMap;
        var var61: Int;
        var var62: Int;
        if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.collisionMode != CollisionMode.Pully) {
            if (this._level != null) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    if (this._level == null) {
                        var32 = null;
                    } else {
                        var32 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var35 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var32.wid || var35 < 0 || var35 >= var32.hei || var32.collisions[arg0Cx + var35 * var32.wid] & 1 != 0) {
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
                                    var59 = null;
                                } else {
                                    var59 = this._level.map;
                                }
                                var61 = this.cx;
                                var62 = this.cy;
                                var22 = var61 >= 0 && var61 < var59.wid && var62 >= 0 && var62 < var59.hei && var59.collisions[var61 + var62 * var59.wid] & 512 != 0;
                            } else {
                                var22 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var59 = null;
                            } else {
                                var59 = this._level.map;
                            }
                            var61 = this.cx;
                            var62 = this.cy;
                            var22 = var61 >= 0 && var61 < var59.wid && var62 >= 0 && var62 < var59.hei && var59.collisions[var61 + var62 * var59.wid] & 512 != 0;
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
        this.spr.get_anim().registerStateAnim("climbIdleB", 9, null, function(): Bool {
        var var3: Bool;
        if (this.collisionMode == CollisionMode.Pully) {
            var3 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var3;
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
        var id: String = null;
        for (id_it in this.runAnims) {
            id = id_it;
            this.spr.get_anim().registerStateAnim(id, 2, null, () -> {
        var get2: Float;
        var var15: LevelMap;
        var var81: LevelMap;
        var var85: Int;
        var var88: Int;
        var var102: Float;
        var var19: LevelMap;
        var var108: Int;
        var var110: Int;
        var var115: Float;
        var var124: LevelMap;
        var var128: Int;
        var var130: Int;
        var var26: Bool;
        var var148: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var var152: Int;
        var var178: Bool;
        var var182: Int;
        var var192: Bool;
        var var196: Int;
        var var44: Bool;
        var var166: Float;
        var parent2: tool.Controller;
        var var235: Int;
        var var245: Bool;
        var var249: Int;
        var var47: Bool;
        var var261: Int;
        var var49: Bool;
        var var299: Float;
        var parentGc: GamePad;
        var var309: Float;
        var var310: Float;
        var var313: Int;
        var var322: Float;
        var var327: Float;
        var var328: Float;
        var parent4: tool.Controller;
        var var360: Int;
        var var370: Bool;
        var var374: Int;
        var var384: Bool;
        var var388: Int;
        var var398: Bool;
        var var356: Float;
        var parent5: tool.Controller;
        var var430: Int;
        var var440: Bool;
        var var444: Int;
        var var453: Bool;
        var var457: Int;
        var var467: Bool;
        var var498: Float;
        var parentGc2: GamePad;
        var var509: Float;
        var var510: Float;
        var var517: Int;
        var var527: Float;
        var var532: Float;
        var var534: Float;
        var var540: Bool;
        var runAnimId: String = this.getRunAnimId();
        if (id == runAnimId) {
            var dx2: Float = this.dx;
            get2 = (dx2 < 0.0 ? -dx2 : dx2);
        } else {
            return false;
        }
        var var7: Float = this.runSpd * 0.25;
        if (!(get2 >= var7)) {
            var length2: Int = this.affects[68].length;
            if (length2 > 0) {
                if (this._level != null) {
                    if (this._level == null) {
                        var15 = null;
                    } else {
                        var15 = this._level.map;
                    }
                    if (var15 != null) {
                        if (this._level == null) {
                            var81 = null;
                        } else {
                            var81 = this._level.map;
                        }
                        var85 = this.cx;
                        var88 = this.cy + 1;
                        if (var85 < 0 || var85 >= var81.wid || var88 < 0 || var88 >= var81.hei || var81.collisions[var85 + var88 * var81.wid] & 1 != 0) {
                            var102 = this.yr;
                            if (this._level == null) {
                                var19 = null;
                            } else {
                                var19 = this._level.map;
                            }
                            var108 = this.cx;
                            var110 = this.cy;
                            var7 = this.xr;
                            var7 = var19.getGroundYr(var108, var110, var7, this.yr);
                            if (var102 >= var7) {
                                var115 = this.dy;
                                if (var115 != 0.0) {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var124 = null;
                                        } else {
                                            var124 = this._level.map;
                                        }
                                        var128 = this.cx;
                                        var130 = this.cy;
                                        var26 = var128 >= 0 && var128 < var124.wid && var130 >= 0 && var130 < var124.hei && var124.collisions[var128 + var130 * var124.wid] & 512 != 0;
                                    } else {
                                        var26 = false;
                                    }
                                } else {
                                    var26 = true;
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var124 = null;
                                    } else {
                                        var124 = this._level.map;
                                    }
                                    var128 = this.cx;
                                    var130 = this.cy;
                                    var26 = var128 >= 0 && var128 < var124.wid && var130 >= 0 && var130 < var124.hei && var124.collisions[var128 + var130 * var124.wid] & 512 != 0;
                                } else {
                                    var26 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var124 = null;
                                } else {
                                    var124 = this._level.map;
                                }
                                var128 = this.cx;
                                var130 = this.cy;
                                var26 = var128 >= 0 && var128 < var124.wid && var130 >= 0 && var130 < var124.hei && var124.collisions[var128 + var130 * var124.wid] & 512 != 0;
                            } else {
                                var26 = false;
                            }
                        }
                    } else {
                        var26 = false;
                    }
                } else {
                    var26 = false;
                }
                var148 = var26 || this.cd.fastCheck.exists(1562378240);
            } else {
                var148 = false;
            }
        } else {
            if (this._level != null) {
                if (this._level == null) {
                    var15 = null;
                } else {
                    var15 = this._level.map;
                }
                if (var15 != null) {
                    if (this._level == null) {
                        var81 = null;
                    } else {
                        var81 = this._level.map;
                    }
                    var85 = this.cx;
                    var88 = this.cy + 1;
                    if (var85 < 0 || var85 >= var81.wid || var88 < 0 || var88 >= var81.hei || var81.collisions[var85 + var88 * var81.wid] & 1 != 0) {
                        var102 = this.yr;
                        if (this._level == null) {
                            var19 = null;
                        } else {
                            var19 = this._level.map;
                        }
                        var108 = this.cx;
                        var110 = this.cy;
                        var7 = this.xr;
                        var7 = var19.getGroundYr(var108, var110, var7, this.yr);
                        if (var102 >= var7) {
                            var115 = this.dy;
                            if (var115 != 0.0) {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var124 = null;
                                    } else {
                                        var124 = this._level.map;
                                    }
                                    var128 = this.cx;
                                    var130 = this.cy;
                                    var26 = var128 >= 0 && var128 < var124.wid && var130 >= 0 && var130 < var124.hei && var124.collisions[var128 + var130 * var124.wid] & 512 != 0;
                                } else {
                                    var26 = false;
                                }
                            } else {
                                var26 = true;
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var124 = null;
                                } else {
                                    var124 = this._level.map;
                                }
                                var128 = this.cx;
                                var130 = this.cy;
                                var26 = var128 >= 0 && var128 < var124.wid && var130 >= 0 && var130 < var124.hei && var124.collisions[var128 + var130 * var124.wid] & 512 != 0;
                            } else {
                                var26 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var124 = null;
                            } else {
                                var124 = this._level.map;
                            }
                            var128 = this.cx;
                            var130 = this.cy;
                            var26 = var128 >= 0 && var128 < var124.wid && var130 >= 0 && var130 < var124.hei && var124.collisions[var128 + var130 * var124.wid] & 512 != 0;
                        } else {
                            var26 = false;
                        }
                    }
                } else {
                    var26 = false;
                }
            } else {
                var26 = false;
            }
            var148 = var26 || this.cd.fastCheck.exists(1562378240);
        }
        if (var148) {
            controller2 = this.controller;
            var152 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        } else {
            return false;
        }
        var movementSticks: Array<Int> = controller2.getMovementSticks(null);
        var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent3: tool.Controller = controller2.parent;
            var var169: Int = parent3.get_bindings().primary[11];
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var169 >= 0) {
                var178 = hxd.Key.isDown(var169);
            } else {
                var178 = false;
            }
            if (!var178) {
                var182 = parent3.get_bindings().secondary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var182 >= 0) {
                    var192 = hxd.Key.isDown(var182);
                } else {
                    var192 = false;
                }
            } else {
                var192 = true;
            }
            if (!var192) {
                var196 = parent3.get_bindings().third[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var196 >= 0) {
                    var44 = hxd.Key.isDown(var196);
                } else {
                    var44 = false;
                }
            } else {
                var44 = true;
            }
            if (!(!var44 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                var166 = -1.0 * var152;
            } else {
                parent2 = controller2.parent;
                var235 = parent2.get_bindings().primary[13];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var235 >= 0) {
                    var245 = hxd.Key.isDown(var235);
                } else {
                    var245 = false;
                }
                if (!var245) {
                    var249 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var249 >= 0) {
                        var47 = hxd.Key.isDown(var249);
                    } else {
                        var47 = false;
                    }
                } else {
                    var47 = true;
                }
                if (!var47) {
                    var261 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var261 >= 0) {
                        var49 = hxd.Key.isDown(var261);
                    } else {
                        var49 = false;
                    }
                } else {
                    var49 = true;
                }
                if (!(!var49 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var166 = 1.0 * var152;
                } else {
                    if (controller2.parent.gc == null) {
                        var166 = 0.0;
                    } else {
                        var299 = 0.0;
                        for (var303 in movementSticks) {
                            parentGc = controller2.parent.gc;
                            if (leftDeadZone2 == null) {
                                var309 = -1.0;
                            } else {
                                var310 = cast(leftDeadZone2, Float);
                                var309 = (var310 < 0.0 ? 0.0 : (var310 > 1.0 ? 1.0 : var310));
                            }
                            if (parentGc.device != null) {
                                var313 = GamePad.MAPPING[var303];
                                if (var313 > -1 && var313 < parentGc.device.values.length) {
                                    var322 = parentGc.device.values[var313];
                                } else {
                                    var322 = 0.0;
                                }
                                if (var309 < 0.0) {
                                    var327 = parentGc.deadZone;
                                } else {
                                    var327 = var309;
                                }
                                var328 = (-var327 < var322 && var322 < var327 ? 0.0 : var322);
                            } else {
                                var328 = 0.0;
                            }
                            var299 += var328;
                        }
                        var166 = var299 * var152;
                    }
                }
            }
        } else {
            var166 = 0.0;
        }
        if (!(var166 < 0.0)) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var339: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = controller3.leftDeadZone;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent4 = controller3.parent;
                var360 = parent4.get_bindings().primary[11];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var360 >= 0) {
                    var370 = hxd.Key.isDown(var360);
                } else {
                    var370 = false;
                }
                if (!var370) {
                    var374 = parent4.get_bindings().secondary[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var374 >= 0) {
                        var384 = hxd.Key.isDown(var374);
                    } else {
                        var384 = false;
                    }
                } else {
                    var384 = true;
                }
                if (!var384) {
                    var388 = parent4.get_bindings().third[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var388 >= 0) {
                        var398 = hxd.Key.isDown(var388);
                    } else {
                        var398 = false;
                    }
                } else {
                    var398 = true;
                }
                if (!(!var398 && !parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11])) || parent4.padIsDown(parent4.get_bindings().padC[11])) {
                    var356 = -1.0 * var339;
                } else {
                    parent5 = controller3.parent;
                    var430 = parent5.get_bindings().primary[13];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var430 >= 0) {
                        var440 = hxd.Key.isDown(var430);
                    } else {
                        var440 = false;
                    }
                    if (!var440) {
                        var444 = parent5.get_bindings().secondary[13];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var444 >= 0) {
                            var453 = hxd.Key.isDown(var444);
                        } else {
                            var453 = false;
                        }
                    } else {
                        var453 = true;
                    }
                    if (!var453) {
                        var457 = parent5.get_bindings().third[13];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var457 >= 0) {
                            var467 = hxd.Key.isDown(var457);
                        } else {
                            var467 = false;
                        }
                    } else {
                        var467 = true;
                    }
                    if (!(!var467 && !parent5.padIsDown(parent5.get_bindings().padA[13]) && !parent5.padIsDown(parent5.get_bindings().padB[13])) || parent5.padIsDown(parent5.get_bindings().padC[13])) {
                        var356 = 1.0 * var339;
                    } else {
                        if (controller3.parent.gc == null) {
                            var356 = 0.0;
                        } else {
                            var498 = 0.0;
                            for (var502 in movementSticks2) {
                                parentGc2 = controller3.parent.gc;
                                if (leftDeadZone3 == null) {
                                    var509 = -1.0;
                                } else {
                                    var510 = cast(leftDeadZone3, Float);
                                    var509 = (var510 < 0.0 ? 0.0 : (var510 > 1.0 ? 1.0 : var510));
                                }
                                if (parentGc2.device != null) {
                                    var517 = GamePad.MAPPING[var502];
                                    if (var517 > -1 && var517 < parentGc2.device.values.length) {
                                        var527 = parentGc2.device.values[var517];
                                    } else {
                                        var527 = 0.0;
                                    }
                                    if (var509 < 0.0) {
                                        var532 = parentGc2.deadZone;
                                    } else {
                                        var532 = var509;
                                    }
                                    var534 = (-var532 < var527 && var527 < var532 ? 0.0 : var527);
                                } else {
                                    var534 = 0.0;
                                }
                                var498 += var534;
                            }
                            var356 = var498 * var339;
                        }
                    }
                }
            } else {
                var356 = 0.0;
            }
            var540 = var356 > 0.0;
        } else {
            var540 = true;
        }
        if (!var540) {
            return this._level.game.hasCinematic();
        }
        return true;
    }, true, null);
        }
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
        this.spr.get_anim().registerStateAnim("climbIdleA", 1, null, () -> (this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) && this.climbPhase, true, null);
        this.spr.get_anim().registerStateAnim("climbIdleB", 1, null, () -> (this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) && !this.climbPhase, true, null);
        this.spr.get_anim().registerStateAnim("headPopLoop", 1, null, function(): Bool {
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
        return var18 && (pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<Dynamic>).length > 0;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("richterMode_tackle_loop", "crouch", "endDashCrouch", null, null, null);
        this.spr.get_anim().registerTransition("richterMode_tackle_loop", "idle", "endDashCrouch", null, null, null);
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
            var40 = ["idle", id];
            var347 = 1.5;
            if (var347 == null) {
                var347 = 1.0;
            }
            var var352_src = ["castA"];
            for (var352 in var352_src) {
                for (var357 in var40) {
                    anim2.registerTransition(var352, var357, "castAIdle", var347, false, null);
                }
            }
            anim3 = this.spr.get_anim();
            var377 = ["idle", id];
            var379 = 1.5;
            if (var379 == null) {
                var379 = 1.0;
            }
            var var385_src = ["land"];
            for (var385 in var385_src) {
                for (var391 in var377) {
                    anim3.registerTransition(var385, var391, "rise", var379, false, null);
                }
            }
            anim4 = this.spr.get_anim();
            var412 = ["idle", id];
            var414 = 1.5;
            if (var414 == null) {
                var414 = 1.0;
            }
            var var420_src = ["crouch"];
            for (var420 in var420_src) {
                for (var426 in var412) {
                    anim4.registerTransition(var420, var426, "rise", var414, false, null);
                }
            }
            anim5 = this.spr.get_anim();
            var447 = ["idle", id];
            var449 = 1.25;
            if (var449 == null) {
                var449 = 1.0;
            }
            var var455_src = ["endClimb"];
            for (var455 in var455_src) {
                for (var461 in var447) {
                    anim5.registerTransition(var455, var461, "rise", var449, false, null);
                }
            }
            this.spr.get_anim().registerTransition("dash", id, "endDashRun", null, null, null);
            this.spr.get_anim().registerTransition(id, "jumpDown", "jumpTransition", null, null, null);
            this.spr.get_anim().registerTransition(id, "idle", "runIdle", 1.25, null, () -> this.runFrames >= 15.0);
            this.spr.get_anim().registerTransition("idle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("runIdle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("rollEnd", id, "rollRun", 0.75, null, null);
            anim6 = this.spr.get_anim();
            var525 = ["idle", id];
            var528 = cast 2;
            if (var528 == null) {
                var528 = 1.0;
            }
            var var534_src = ["blockDashShield"];
            for (var534 in var534_src) {
                for (var540 in var525) {
                    anim6.registerTransition(var534, var540, "blockEndDashShield", var528, false, null);
                }
            }
            anim7 = this.spr.get_anim();
            var561 = ["idle", id];
            var564 = cast 2;
            if (var564 == null) {
                var564 = 1.0;
            }
            var var570_src = ["atkPunchA"];
            for (var570 in var570_src) {
                for (var576 in var561) {
                    anim7.registerTransition(var570, var576, "fightIdle", var564, false, null);
                }
            }
            anim8 = this.spr.get_anim();
            var597 = ["idle", id];
            var600 = cast 2;
            if (var600 == null) {
                var600 = 1.0;
            }
            var var606_src = ["atkPunchB"];
            for (var606 in var606_src) {
                for (var612 in var597) {
                    anim8.registerTransition(var606, var612, "fightIdle", var600, false, null);
                }
            }
            anim9 = this.spr.get_anim();
            var633 = ["idle", id];
            var636 = cast 2;
            if (var636 == null) {
                var636 = 1.0;
            }
            var var642_src = ["atkPunchC"];
            for (var642 in var642_src) {
                for (var648 in var633) {
                    anim9.registerTransition(var642, var648, "fightIdle", var636, false, null);
                }
            }
            anim10 = this.spr.get_anim();
            var669 = ["idle", id];
            var672 = cast 2;
            if (var672 == null) {
                var672 = 1.0;
            }
            var var678_src = ["comboKickA"];
            for (var678 in var678_src) {
                for (var684 in var669) {
                    anim10.registerTransition(var678, var684, "fightIdle", var672, false, null);
                }
            }
            anim11 = this.spr.get_anim();
            var705 = ["idle", id];
            var708 = cast 2;
            if (var708 == null) {
                var708 = 1.0;
            }
            var var714_src = ["comboKickB"];
            for (var714 in var714_src) {
                for (var720 in var705) {
                    anim11.registerTransition(var714, var720, "fightIdle", var708, false, null);
                }
            }
            anim12 = this.spr.get_anim();
            var741 = ["idle", id];
            var744 = cast 2;
            if (var744 == null) {
                var744 = 1.0;
            }
            var var750_src = ["comboKickC"];
            for (var750 in var750_src) {
                for (var756 in var741) {
                    anim12.registerTransition(var750, var756, "fightIdle", var744, false, null);
                }
            }
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = null;
    }

    public override function onLevelChanged(oldLevel: pr.Level): Void {
        super.onLevelChanged(null);
        var var5: Null<Bool> = false;
        if (var5 == null) {
            var5 = true;
        }
        super.setInfection(0.0, var5);
    }

    public override function preUpdate(): Void {
        var var3: LevelMap;
        var var27: LevelMap;
        var cx2: Int;
        var var29: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var52: LevelMap;
        var var54: Int;
        var var55: Int;
        super.preUpdate();
        if (this._level != null) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                if (this._level == null) {
                    var27 = null;
                } else {
                    var27 = this._level.map;
                }
                cx2 = this.cx;
                var29 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var27.wid || var29 < 0 || var29 >= var27.hei || var27.collisions[cx2 + var29 * var27.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var52 = null;
                            } else {
                                var52 = this._level.map;
                            }
                            var54 = this.cx;
                            var55 = this.cy;
                            var19 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                        } else {
                            var19 = false;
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
                        var19 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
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
        if (!var19 && !this.cd.fastCheck.exists(734003200)) {
            this.frameWalkSpd *= 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        var var2: LevelMap;
        var var14: Bool;
        var var8: LevelMap;
        super.fixedUpdate();
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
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
        } else {
            var14 = false;
        }
        if (var14 && this.dy >= 0.0 && this.yr < 0.5 && (this.ignoreGround == null || this.cy >= this.ignoreGround.untilY)) {
            this.cy--;
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            this.yr = var8.getGroundYr(this.cx, this.cy);
        }
    }

    public override function postUpdate(): Void {
        var cd3: tool.Cooldown;
        var var30: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var15: Bool;
        var var14: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var78: Bool;
        var var85: Float;
        super.postUpdate();
        var isRunning: Bool = super.isPlayingRunAnim();
        if (!isRunning) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1793064960);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        } else {
            if (!this.wasRunning) {
                cd3 = this.cd;
                var30 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(-1793064960);
                if (get3 == null || var30 >= get3.frames || !false) {
                    if (var30 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var30;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1793064960, var30);
                            cd3.fastCheck.set(-1793064960, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(-1793064960)) {
            var cd4: tool.Cooldown = this.cd;
            var var55: Float = 0.06 * this.cd.baseFps;
            if (cd4.fastCheck.exists(1577058304)) {
                var15 = true;
            } else {
                var14 = Math.ffloor(var55 * 1000.0);
                var14 /= 1000.0;
                get4 = cd4.fastCheck.get(1577058304);
                if (get4 == null || var14 >= get4.frames || !false) {
                    if (var14 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var14;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1577058304, var14);
                            cd4.fastCheck.set(1577058304, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
                var15 = false;
            }
            var78 = !var15;
        } else {
            var78 = false;
        }
        if (var78) {
            var get5: tool.Cooldown.CdInst = this.cd.fastCheck.get(-1793064960);
            if (get5 == null) {
                var85 = 0.0;
            } else {
                var85 = get5.frames;
            }
            var timeLeft: Float = var85 / this.cd.baseFps;
            this.createRichterOnionSkin(0.3, (timeLeft * 0.7 < 0.3 ? timeLeft * 0.7 : 0.3));
        }
        this.wasRunning = isRunning;
    }

    public function createRichterOnionSkin(alpha: Float = 0.3, sec: Float = 1.0): Void {
        var onionSkin: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, null, alpha, sec);
        onionSkin.blendMode = h2d.BlendMode.Alpha;
        onionSkin.ds = 0.0;
        var s: ColorMap = (cast this.spr.getShader(ColorMap) : ColorMap);
        if (s != null) {
            onionSkin.addAdditionnalShader(s);
        }
        onionSkin.addAdditionnalShader(new ColorBlend(0, 0.5));
    }

    public override function airControl(): Void {
    }

    public override function cliffGrab(): Void {
    }

    public override function canWallGrab(): Bool {
        return false;
    }

    public override function landStun(sec: Float, stun: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.setAffectS(0, 0.016666666666666666, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor(1.0 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(65011712);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(65011712, var20);
                    cd2.fastCheck.set(65011712, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function canJumpThroughUp(): Bool {
        return false;
    }

    public override function onTouchWall(wDir: Int): Void {
        var var8: LevelMap;
        var var40: Bool;
        var var44: LevelMap;
        if (this.affects[3].length > 0) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var var25: Int = this.cx + wDir;
            var var27: Int = this.cy - 1;
            var40 = !(var25 < 0 || var25 >= var8.wid || var27 < 0 || var27 >= var8.hei || var8.collisions[var25 + var27 * var8.wid] & 1 != 0);
        } else {
            var40 = false;
        }
        if (var40 && this.yr < 0.5) {
            this.cy--;
            if (this._level == null) {
                var44 = null;
            } else {
                var44 = this._level.map;
            }
            this.yr = var44.getGroundYr(this.cx + wDir, this.cy);
        }
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.dx = 0.0;
    }

    public override function onPickupLoot(loot: en.Loot): Void {
        var heartValue: Int;
        var var16: Int;
        var var11: Int;
        var var12: Int;
        var activesManager: tool.hero.activeSkills.RichterActiveSkillsManager = (cast this.activeSkillsManager : tool.hero.activeSkills.RichterActiveSkillsManager);
        if (activesManager != null && Std.is(loot, en.loot.Heart)) {
            if (activesManager.hearts < tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS) {
                heartValue = ((cast loot : en.loot.Heart).big ? 5 : 1);
                var16 = activesManager.hearts + heartValue;
                var11 = tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS;
                if (var16 < var11) {
                    var12 = var16;
                } else {
                    var12 = var11;
                }
                activesManager.set_hearts(var12);
            }
            this.hudSetHearts(activesManager.hearts, tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS);
        }
    }

    public override function isExplorersInstinctActive(): Bool {
        var lvl: pr.Level = pr.Game.ME.subLevels[0];
        return super.isExplorersInstinctActive() && lvl.map.id != "RichterCastle";
    }

    public override function onDie(): Void {
        var userUserStats: UserStats;
        var lastAtkDataSource: en.Mob;
        var userUserStats2: UserStats;
        var userUserStats3: UserStats;
        var userUserStats4: UserStats;
        var userUserStats5: UserStats;
        this.onHeroDie();
        this.onDieDone = true;
        tool.log.LogUtils.logInformation("Hero died", cast { fileName: "src/en/hero/Richter.hx", lineNumber: 237, className: "en.hero.Richter", methodName: "onDie" });
        if (this.lastAtkData != null) {
            if (this.lastAtkData.source != null && Std.is(this.lastAtkData.source, en.Mob)) {
                userUserStats = this._level.game.user.userStats;
                lastAtkDataSource = (cast this.lastAtkData.source : en.Mob);
                if (lastAtkDataSource._infos == null) {
                    lastAtkDataSource._infos = Data.mob.byId.get(lastAtkDataSource.type);
                }
                userUserStats.killedByMob(lastAtkDataSource._infos.id);
            } else {
                if (this.lastAtkData.source != null && Std.is(this.lastAtkData.source, en.LevelTrap)) {
                    if (this._level.isSecret) {
                        this._level.slm.fail();
                        userUserStats2 = this._level.game.user.userStats;
                        userUserStats2.deathByTrapCL++;
                    } else {
                        userUserStats3 = this._level.game.user.userStats;
                        userUserStats3.deathByTrap++;
                    }
                } else {
                    if (this.lastAtkData.dmgType == DamageType.Fall) {
                        userUserStats4 = this._level.game.user.userStats;
                        userUserStats4.deathByFatalFall++;
                    } else {
                        if (this._level.game.data.heroInfection >= super.getInfectionMax() && this.lastAtkData.dmgType == DamageType.Poison) {
                            userUserStats5 = this._level.game.user.userStats;
                            userUserStats5.deathByInfection++;
                        }
                    }
                }
            }
        }
        super.clearFocus();
        this.startDeathCine();
        HUD.ME.hide(null);
        this._level.game.killTwitchVotes(null);
        pr.ModEventManager.get_instance().heroDies();
        Audio.ME.playUIEvent(hxd.Res.load(super.get_infos().sounds.death).toSound(), null);
    }

    public override function startDeathCine(): Void {
        new RichterDeath(this, this.cd.fastCheck.exists(264241152));
    }

    public override function prepareSave(): Bool {
        return false;
    }

    public function hudSetHearts(value: Int, max: Int, animated: Bool = true): Void {
        HUD.ME.heartCounter.setCount(value, (value < max ? 16777215 : 16567808), animated);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.hero.Richter.__eclids;
    }

    public override function getCLID(): Int {
        return en.hero.Richter.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.wasRunning = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
