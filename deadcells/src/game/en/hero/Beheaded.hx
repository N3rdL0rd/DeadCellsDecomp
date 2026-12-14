// This file has been completely decompiled.
package en.hero;

import level.LevelMap;
import libs.RandDeck;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Cooldown.Weapon;
import en.Active;
class Beheaded extends en.Hero {
    public static var __eclids: Array<Int> = [65095, 60929, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.hero.Beheaded);

    public var debuffedFlyingSwords: Array<en.pet.FlyingSword>;

    public function new(game: pr.Game) {
        this.debuffedFlyingSwords = ([] : Array<en.pet.FlyingSword>);
        super(game, "Beheaded");
        this.weaponsManager = new tool.hero.weap.BeheadedWeaponsManager(this);
        this.mainSkillsManager = new tool.hero.mainSkills.BeheadedMainSkillsManager(this, game);
        this.activeSkillsManager = new tool.hero.activeSkills.BeheadedActiveSkillsManager(this);
    }

    public static function create(game: pr.Game): en.hero.Beheaded {
        var e: en.hero.Beheaded = new en.hero.Beheaded(game);
        e.init();
        return e;
    }

    public override function wakeup(lvl: pr.Level, cx: Int, cy: Int): Void {
        var var9: User;
        super.wakeup(lvl, cx, cy);
        if (this._level == null) {
            var9 = null;
        } else {
            var9 = this._level.game.user;
        }
        var9.userSignals.itemUnlocked.add(this.onUnlockItem, null, null, null);
    }

    public override function onUnlockItem(kind: String): Void {
        super.onUnlockItem(kind);
        if (kind != "BlackHoleGreen" && tool.HeadCheckHelper.checkItemsUnlockedHeads(null)) {
            this._level.game.log.head("BlackHoleGreen");
        }
    }

    public override function createHead(): tool.HeroHead {
        return new tool.heroHeads.BeheadedHead();
    }

    public override function init(): Void {
        this.runAnims = ["run", "runB", "runDance", "runInjured", "runBInjured"].copy();
        super.init();
    }

    public function getRunAnimId(): String {
        if (!this.cd.fastCheck.exists(1560281088) && !this.cd.fastCheck.exists(826277888)) {
            if (super.getLifeRatio() <= 0.33) {
                return (super.hasAnySpeedBuff() ? "runBInjured" : "runInjured");
            }
            return (super.hasAnySpeedBuff() ? "runB" : "run");
        }
        return "runDance";
    }

