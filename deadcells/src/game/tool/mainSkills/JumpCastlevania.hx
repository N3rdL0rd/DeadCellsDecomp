// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
class JumpCastlevania extends tool.mainSkills.Jump {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.JumpCastlevania);

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.hero.tempFrict = -1.0;
    }

    public override function passiveFixedUpdate(): Void {
        var var9: LevelMap;
        var var36: LevelMap;
        var cx2: Int;
        var var39: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var63: LevelMap;
        var var65: Int;
        var var66: Int;
        var hero3: en.Hero;
        var var26: Bool;
        var hero4: en.Hero;
        var var89: LevelMap;
        var var93: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var29: Bool;
        var var116: LevelMap;
        var var120: Int;
        var cy3: Int;
        var var30: Bool;
        var var196: Bool;
        var var201: LevelMap;
        var var205: Int;
        var cy4: Int;
        var var223: Bool;
        var var225: LevelMap;
        var var243: Bool;
        super.passiveFixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var9 = null;
                } else {
                    var9 = hero2._level.map;
                }
                if (var9 != null) {
                    if (hero2._level == null) {
                        var36 = null;
                    } else {
                        var36 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var39 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var36.wid || var39 < 0 || var39 >= var36.hei || var36.collisions[cx2 + var39 * var36.wid] & 1 != 0) {
                        yr2 = hero2.yr;
                        if (hero2._level == null) {
                            var13 = null;
                        } else {
                            var13 = hero2._level.map;
                        }
                        groundYr = var13.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var23 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var63 = null;
                                } else {
                                    var63 = hero2._level.map;
                                }
                                var65 = hero2.cx;
                                var66 = hero2.cy;
                                var23 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var63 = null;
                            } else {
                                var63 = hero2._level.map;
                            }
                            var65 = hero2.cx;
                            var66 = hero2.cy;
                            var23 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
            if (!var23) {
                hero3 = this.hero;
                var26 = hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab;
            } else {
                var26 = true;
            }
            if (!var26 && this.hero.collisionMode != CollisionMode.Pully) {
                hero4 = this.hero;
                if (hero4._level != null) {
                    if (hero4._level == null) {
                        var89 = null;
                    } else {
                        var89 = hero4._level.map;
                    }
                    if (var89 != null && !hero4.ignoreSlopes) {
                        if (hero4._level == null) {
                            var93 = null;
                        } else {
                            var93 = hero4._level.map;
                        }
                        cx3 = hero4.cx;
                        cy2 = hero4.cy;
                        var29 = cx3 >= 0 && cx3 < var93.wid && cy2 >= 0 && cy2 < var93.hei && var93.collisions[cx3 + cy2 * var93.wid] & 512 != 0;
                    } else {
                        var29 = false;
                    }
                } else {
                    var29 = false;
                }
                if (var29) {
                    if (hero4.yr == 1.0) {
                        if (hero4._level == null) {
                            var116 = null;
                        } else {
                            var116 = hero4._level.map;
                        }
                        var120 = hero4.cx + hero4.dir;
                        cy3 = hero4.cy;
                        if (var120 >= 0 && var120 < var116.wid && cy3 >= 0 && cy3 < var116.hei) {
                            if (var120 < 0 || var120 >= var116.wid || cy3 < 0 || cy3 >= var116.hei || var116.collisions[var120 + cy3 * var116.wid] & 225 == 1) {
                                if (var120 >= 0 && var120 < var116.wid && cy3 >= 0 && cy3 < var116.hei) {
                                    if (var116.collisions[var120 + cy3 * var116.wid] & 8 != 0) {
                                        if (var120 < 0 || var120 >= var116.wid || cy3 + 1 < 0 || cy3 + 1 >= var116.hei || var116.collisions[var120 + (cy3 + 1) * var116.wid] & 1 != 0) {
                                            var30 = var120 >= 0 && var120 < var116.wid && cy3 - 1 >= 0 && cy3 - 1 < var116.hei && var116.collisions[var120 + (cy3 - 1) * var116.wid] & 512 != 0;
                                        } else {
                                            var30 = true;
                                        }
                                    } else {
                                        var30 = false;
                                    }
                                } else {
                                    var30 = false;
                                }
                                var196 = !var30;
                            } else {
                                var196 = false;
                            }
                        } else {
                            var196 = false;
                        }
                    } else {
                        var196 = true;
                    }
                    if (!var196) {
                        if (hero4._level == null) {
                            var201 = null;
                        } else {
                            var201 = hero4._level.map;
                        }
                        var205 = hero4.cx + hero4.dir;
                        cy4 = hero4.cy;
                        var223 = var205 >= 0 && var205 < var201.wid && cy4 >= 0 && cy4 < var201.hei && var201.collisions[var205 + cy4 * var201.wid] & 32 != 0;
                    } else {
                        var223 = true;
                    }
                    if (!var223) {
                        if (hero4._level == null) {
                            var225 = null;
                        } else {
                            var225 = hero4._level.map;
                        }
                        var243 = var225.collisions[hero4.cx + (hero4.cy + 1) * var225.wid] & 128 != 0;
                    } else {
                        var243 = true;
                    }
                } else {
                    var243 = false;
                }
            } else {
                var243 = true;
            }
            if (var243) {
                this.onEndJump();
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "jumping") {
            this.onEndJump();
        }
    }

    public override function normalJump(): Void {
        var var93: Bool;
        var var97: Int;
        var var30: Bool;
        var var109: Int;
        var var32: Bool;
        var var85: Float;
        var parent2: tool.Controller;
        var var148: Int;
        var var158: Bool;
        var var162: Int;
        var var35: Bool;
        var var174: Int;
        var var37: Bool;
        var var212: Float;
        var parentGc: GamePad;
        var var222: Float;
        var var223: Float;
        var var226: Int;
        var var235: Float;
        var var240: Float;
        var var241: Float;
        var var251: Float;
        var hero4: en.Hero;
        var dy2: Float;
        var eDy: Float;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        super.normalJump();
        var hero2: en.Hero = this.hero;
        if (hero2.collisionMode == CollisionMode.Ladder || hero2.collisionMode == CollisionMode.WallGrab) {
            this.hero.stopClimbing();
        }
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var var9: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = heroController.getMovementSticks(null);
        var leftDeadZone2: Null<Float> = heroController.leftDeadZone;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent3: tool.Controller = heroController.parent;
            var var25: Int = parent3.get_bindings().primary[11];
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var25 >= 0) {
                var93 = hxd.Key.isDown(var25);
            } else {
                var93 = false;
            }
            if (!var93) {
                var97 = parent3.get_bindings().secondary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var97 >= 0) {
                    var30 = hxd.Key.isDown(var97);
                } else {
                    var30 = false;
                }
            } else {
                var30 = true;
            }
            if (!var30) {
                var109 = parent3.get_bindings().third[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var109 >= 0) {
                    var32 = hxd.Key.isDown(var109);
                } else {
                    var32 = false;
                }
            } else {
                var32 = true;
            }
            if (!(!var32 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                var85 = -1.0 * var9;
            } else {
                parent2 = heroController.parent;
                var148 = parent2.get_bindings().primary[13];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var148 >= 0) {
                    var158 = hxd.Key.isDown(var148);
                } else {
                    var158 = false;
                }
                if (!var158) {
                    var162 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var162 >= 0) {
                        var35 = hxd.Key.isDown(var162);
                    } else {
                        var35 = false;
                    }
                } else {
                    var35 = true;
                }
                if (!var35) {
                    var174 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var174 >= 0) {
                        var37 = hxd.Key.isDown(var174);
                    } else {
                        var37 = false;
                    }
                } else {
                    var37 = true;
                }
                if (!(!var37 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var85 = 1.0 * var9;
                } else {
                    if (heroController.parent.gc == null) {
                        var85 = 0.0;
                    } else {
                        var212 = 0.0;
                        for (var216 in movementSticks) {
                            parentGc = heroController.parent.gc;
                            if (leftDeadZone2 == null) {
                                var222 = -1.0;
                            } else {
                                var223 = cast(leftDeadZone2, Float);
                                var222 = (var223 < 0.0 ? 0.0 : (var223 > 1.0 ? 1.0 : var223));
                            }
                            if (parentGc.device != null) {
                                var226 = GamePad.MAPPING[var216];
                                if (var226 > -1 && var226 < parentGc.device.values.length) {
                                    var235 = parentGc.device.values[var226];
                                } else {
                                    var235 = 0.0;
                                }
                                if (var222 < 0.0) {
                                    var240 = parentGc.deadZone;
                                } else {
                                    var240 = var222;
                                }
                                var241 = (-var240 < var235 && var235 < var240 ? 0.0 : var235);
                            } else {
                                var241 = 0.0;
                            }
                            var212 += var241;
                        }
                        var85 = var212 * var9;
                    }
                }
            }
        } else {
            var85 = 0.0;
        }
        var isNeutral: Bool = var85 == 0.0;
        this.hero.dy = -cast(this.skillInfos.props.power, Float);
        var hero3: en.Hero = this.hero;
        if (isNeutral) {
            var251 = 0.0;
        } else {
            var251 = this.hero.dir * cast(this.skillInfos.props.power, Float) * cast(this.skillInfos.props.pct, Float);
        }
        hero3.dx = var251;
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
            if (e.dy < 0.0 && e.isSnapping(this.hero)) {
                hero4 = this.hero;
                dy2 = hero4.dy;
                eDy = e.dy;
                hero4.dy = dy2 + eDy;
            }
        }
        this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        var cd2: tool.Cooldown = this.cd;
        var var290: Float = Math.ffloor(0.85 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 == null || !(var290 < get2.frames) || !false) {
            if (var290 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var290;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1226833920, var290);
                    cd2.fastCheck.set(1226833920, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (!isNeutral) {
            this.hero.tempFrict = 1.0;
            var heroCd: tool.Cooldown = this.hero.cd;
            var var321: Float = Math.ffloor(0.85 * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = heroCd.fastCheck.get(1231028224);
            if (get3 == null || !(var321 < get3.frames) || !false) {
                if (var321 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        heroCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        heroCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var321;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1231028224, var321);
                        heroCd.fastCheck.set(1231028224, cdInst2);
                        heroCd.cdList.push(cdInst2);
                    }
                }
            }
            var heroCd2: tool.Cooldown = this.hero.cd;
            var var352: Float = Math.ffloor(0.85 * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = heroCd2.fastCheck.get(1233125376);
            if (get4 == null || !(var352 < get4.frames) || !false) {
                if (var352 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        heroCd2.cdList.remove(get4);
                        get4.frames = 0.0;
                        heroCd2.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var352;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1233125376, var352);
                        heroCd2.fastCheck.set(1233125376, cdInst3);
                        heroCd2.cdList.push(cdInst3);
                    }
                }
            }
        }
    }

    public function onEndJump(): Void {
        var var16: LevelMap;
        var var74: LevelMap;
        var cx2: Int;
        var var77: Int;
        var yr2: Float;
        var var20: LevelMap;
        var groundYr: Float;
        var var29: Bool;
        var var102: LevelMap;
        var var104: Int;
        var var105: Int;
        var anim: AnimManager;
        var var128: Bool;
        var heroCd3: tool.Cooldown;
        var var143: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.hero.tempFrict = -1.0;
        var heroCd: tool.Cooldown = this.hero.cd;
        var get3: tool.Cooldown.CdInst = heroCd.fastCheck.get(1231028224);
        if (get3 != null) {
            heroCd.cdList.remove(get3);
            get3.frames = 0.0;
            heroCd.fastCheck.remove(get3.k);
        }
        var heroCd2: tool.Cooldown = this.hero.cd;
        var get4: tool.Cooldown.CdInst = heroCd2.fastCheck.get(1233125376);
        if (get4 != null) {
            heroCd2.cdList.remove(get4);
            get4.frames = 0.0;
            heroCd2.fastCheck.remove(get4.k);
        }
        if (this.hero.spr != null) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var16 = null;
                } else {
                    var16 = hero2._level.map;
                }
                if (var16 != null) {
                    if (hero2._level == null) {
                        var74 = null;
                    } else {
                        var74 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var77 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var74.wid || var77 < 0 || var77 >= var74.hei || var74.collisions[cx2 + var77 * var74.wid] & 1 != 0) {
                        yr2 = hero2.yr;
                        if (hero2._level == null) {
                            var20 = null;
                        } else {
                            var20 = hero2._level.map;
                        }
                        groundYr = var20.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var29 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var102 = null;
                                } else {
                                    var102 = hero2._level.map;
                                }
                                var104 = hero2.cx;
                                var105 = hero2.cy;
                                var29 = var104 >= 0 && var104 < var102.wid && var105 >= 0 && var105 < var102.hei && var102.collisions[var104 + var105 * var102.wid] & 512 != 0;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var102 = null;
                            } else {
                                var102 = hero2._level.map;
                            }
                            var104 = hero2.cx;
                            var105 = hero2.cy;
                            var29 = var104 >= 0 && var104 < var102.wid && var105 >= 0 && var105 < var102.hei && var102.collisions[var104 + var105 * var102.wid] & 512 != 0;
                        } else {
                            var29 = false;
                        }
                    }
                } else {
                    var29 = false;
                }
            } else {
                var29 = false;
            }
            if (var29) {
                anim = this.hero.spr.get_anim();
                var128 = !anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "richterMode_backflip";
            } else {
                var128 = false;
            }
            if (var128) {
                this.hero.spr.get_anim().play("richterMode_backflip_end", null, null);
                heroCd3 = this.hero.cd;
                var143 = Math.ffloor(0.2 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                get5 = heroCd3.fastCheck.get(1233125376);
                if (get5 == null || !(var143 < get5.frames) || !false) {
                    if (var143 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            heroCd3.cdList.remove(get5);
                            get5.frames = 0.0;
                            heroCd3.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var143;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1233125376, var143);
                            heroCd3.fastCheck.set(1233125376, cdInst);
                            heroCd3.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return tool.mainSkills.JumpCastlevania.__clid;
    }
}
