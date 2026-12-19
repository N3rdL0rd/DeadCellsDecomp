// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
class AirJumpBackflip extends tool.mainSkills.AirJump {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.AirJumpBackflip);

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.hero.tempFrict = -1.0;
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            var hero2: en.Hero = this.hero;
            var var23: Bool;
            if (hero2._level != null) {
                var var9: LevelMap;
                if (hero2._level == null) {
                    var9 = null;
                } else {
                    var9 = hero2._level.map;
                }
                if (var9 != null) {
                    var var36: LevelMap;
                    if (hero2._level == null) {
                        var36 = null;
                    } else {
                        var36 = hero2._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var var39: Int;
                    var39 = hero2.cy + 1;
                    var var63: LevelMap;
                    var var65: Int;
                    var var66: Int;
                    if (cx2 < 0 || cx2 >= var36.wid || var39 < 0 || var39 >= var36.hei || var36.collisions[cx2 + var39 * var36.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = hero2.yr;
                        var var13: LevelMap;
                        if (hero2._level == null) {
                            var13 = null;
                        } else {
                            var13 = hero2._level.map;
                        }
                        var groundYr: Float;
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
            var var26: Bool;
            if (!var23) {
                var hero3: en.Hero;
                hero3 = this.hero;
                var26 = hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab;
            } else {
                var26 = true;
            }
            var var243: Bool;
            if (!var26 && this.hero.collisionMode != CollisionMode.Pully) {
                var hero4: en.Hero;
                hero4 = this.hero;
                var var29: Bool;
                if (hero4._level != null) {
                    var var89: LevelMap;
                    if (hero4._level == null) {
                        var89 = null;
                    } else {
                        var89 = hero4._level.map;
                    }
                    if (var89 != null && !hero4.ignoreSlopes) {
                        var var93: LevelMap;
                        if (hero4._level == null) {
                            var93 = null;
                        } else {
                            var93 = hero4._level.map;
                        }
                        var cx3: Int;
                        cx3 = hero4.cx;
                        var cy2: Int;
                        cy2 = hero4.cy;
                        var29 = cx3 >= 0 && cx3 < var93.wid && cy2 >= 0 && cy2 < var93.hei && var93.collisions[cx3 + cy2 * var93.wid] & 512 != 0;
                    } else {
                        var29 = false;
                    }
                } else {
                    var29 = false;
                }
                if (var29) {
                    var var196: Bool;
                    if (hero4.yr == 1.0) {
                        var var116: LevelMap;
                        if (hero4._level == null) {
                            var116 = null;
                        } else {
                            var116 = hero4._level.map;
                        }
                        var var120: Int;
                        var120 = hero4.cx + hero4.dir;
                        var cy3: Int;
                        cy3 = hero4.cy;
                        if (var120 >= 0 && var120 < var116.wid && cy3 >= 0 && cy3 < var116.hei) {
                            if (var120 < 0 || var120 >= var116.wid || cy3 < 0 || cy3 >= var116.hei || var116.collisions[var120 + cy3 * var116.wid] & 225 == 1) {
                                var var30: Bool;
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
                    var var223: Bool;
                    if (!var196) {
                        var var201: LevelMap;
                        if (hero4._level == null) {
                            var201 = null;
                        } else {
                            var201 = hero4._level.map;
                        }
                        var var205: Int;
                        var205 = hero4.cx + hero4.dir;
                        var cy4: Int;
                        cy4 = hero4.cy;
                        var223 = var205 >= 0 && var205 < var201.wid && cy4 >= 0 && cy4 < var201.hei && var201.collisions[var205 + cy4 * var201.wid] & 32 != 0;
                    } else {
                        var223 = true;
                    }
                    if (!var223) {
                        var var225: LevelMap;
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

    public override function canUse(): Bool {
        return super.canUse() && this.hero.dy <= 0.05;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "jumping") {
            this.onEndJump();
        }
    }

    public override function onStart(): Void {
        super.onStart();
        this.hero.dy = -cast(this.skillInfos.props.power, Float);
        this.hero.dx = -this.hero.dir * cast(this.skillInfos.props.power, Float) * cast(this.skillInfos.props.pct, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1226833920, 0.6 * this.cd.baseFps, false);
        this.hero.tempFrict = 1.0;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(1231028224, 0.6 * this.hero.cd.baseFps, false);
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2._setF(1233125376, 0.6 * this.hero.cd.baseFps, false);
        this.hero.spr.get_anim().play("richterMode_backflip", null, null);
        this.hero.ignoreGround = null;
        var hero3: en.Hero = this.hero;
        this.hero.fallStartY = (hero3.cy + hero3.yr) * 24.0;
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        if (this.hero.affects[4].length > 0) {
            this.hero.removeAllAffects(4);
        }
        var hero4: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        var p: HParticle = this.hero._level.fx.playAnimOld("fxAirDash", (hero4.cx + hero4.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0, 1, 0.5, cast 1, true);
        if (super.get_airJumps() >= 2) {
            var var199: Float = 16777215 >>> 16;
            var var205: Float = var199 + ((65535 >>> 16) - var199) * 1.0;
            p.r = Std.int((var205 > 0.0 ? var205 + 0.5 : (var205 < 0.0 ? var205 - 0.5 : 0.0))) / 255.0;
            var var219: Float = 16777215 >>> 8 & 255;
            var var227: Float = var219 + ((65535 >>> 8 & 255) - var219) * 1.0;
            p.g = Std.int((var227 > 0.0 ? var227 + 0.5 : (var227 < 0.0 ? var227 - 0.5 : 0.0))) / 255.0;
            var var239: Float = 16777215 & 255;
            var var245: Float = var239 + ((65535 & 255) - var239) * 1.0;
            p.b = Std.int((var245 > 0.0 ? var245 + 0.5 : (var245 < 0.0 ? var245 - 0.5 : 0.0))) / 255.0;
        }
        p.a = 0.4;
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.7 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.7;
        this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        var plants: Array<en.ltrap.CarnivorousPlant> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 4550);
        for (plant in plants) {
            var var49: Bool;
            if (plant.cd.fastCheck.exists(201326592) && Math.abs(plant.cx - this.hero.cx) <= 2.0 && plant.cy >= this.hero.cy) {
                var hero5: en.Hero;
                hero5 = this.hero;
                var49 = (plant.cy + plant.yr) * 24.0 <= (hero5.cy + hero5.yr) * 24.0 + 48.0;
            } else {
                var49 = false;
            }
            if (var49) {
                plant.bumpEntity(this.hero);
                break;
            }
        }
    }

    public override function startDoubleJumpTutorial(): Void {
        if (Main.ME.options.controlTuto && this.hero._level.game.user.tutorial.tryToStart("doubleJump")) {
            var e: LightTip = this.hero.createTutoTip();
            e.addControl(0);
            e.addText("+", null);
            e.addControl(0);
            e.addText(GetText.inlineL113(Lang.t, "Double saut", null), null);
        }
    }

    public function onEndJump(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1226833920);
        this.hero.tempFrict = -1.0;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(1231028224);
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2._unsetK(1233125376);
        if (this.hero.spr != null) {
            var hero2: en.Hero = this.hero;
            var var29: Bool;
            if (hero2._level != null) {
                var var16: LevelMap;
                if (hero2._level == null) {
                    var16 = null;
                } else {
                    var16 = hero2._level.map;
                }
                if (var16 != null) {
                    var var74: LevelMap;
                    if (hero2._level == null) {
                        var74 = null;
                    } else {
                        var74 = hero2._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var var77: Int;
                    var77 = hero2.cy + 1;
                    var var102: LevelMap;
                    var var104: Int;
                    var var105: Int;
                    if (cx2 < 0 || cx2 >= var74.wid || var77 < 0 || var77 >= var74.hei || var74.collisions[cx2 + var77 * var74.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = hero2.yr;
                        var var20: LevelMap;
                        if (hero2._level == null) {
                            var20 = null;
                        } else {
                            var20 = hero2._level.map;
                        }
                        var groundYr: Float;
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
            var var128: Bool;
            if (var29) {
                var anim: AnimManager;
                anim = this.hero.spr.get_anim();
                var128 = !anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "richterMode_backflip";
            } else {
                var128 = false;
            }
            if (var128) {
                this.hero.spr.get_anim().play("richterMode_backflip_end", null, null);
                var heroCd3: tool.Cooldown;
                heroCd3 = this.hero.cd;
                heroCd3._setF(1233125376, 0.2 * this.hero.cd.baseFps, false);
            }
        }
    }

    public override function getCLID(): Int {
        return tool.mainSkills.AirJumpBackflip.__clid;
    }
}