    public override function initAnims(): Void {
        var anim2: AnimManager;
        var var35: Array<String>;
        var var352: Null<Float>;
        var anim3: AnimManager;
        var var382: Array<String>;
        var var384: Null<Float>;
        var anim4: AnimManager;
        var var417: Array<String>;
        var var419: Null<Float>;
        var anim5: AnimManager;
        var var452: Array<String>;
        var var454: Null<Float>;
        var anim6: AnimManager;
        var var530: Array<String>;
        var var533: Null<Float>;
        var anim7: AnimManager;
        var var566: Array<String>;
        var var569: Null<Float>;
        var anim8: AnimManager;
        var var602: Array<String>;
        var var605: Null<Float>;
        var anim9: AnimManager;
        var var638: Array<String>;
        var var641: Null<Float>;
        var anim10: AnimManager;
        var var674: Array<String>;
        var var677: Null<Float>;
        var anim11: AnimManager;
        var var710: Array<String>;
        var var713: Null<Float>;
        var anim12: AnimManager;
        var var746: Array<String>;
        var var749: Null<Float>;
        super.initAnims();
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/" + super.getSkinInfo().model + "_tracks.json"));
        var defaultAnimGroup: String = "idle";
        var spriteLib: SpriteLib = Assets.getHeroLib(super.getSkinInfo());
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(defaultAnimGroup);
        super.initSprite(spriteLib, defaultAnimGroup, 0.5, 0.5, Const.DP_ROOM_MAIN_HERO, true, null, normalTexture);
        this.spr.blendMode = h2d.BlendMode.None;
        this.spr.get_anim().registerStateAnim("atkSpin", 16, null, () -> this.affects[62].length > 0, true, null);
        this.spr.get_anim().registerStateAnim("rollEnd", 15, 0.6, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("dash", 13, null, function(): Bool {
        var var13: Array<Dynamic>;
        if (this.affects[3].length > 0) {
            var13 = this.affects[61];
        } else {
            return false;
        }
        return var13.length > 0;
    }, true, null);
        this.spr.get_anim().registerStateAnim("rolling", 12, null, () -> this.affects[3].length > 0, true, null);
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
        var var6: Float;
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
        var anim6: Int;
        var var527: Float;
        var var532: Float;
        var var534: Float;
        var var540: Bool;
        var runAnimId: String = this.getRunAnimId();
        if (id == runAnimId) {
            var dx2: Float = this.dx;
            var6 = (dx2 < 0.0 ? -dx2 : dx2);
        } else {
            return false;
        }
        var var7: Float = this.runSpd * 0.25;
        if (!(var6 >= var7)) {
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
                                    anim6 = GamePad.MAPPING[var502];
                                    if (anim6 > -1 && anim6 < parentGc2.device.values.length) {
                                        var527 = parentGc2.device.values[anim6];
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
            var352 = 1.5;
            if (var352 == null) {
                var352 = 1.0;
            }
            var var357_src = ["castA"];
            for (var357 in var357_src) {
                for (var362 in var35) {
                    anim2.registerTransition(var357, var362, "castAIdle", var352, false, null);
                }
            }
            anim3 = this.spr.get_anim();
            var382 = ["idle", id];
            var384 = 1.5;
            if (var384 == null) {
                var384 = 1.0;
            }
            var var390_src = ["land"];
            for (var390 in var390_src) {
                for (var396 in var382) {
                    anim3.registerTransition(var390, var396, "rise", var384, false, null);
                }
            }
            anim4 = this.spr.get_anim();
            var417 = ["idle", id];
            var419 = 1.5;
            if (var419 == null) {
                var419 = 1.0;
            }
            var var425_src = ["crouch"];
            for (var425 in var425_src) {
                for (var431 in var417) {
                    anim4.registerTransition(var425, var431, "rise", var419, false, null);
                }
            }
            anim5 = this.spr.get_anim();
            var452 = ["idle", id];
            var454 = 1.25;
            if (var454 == null) {
                var454 = 1.0;
            }
            var var460_src = ["endClimb"];
            for (var460 in var460_src) {
                for (var466 in var452) {
                    anim5.registerTransition(var460, var466, "rise", var454, false, null);
                }
            }
            this.spr.get_anim().registerTransition("dash", id, "endDashRun", null, null, null);
            this.spr.get_anim().registerTransition(id, "jumpDown", "jumpTransition", null, null, null);
            this.spr.get_anim().registerTransition(id, "idle", "runIdle", 1.25, null, () -> this.runFrames >= 15.0);
            this.spr.get_anim().registerTransition("idle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("runIdle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("rollEnd", id, "rollRun", 0.75, null, null);
            anim6 = this.spr.get_anim();
            var530 = ["idle", id];
            var533 = cast 2;
            if (var533 == null) {
                var533 = 1.0;
            }
            var var539_src = ["blockDashShield"];
            for (var539 in var539_src) {
                for (var545 in var530) {
                    anim6.registerTransition(var539, var545, "blockEndDashShield", var533, false, null);
                }
            }
            anim7 = this.spr.get_anim();
            var566 = ["idle", id];
            var569 = cast 2;
            if (var569 == null) {
                var569 = 1.0;
            }
            var var575_src = ["atkPunchA"];
            for (var575 in var575_src) {
                for (var581 in var566) {
                    anim7.registerTransition(var575, var581, "fightIdle", var569, false, null);
                }
            }
            anim8 = this.spr.get_anim();
            var602 = ["idle", id];
            var605 = cast 2;
            if (var605 == null) {
                var605 = 1.0;
            }
            var var611_src = ["atkPunchB"];
            for (var611 in var611_src) {
                for (var617 in var602) {
                    anim8.registerTransition(var611, var617, "fightIdle", var605, false, null);
                }
            }
            anim9 = this.spr.get_anim();
            var638 = ["idle", id];
            var641 = cast 2;
            if (var641 == null) {
                var641 = 1.0;
            }
            var var647_src = ["atkPunchC"];
            for (var647 in var647_src) {
                for (var653 in var638) {
                    anim9.registerTransition(var647, var653, "fightIdle", var641, false, null);
                }
            }
            anim10 = this.spr.get_anim();
            var674 = ["idle", id];
            var677 = cast 2;
            if (var677 == null) {
                var677 = 1.0;
            }
            var var683_src = ["comboKickA"];
            for (var683 in var683_src) {
                for (var689 in var674) {
                    anim10.registerTransition(var683, var689, "fightIdle", var677, false, null);
                }
            }
            anim11 = this.spr.get_anim();
            var710 = ["idle", id];
            var713 = cast 2;
            if (var713 == null) {
                var713 = 1.0;
            }
            var var719_src = ["comboKickB"];
            for (var719 in var719_src) {
                for (var725 in var710) {
                    anim11.registerTransition(var719, var725, "fightIdle", var713, false, null);
                }
            }
            anim12 = this.spr.get_anim();
            var746 = ["idle", id];
            var749 = cast 2;
            if (var749 == null) {
                var749 = 1.0;
            }
            var var755_src = ["comboKickC"];
            for (var755 in var755_src) {
                for (var761 in var746) {
                    anim12.registerTransition(var755, var761, "fightIdle", var749, false, null);
                }
            }
        }
    }

    public override function initSpeechDeck(): Void {
        if (super.hasSkin("king", null)) {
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
        } else {
            this.speechSfxDeck = null;
        }
        super.initSpeechDeck();
    }

    public override function removeTemporaryItems(): Void {
        super.removeTemporaryItems();
        var debuffedFlyingSwords2: Array<en.pet.FlyingSword> = cast this.debuffedFlyingSwords;
        debuffedFlyingSwords2.splice(0, debuffedFlyingSwords2.length);
        if (this.inventory.hasItem("NotFlyingSword")) {
            var var21: Array<en.pet.FlyingSword> = ([] : Array<en.pet.FlyingSword>);
            for (var17 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43084) : Array<en.pet.FlyingSword>)) {
                if (var17.parent == this && var17.life > 0 && !var17.destroyed && var17.cd != null && var17.cd.fastCheck.exists(230686720)) {
                    var21.push(var17);
                }
            }
            this.debuffedFlyingSwords = var21;
            for (flyingSword in this.debuffedFlyingSwords) {
                flyingSword.removeOverrideWeapon(false);
            }
        }
    }

    public override function reapplyTemporaryItems(): Void {
        super.reapplyTemporaryItems();
        for (flyingSword in this.debuffedFlyingSwords) {
            if (flyingSword.life > 0 && !flyingSword.destroyed && this.inventory.getByPermanentId(flyingSword.item.permanentId) != null) {
                flyingSword.overrideEquipedWeapon(false);
            }
        }
        this.debuffedFlyingSwords = ([] : Array<en.pet.FlyingSword>);
    }

    public override function hasWeaponEquipped(id: String): Bool {
        var item: tool.InventItem;
        var itemKind: tool.InventItemKind;
        var var11: String = "";
        var var13: Bool;
        var notFlyingSwordWeapon: tool.Cooldown.Weapon = this.weaponsManager.findInMain(tool.weap.NotFlyingSword);
        if (notFlyingSwordWeapon != null) {
            var notFlyingSword: tool.weap.NotFlyingSword = (cast notFlyingSwordWeapon : tool.weap.NotFlyingSword);
            if (notFlyingSword != null && notFlyingSword.swordPet != null) {
                item = notFlyingSword.swordPet.getStoredWeaponItem();
                if (item != null) {
                    itemKind = item.kind;
                    switch (itemKind) {
                        case Weapon(enumParam28):
                            var11 = enumParam28;
                        case Active(enumParam29):
                            var11 = enumParam29;
                        case Talisman(enumParam30):
                            var11 = enumParam30;
                        case BagItem(enumParam31):
                            var11 = enumParam31;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam32):
                            var11 = enumParam32;
                        case PreciousLoot(enumParam33):
                            var11 = enumParam33;
                        case Meta(enumParam34):
                            var11 = enumParam34;
                        case Perk(enumParam35):
                            var11 = enumParam35;
                        case Skin(enumParam36):
                            var11 = enumParam36;
                        case Head(enumParam37):
                            var11 = enumParam37;
                        case Aspect(enumParam38):
                            var11 = enumParam38;
                        case BossRushStatueUnlock(enumParam39):
                            var11 = enumParam39;
                    }
                    var13 = var11 == id;
                } else {
                    var13 = false;
                }
                if (var13) {
                    return true;
                }
            }
        }
        return super.hasWeaponEquipped(id);
    }

