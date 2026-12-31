// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;

class AirJumpBackflip extends tool.mainSkills.AirJump {
    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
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
            var flag: Bool;
            if (hero2._level != null) {
                var levelMap: LevelMap;
                if (hero2._level == null) {
                    levelMap = null;
                } else {
                    levelMap = hero2._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (hero2._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = hero2._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var n: Int;
                    n = hero2.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = hero2._level.map;
                            }
                            cx = hero2.cx;
                            cy = hero2.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (!flag) {
                var hero3: en.Hero;
                hero3 = this.hero;
                flag2 = hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab;
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2 && this.hero.collisionMode != CollisionMode.Pully) {
                var hero4: en.Hero;
                hero4 = this.hero;
                var flag4: Bool;
                if (hero4._level != null) {
                    var levelMap4: LevelMap;
                    if (hero4._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = hero4._level.map;
                    }
                    if (levelMap4 != null && !hero4.ignoreSlopes) {
                        var levelMap5: LevelMap;
                        if (hero4._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = hero4._level.map;
                        }
                        var cx3: Int;
                        cx3 = hero4.cx;
                        var cy2: Int;
                        cy2 = hero4.cy;
                        flag4 = cx3 >= 0 && cx3 < levelMap5.wid && cy2 >= 0 && cy2 < levelMap5.hei && levelMap5.collisions[cx3 + cy2 * levelMap5.wid] & 512 != 0;
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var flag5: Bool;
                    if (hero4.yr == 1.0) {
                        var levelMap6: LevelMap;
                        if (hero4._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = hero4._level.map;
                        }
                        var n2: Int;
                        n2 = hero4.cx + hero4.dir;
                        var cy3: Int;
                        cy3 = hero4.cy;
                        if (n2 >= 0 && n2 < levelMap6.wid && cy3 >= 0 && cy3 < levelMap6.hei) {
                            if (levelMap6.hasCollEq(n2, cy3, 225, 1)) {
                                var flag6: Bool;
                                if (n2 >= 0 && n2 < levelMap6.wid && cy3 >= 0 && cy3 < levelMap6.hei) {
                                    if (levelMap6.collisions[n2 + cy3 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n2, cy3 + 1)) {
                                            flag6 = n2 >= 0 && n2 < levelMap6.wid && cy3 - 1 >= 0 && cy3 - 1 < levelMap6.hei && levelMap6.collisions[n2 + (cy3 - 1) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                                flag5 = !flag6;
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag7: Bool;
                    if (!flag5) {
                        var levelMap7: LevelMap;
                        if (hero4._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = hero4._level.map;
                        }
                        var n3: Int;
                        n3 = hero4.cx + hero4.dir;
                        var cy4: Int;
                        cy4 = hero4.cy;
                        flag7 = n3 >= 0 && n3 < levelMap7.wid && cy4 >= 0 && cy4 < levelMap7.hei && levelMap7.collisions[n3 + cy4 * levelMap7.wid] & 32 != 0;
                    } else {
                        flag7 = true;
                    }
                    if (!flag7) {
                        var levelMap8: LevelMap;
                        if (hero4._level == null) {
                            levelMap8 = null;
                        } else {
                            levelMap8 = hero4._level.map;
                        }
                        flag3 = levelMap8.collisions[hero4.cx + (hero4.cy + 1) * levelMap8.wid] & 128 != 0;
                    } else {
                        flag3 = true;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            if (flag3) {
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
        this.cd._setF(1226833920, 0.6 * this.cd.baseFps, false);
        this.hero.tempFrict = 1.0;
        this.hero.cd._setF(1231028224, 0.6 * this.hero.cd.baseFps, false);
        this.hero.cd._setF(1233125376, 0.6 * this.hero.cd.baseFps, false);
        this.hero.spr.get_anim().play("richterMode_backflip", null, null);
        this.hero.ignoreGround = null;
        var hero3: en.Hero = this.hero;
        this.hero.fallStartY = (hero3.cy + hero3.yr) * 24.0;
        if (this.hero.bdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        if (this.hero.affects[4].length > 0) {
            this.hero.removeAllAffects(4);
        }
        var hero4: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        var p: HParticle = this.hero._level.fx.playAnimOld("fxAirDash", (hero4.cx + hero4.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0, 1, 0.5, cast 1, true);
        if (super.get_airJumps() >= 2) {
            var ratio: Float = 1.0;
            var value: Float = (16777215 >>> 16 : UInt);
            var value2: Float = value + (((65535 >>> 16 : UInt) : Float) - value) * ratio;
            p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
            var value3: Float = (16777215 >>> 8 & 255 : UInt);
            var value4: Float = value3 + (((65535 >>> 8 & 255 : UInt) : Float) - value3) * ratio;
            p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
            var value5: Float = (16777215 & 255 : UInt);
            var value6: Float = value5 + (((65535 & 255 : UInt) : Float) - value5) * ratio;
            p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
        }
        p.a = 0.4;
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.7 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.7;
        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        var plants: Array<en.ltrap.CarnivorousPlant> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 4550);
        for (plant in plants) {
            var flag: Bool;
            if (plant.cd.fastCheck.exists(201326592) && Math.abs(plant.cx - this.hero.cx) <= 2.0 && plant.cy >= this.hero.cy) {
                var hero5: en.Hero;
                hero5 = this.hero;
                flag = (plant.cy + plant.yr) * 24.0 <= (hero5.cy + hero5.yr) * 24.0 + 48.0;
            } else {
                flag = false;
            }
            if (flag) {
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
            var hero: en.Hero = this.hero;
            var flag: Bool;
            if (hero._level != null) {
                var levelMap: LevelMap = (hero._level == null ? null : hero._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (hero._level == null ? null : hero._level.map);
                    var cx2: Int;
                    cx2 = hero.cx;
                    var n: Int;
                    n = hero.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                            if (hero._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = hero._level.map;
                            }
                            cx = hero.cx;
                            cy = hero.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var anim: AnimManager;
                anim = this.hero.spr.get_anim();
                flag2 = !anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "richterMode_backflip";
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.hero.spr.get_anim().play("richterMode_backflip_end", null, null);
                var heroCd3: tool.Cooldown;
                heroCd3 = this.hero.cd;
                heroCd3._setF(1233125376, 0.2 * this.hero.cd.baseFps, false);
            }
        }
    }
}
