// This file has been completely decompiled.
package cine.kf;

import level.LevelMap;
import libs.misc.Tweenie;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
class Revealed extends GameCinematic {
    public var hero: en.Hero;

    public function new() {
        super();
        this.hero = pr.Game.ME.hero;
        var throne: en.inter.Throne = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 7136) : Array<en.inter.Throne>)[0];
        (new en.UsableBody(this.hero._level, throne.cx - 3, throne.cy, 1, pr.Game.ME.user.heroSkin)).init();
        pr.Game.ME.hero.applySkin("KingDefault");
        this.hero.setPosCase(throne.cx, throne.cy - 5, null, null);
        var hero2: en.Hero = this.hero;
        if (hero2.onDirChange != null && hero2.dir != 1) {
            hero2.onDirChange(1);
        }
        hero2.dir = 1;
        var tw2: Tweenie = this.tw;
        var var21: (Void -> Dynamic) = () -> this.bars;
        var var22: (Void -> Float);
        if (var21 == null) {
            var22 = null;
        } else {
            var22 = () -> cast(var21(), Float);
        }
        var var23: ((Dynamic) -> Void) = (_setV) -> this.bars = cast(_setV, Float);
        var var24: ((Float) -> Void);
        var24 = var23;
        tw2.terminate_(var22, var24, false);
        this.bars = 1.0;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.set_zoom(1.3);
        curLevelViewport.updateSizes();
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("lookAtHimself", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("Wooo, regardez moi ça...Mon corps est tellement bien conservé !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2500, null);
        this.cm.__add(function(): Void {

    
        }, 0, "next");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("kickChest", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1750, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("Woooooo ! Et cette armure ! Ca va être tellement plus stylé de casser du monstre maintenant, c'est moi qui t'le dit !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("dragonPunchLoad", null, null).play("dragonPunchLoop", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.doHeroJump(), 270, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {

        var var40: CdInst;
        var arg0Cd: Cooldown = (this).cd;
        var var24: Float = Math.ffloor(99999.0 * (this).cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(591396864);
        if (var8 != null && var24 < var8.frames && false) {
        } else {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(591396864, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(591396864, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(591396864);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${591396864}): cooldown ${591396864} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    
        }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "startFall");
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(171966464);
        if (var8 != null && var24 < var8.frames && false) {
        } else {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(171966464, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(171966464, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(171966464);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${171966464}): cooldown ${171966464} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.hero.spr.get_anim().stopWithStateAnims(), 200, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "touchGround");
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("WOOOOOOOOOOOOOO !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("J'avais complètement oublié que je pouvais faire ça...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("yes", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("Vive la mémoire musculaire !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("snif", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_sniff.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_sniff.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 600, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("Oumpf ! Par contre, je sens que mon corps commence déja à se dégrader à cause de la corruption du Mal-Être environnant...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("determined", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("À cause de MA corruption...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("yes", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("Je dois chercher un moyen de le conserver définitivement !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onDisposeCb = function(): Void {

        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
    
        };
    }

    public function doHeroJump(): Void {
        var jumpSkill: tool.mainSkills.Jump = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Jump) : tool.mainSkills.Jump);
        if (jumpSkill != null) {
            jumpSkill.normalJump();
        }
    }

    public override function update(): Void {
        super.update();
        if (this.cd.fastCheck.exists(591396864) && this.hero.dy > 0.0) {
            var cd2: Cooldown = this.cd;
            for (var13 in cd2.cdList) {
                if (var13.k == 591396864) {
                    cd2.cdList.remove(var13);
                    var13.frames = 0.0;
                    var13.cb = null;
                    cd2.fastCheck.remove(var13.k);
                    break;
                }
            }
            this.cm.signal("startFall");
        }
        var var30: Bool;
        if (this.cd.fastCheck.exists(171966464)) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                var var20: LevelMap;
                if (hero2._level == null) {
                    var20 = null;
                } else {
                    var20 = hero2._level.map;
                }
                if (var20 != null) {
                    var var50: LevelMap;
                    if (hero2._level == null) {
                        var50 = null;
                    } else {
                        var50 = hero2._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var var55: Int;
                    var55 = hero2.cy + 1;
                    var var80: LevelMap;
                    var var82: Int;
                    var var83: Int;
                    if (cx2 < 0 || cx2 >= var50.wid || var55 < 0 || var55 >= var50.hei || var50.collisions[cx2 + var55 * var50.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = hero2.yr;
                        var var22: LevelMap;
                        if (hero2._level == null) {
                            var22 = null;
                        } else {
                            var22 = hero2._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var22.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var30 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var80 = null;
                                } else {
                                    var80 = hero2._level.map;
                                }
                                var82 = hero2.cx;
                                var83 = hero2.cy;
                                var30 = var82 >= 0 && var82 < var80.wid && var83 >= 0 && var83 < var80.hei && var80.collisions[var82 + var83 * var80.wid] & 512 != 0;
                            } else {
                                var30 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var80 = null;
                            } else {
                                var80 = hero2._level.map;
                            }
                            var82 = hero2.cx;
                            var83 = hero2.cy;
                            var30 = var82 >= 0 && var82 < var80.wid && var83 >= 0 && var83 < var80.hei && var80.collisions[var82 + var83 * var80.wid] & 512 != 0;
                        } else {
                            var30 = false;
                        }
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
        if (var30) {
            var cd3: Cooldown = this.cd;
            for (var103 in cd3.cdList) {
                if (var103.k == 171966464) {
                    cd3.cdList.remove(var103);
                    var103.frames = 0.0;
                    var103.cb = null;
                    cd3.fastCheck.remove(var103.k);
                    break;
                }
            }
            this.cm.signal("touchGround");
        }
    }

















}