    public override function moveControlled(): Bool {
        if (!super.moveControlled()) {
            return this.cd.fastCheck.exists(1241513984);
        }
        return true;
    }

    public override function globalShieldFx(): Void {
        var activeSkillsManager2: tool.hero.HeroActiveSkillsManager = this.activeSkillsManager;
        if (activeSkillsManager2.hero._level == null || activeSkillsManager2.hero._level.getRunningPowers(pow.BubbleShieldPower, activeSkillsManager2.hero, null, cast activeSkillsManager2.__atkRunningPowers).length <= 0) {
            super.globalShieldFx();
        }
    }

    public override function postUpdate(): Void {
        var var3: Float;
        var var64: Float;
        var var6: Bool;
        var var12: Bool;
        var var5: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var84: Bool;
        var var102: Float;
        var var111: Float;
        var var147: Float;
        var var159: Float;
        var var167: Float;
        var var171: Float;
        var var27: Float;
        var var40: LevelMap;
        var var197: LevelMap;
        var cx2: Int;
        var var202: Int;
        var yr2: Float;
        var var42: LevelMap;
        var groundYr: Float;
        var var246: Bool;
        var var228: LevelMap;
        var var230: Int;
        var var231: Int;
        var var248: Float;
        var var51: Bool;
        var spdComboKills3: Float;
        var props3: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; };
        var var268: Float;
        var var276: Float;
        var var286: Float;
        var var324: Float;
        var var326: Float;
        var var336: Float;
        var var342: Float;
        var var351: Float;
        var var355: Float;
        var var359: Float;
        var var382: Null<Int>;
        var speedComboRun2: Float;
        var spdComboKills2: Float;
        var props4: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; };
        var var387: Float;
        var var395: Float;
        var var405: Float;
        var var406: Float;
        var var415: Float;
        var var468: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var500: Float;
        var var518: Float;
        var var527: Float;
        var var580: Bool;
        var var585: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var605: Bool;
        super.postUpdate();
        if (super.hasAnySpeedBuff() && !super.isChargingSkill()) {
            var3 = this.dx + this.bdx;
            if (!((var3 < 0.0 ? -var3 : var3) >= 0.1)) {
                var64 = this.dy + this.bdy;
                var6 = (var64 < 0.0 ? -var64 : var64) >= 0.1;
            } else {
                var6 = true;
            }
        } else {
            var6 = false;
        }
        if (var6) {
            var cd2: tool.Cooldown = this.cd;
            var3 = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1577058304)) {
                var12 = true;
            } else {
                var5 = Math.ffloor(var3 * 1000.0);
                var5 /= 1000.0;
                get2 = cd2.fastCheck.get(1577058304);
                if (get2 == null || var5 >= get2.frames || !false) {
                    if (var5 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var5;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1577058304, var5);
                            cd2.fastCheck.set(1577058304, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            var84 = !var12;
        } else {
            var84 = false;
        }
        if (var84) {
            var speedComboRun3: Float = this.speedComboRun;
            var5 = this.spdComboKills;
            var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = super.get_infos().props;
            if (var5 >= props2.speedComboMaxMobs) {
                var5 = 1.0;
            } else {
                var5 = (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
            }
            var3 = 1.0 + speedComboRun3 * var5;
            if (this.affects[116].length > 0) {
                var102 = super.getHighestAffectValue(116);
            } else {
                var102 = 0.0;
            }
            var3 += var102;
            if (this.affects[72].length > 0) {
                var111 = this.runSpeedOnTrap;
            } else {
                var111 = 0.0;
            }
            var3 += var111;
            var3 += (this.affects[69].length > 0 ? 0.4 : 0.0);
            var3 += (this.affects[71].length > 0 ? 0.2 : 0.0);
            var3 += (this.affects[70].length > 0 ? 0.2 : 0.0);
            var3 += this.activeSkillsManager.getRunSpeedMul();
            var5 = this.speedComboRun;
            if (var3 >= 1.0 + var5) {
                var3 = pr.Game.ME.ftime % 30.0 / 30.0;
                var147 = 16380422 >>> 16;
                var5 = var147 + ((16405765 >>> 16) - var147) * var3;
                var159 = 16380422 >>> 8 & 255;
                var167 = var159 + ((16405765 >>> 8 & 255) - var159) * var3;
                var171 = 16380422 & 255;
                var27 = var171 + ((16405765 & 255) - var171) * var3;
                tool.OnionSkin.fromEntity(this, null, Std.int((var5 > 0.0 ? var5 + 0.5 : (var5 < 0.0 ? var5 - 0.5 : 0.0))) << 16 | Std.int((var167 > 0.0 ? var167 + 0.5 : (var167 < 0.0 ? var167 - 0.5 : 0.0))) << 8 | Std.int((var27 > 0.0 ? var27 + 0.5 : (var27 < 0.0 ? var27 - 0.5 : 0.0))), 0.25);
                if (this._level != null) {
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    if (var40 != null) {
                        if (this._level == null) {
                            var197 = null;
                        } else {
                            var197 = this._level.map;
                        }
                        cx2 = this.cx;
                        var202 = this.cy + 1;
                        if (cx2 < 0 || cx2 >= var197.wid || var202 < 0 || var202 >= var197.hei || var197.collisions[cx2 + var202 * var197.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var42 = null;
                            } else {
                                var42 = this._level.map;
                            }
                            groundYr = var42.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= groundYr && this.dy == 0.0) {
                                var246 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var228 = null;
                                    } else {
                                        var228 = this._level.map;
                                    }
                                    var230 = this.cx;
                                    var231 = this.cy;
                                    var246 = var230 >= 0 && var230 < var228.wid && var231 >= 0 && var231 < var228.hei && var228.collisions[var230 + var231 * var228.wid] & 512 != 0;
                                } else {
                                    var246 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var228 = null;
                                } else {
                                    var228 = this._level.map;
                                }
                                var230 = this.cx;
                                var231 = this.cy;
                                var246 = var230 >= 0 && var230 < var228.wid && var231 >= 0 && var231 < var228.hei && var228.collisions[var230 + var231 * var228.wid] & 512 != 0;
                            } else {
                                var246 = false;
                            }
                        }
                    } else {
                        var246 = false;
                    }
                } else {
                    var246 = false;
                }
                if (var246) {
                    var248 = this.dx + this.bdx;
                    var51 = (var248 < 0.0 ? -var248 : var248) >= 0.1;
                } else {
                    var51 = false;
                }
                if (var51) {
                    this._level.fx.groundSparks(this, 16477444, 3);
                }
            } else {
                tool.OnionSkin.fromEntity(this, null, 2665431, 0.15);
                var5 = this.speedComboRun;
                spdComboKills3 = this.spdComboKills;
                props3 = super.get_infos().props;
                if (spdComboKills3 >= props3.speedComboMaxMobs) {
                    var268 = 1.0;
                } else {
                    var268 = (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
                }
                var5 *= var268;
                var276 = 1.0 + var5;
                if (this.affects[116].length > 0) {
                    var5 = super.getHighestAffectValue(116);
                } else {
                    var5 = 0.0;
                }
                var286 = var276 + var5;
                if (this.affects[72].length > 0) {
                    var5 = this.runSpeedOnTrap;
                } else {
                    var5 = 0.0;
                }
                var324 = var286 + var5 + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul();
                var326 = var324 / (1.0 + this.speedComboRun);
                var5 = 13643567 >>> 16;
                var336 = var5 + ((7165407 >>> 16) - var5) * var326;
                var342 = 13643567 >>> 8 & 255;
                var351 = var342 + ((7165407 >>> 8 & 255) - var342) * var326;
                var355 = 13643567 & 255;
                var359 = var355 + ((7165407 & 255) - var355) * var326;
                var382 = Std.int((var336 > 0.0 ? var336 + 0.5 : (var336 < 0.0 ? var336 - 0.5 : 0.0))) << 16 | Std.int((var351 > 0.0 ? var351 + 0.5 : (var351 < 0.0 ? var351 - 0.5 : 0.0))) << 8 | Std.int((var359 > 0.0 ? var359 + 0.5 : (var359 < 0.0 ? var359 - 0.5 : 0.0)));
                speedComboRun2 = this.speedComboRun;
                spdComboKills2 = this.spdComboKills;
                props4 = super.get_infos().props;
                if (spdComboKills2 >= props4.speedComboMaxMobs) {
                    var387 = 1.0;
                } else {
                    var387 = (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
                }
                var395 = 1.0 + speedComboRun2 * var387;
                if (this.affects[116].length > 0) {
                    var405 = super.getHighestAffectValue(116);
                } else {
                    var405 = 0.0;
                }
                var406 = var395 + var405;
                if (this.affects[72].length > 0) {
                    var415 = this.runSpeedOnTrap;
                } else {
                    var415 = 0.0;
                }
                tool.OnionSkin.fromEntity(this, null, var382, 0.05 + 0.15 * (var406 + var415 + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul()) / (1.0 + this.speedComboRun));
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var464: Float = 0.06 * this.cd.baseFps;
        if (cd3.fastCheck.exists(1577058304)) {
            var468 = true;
        } else {
            var var473: Float = Math.ffloor(var464 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1577058304);
            if (get3 == null || var473 >= get3.frames || !false) {
                if (var473 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var473;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1577058304, var473);
                        cd3.fastCheck.set(1577058304, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var468 = false;
        }
        if (!var468 && super.hasAnySpeedBuff()) {
            var speedComboRun4: Float = this.speedComboRun;
            var spdComboKills4: Float = this.spdComboKills;
            var props5: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = super.get_infos().props;
            if (spdComboKills4 >= props5.speedComboMaxMobs) {
                var500 = 1.0;
            } else {
                var500 = (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
            }
            var5 = 1.0 + speedComboRun4 * var500;
            if (this.affects[116].length > 0) {
                var518 = super.getHighestAffectValue(116);
            } else {
                var518 = 0.0;
            }
            var5 += var518;
            if (this.affects[72].length > 0) {
                var527 = this.runSpeedOnTrap;
            } else {
                var527 = 0.0;
            }
            var5 += var527;
            var5 += (this.affects[69].length > 0 ? 0.4 : 0.0);
            var5 += (this.affects[71].length > 0 ? 0.2 : 0.0);
            var5 += (this.affects[70].length > 0 ? 0.2 : 0.0);
            var5 += this.activeSkillsManager.getRunSpeedMul();
            if (var5 < 1.0 + this.speedComboRun) {
                tool.OnionSkin.fromEntity(this, null, 6984927, 0.25);
            }
        }
        if (this.cd.fastCheck.exists(1260388352)) {
            var cd4: tool.Cooldown = this.cd;
            var var576: Float = 0.06 * this.cd.baseFps;
            if (cd4.fastCheck.exists(1579155456)) {
                var580 = true;
            } else {
                var585 = Math.ffloor(var576 * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(1579155456);
                if (get4 == null || var585 >= get4.frames || !false) {
                    if (var585 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var585;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(1579155456, var585);
                            cd4.fastCheck.set(1579155456, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                var580 = false;
            }
            var605 = !var580;
        } else {
            var605 = false;
        }
        if (var605) {
            tool.OnionSkin.fromEntity(this, null, 13138521);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (!a.hasTag(27)) {
            this._level.game.data.gameFlags.set("NotFlawlessRun", 1);
            this._level.game.data.gameFlags.set("FlawlessBiome", 0);
        }
    }

    public override function displayCursePopup(count: Int, reason: String, hidePopup: Bool = false): Void {
        var var16: User;
        var var27: User;
        var customHeadItem: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("BlackHoleWhite");
        var var12: Bool = this._level.game.isTraining();
        if (!var12) {
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.game.user;
            }
            var12 = var16.itemMeta.hasUnlockedItem(customHeadItem.id);
            if (!var12 && this.curseCounter >= cast(customHeadItem.props.count, Int)) {
                if (this._level == null) {
                    var27 = null;
                } else {
                    var27 = this._level.game.user;
                }
                var27.itemMeta.unlockItem(customHeadItem.id);
                this._level.game.log.head(customHeadItem.id);
            }
        }
        super.displayCursePopup(count, reason, hidePopup);
    }

    public override function addCells(v: Int, noStats: Bool = false): Void {
        super.addCells(v, noStats);
        if (tool.HeadCheckHelper.checkAmount(this.cells, "CellHead")) {
            this._level.game.log.head("CellHead");
        }
    }

    public override function onDie(): Void {
        super.onDie();
        if (this.affects[90].length > 0 && tool.HeadCheckHelper.unlockHead("BlobbyFlame")) {
            this._level.game.log.head("BlobbyFlame");
        }
        if (this.lastAtkData != null && this.lastAtkData.dmgType == DamageType.DarkMatter && tool.HeadCheckHelper.unlockHead("BlobbyFlameMalaise")) {
            this._level.game.log.head("BlobbyFlameMalaise");
        }
        if (this.lastAtkData != null && this.lastAtkData.source != null && Std.is(this.lastAtkData.source, en.ltrap.Lava) && tool.HeadCheckHelper.unlockHead("BlobbyFlameMagma")) {
            this._level.game.log.head("BlobbyFlameMagma");
        }
    }

    public override function addMoney(v: Int, noStats: Bool = false): Void {
        super.addMoney(v, noStats);
        if (!this._level.game.isTraining() && tool.HeadCheckHelper.checkAmount(this._level.game.data.money, "BlowTorchGold")) {
            this._level.game.log.head("BlowTorchGold");
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.hero.Beheaded.__eclids;
    }

    public override function getCLID(): Int {
        return en.hero.Beheaded.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.debuffedFlyingSwords = ([] : Array<en.pet.FlyingSword>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
