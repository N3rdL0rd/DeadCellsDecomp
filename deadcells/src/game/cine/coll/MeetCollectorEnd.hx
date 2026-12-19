// This file has been completely decompiled.
package cine.coll;

import cine.StartCollectorFight;
import cine.coll.CollectorTransform;
import level.LevelAudio;
import level.LevelMap;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import ui.UpgradeCell;





class MeetCollectorEnd extends GameCinematic {
    public var hero: en.Hero;
    public var collector: en.inter.npc.Collector;
    public var cureMachine: en.inter.CureMachine;
    public var boss: en.mob.boss.Collector;

    public function new(onEnd: (Void -> Void)) {
        super();
        this.hero = pr.Game.ME.hero;
        this.collector = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 54831) : Array<en.inter.npc.Collector>)[0];
        this.cureMachine = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 53044) : Array<en.inter.CureMachine>)[0];
        this.boss = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 24919) : Array<en.mob.boss.Collector>)[0];
        pr.Game.ME.user.story.counters.set("collectorMet", 1);
        if (this.boss == null) {
            throw "there is no boss collector";
        }
        this.cureMachine.curGC = this;
        this.collector.setGlowColor(4376539, null, null, this.collector.spr);
        this.disableShowHUD = true;
        var cureMachine2: en.inter.CureMachine = this.cureMachine;
        var posCureMachineHole: tool.FPoint = new tool.FPoint(cureMachine2.hole.x, cureMachine2.hole.y);
        var cells: Array<UpgradeCell> = ([] : Array<UpgradeCell>);
        var i: Int = 0;
        var c: UpgradeCell;
        while (i < 100) {
            i++;
            c = new UpgradeCell(pr.Game.ME, true, cast 0, null);
            var var116: pr.Game = pr.Game.ME;
            var curLevel2: pr.Level = var116.curLevel;
            var116.curLevel.scroller.addChildAt(c, Const.DP_ROOM_MAIN);
            cells.push(c);
            var var118: Null<Int> = 0;
            var var120: Null<Float> = 0.5;
            var var35: Null<Float> = 0.5;
            if (var35 == null) {
                var35 = 0.0;
            }
            if (var120 == null) {
                var120 = 0.0;
            }
            if (var118 == null) {
                var118 = 0;
            }
            var blueGlow: HSprite = new HSprite(Assets.fx, "fxGlowBlue", var118, null);
            if (null != null) {
                null.addChild(blueGlow);
            }
            var blueGlowPivot: SpritePivot = blueGlow.pivot;
            blueGlowPivot.centerFactorX = cast(var120, Float);
            blueGlowPivot.centerFactorY = cast(var35, Float);
            blueGlowPivot.usingFactor = true;
            blueGlowPivot.isUndefined = false;
            if (null != null) {
                blueGlow.smooth = null;
            }
            blueGlow.alpha = 0.5;
            blueGlow.blendMode = h2d.BlendMode.Add;
            blueGlow.posChanged = true;
            blueGlow.scaleX = 0.5;
            blueGlow.posChanged = true;
            blueGlow.scaleY = 0.5;
            c.addChildAt(blueGlow, 0);
        }
        this.hero.substractCells(this.hero.cells, true);
        var var54: LevelMap;
        if (this.boss != null) {
            this.onSkip = function(): Void {

        pr.Game.ME.curLevel.fx.customMask(0, 1.0, 0.2, 0.1, 0.2, false);
        this.onDisposeCb = null;
        this.closeAllSays();
        pr.Game.ME.delayer.addS(null, function() {
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var var54: (Void -> Float);
        var var56: ((Float) -> Void);
        var var94: (Void -> Float);
        var var96: ((Float) -> Void);
        var c: UpgradeCell;
        this.cureMachine.onSkip();
        this.hero.setPosCase(this.collector.cx - 5, this.collector.cy - 1, null, null);
        pr.Game.ME.curLevel.viewport.stopTracking();
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var16: (Void -> Dynamic) = () -> curLevelViewport.realX;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (var1) -> curLevelViewport.realX = cast(var1, Float);
        var19 = var18;
        tw2.terminate_(var17, var19, false);
        var tw3: Tweenie = curLevelViewport.tw;
        var var53: (Void -> Dynamic) = () -> curLevelViewport.realY;
        if (var53 == null) {
            var54 = null;
        } else {
            var54 = () -> cast(var53(), Float);
        }
        var var55: ((Dynamic) -> Void) = (var1) -> curLevelViewport.realY = cast(var1, Float);
        var56 = var55;
        tw3.terminate_(var54, var56, false);
        var cd2: Cooldown = curLevelViewport.cd;
        for (var24 in cd2.cdList) {
            if (var24.k == 155189248) {
                cd2.cdList.remove(var24);
                var24.frames = 0.0;
                var24.cb = null;
                cd2.fastCheck.remove(var24.k);
                break;
            }
        }
        var curLevelViewport2: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport2.customSlowSpeed = -1.0;
        var cd3: Cooldown = curLevelViewport2.cd;
        for (var76 in cd3.cdList) {
            if (var76.k == 159383552) {
                cd3.cdList.remove(var76);
                var76.frames = 0.0;
                var76.cb = null;
                cd3.fastCheck.remove(var76.k);
                break;
            }
        }
        var curLevelViewport3: Viewport = pr.Game.ME.curLevel.viewport;
        var tw4: Tweenie = curLevelViewport3.tw;
        var var93: (Void -> Dynamic) = () -> curLevelViewport3.zoom;
        if (var93 == null) {
            var94 = null;
        } else {
            var94 = () -> cast(var93(), Float);
        }
        var var95: ((Dynamic) -> Void) = (var1) -> curLevelViewport3.set_zoom(cast(var1, Float));
        var96 = var95;
        tw4.create_(var94, var96, null, 1.0, null, cast 0).update(curLevelViewport3.updateSizes);
        var curLevelViewport4: Viewport = pr.Game.ME.curLevel.viewport;
        var hero3: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        var var112: Float = hero3.cx + hero3.xr;
        curLevelViewport4.x = curLevelViewport4.tx = var112 * 24.0 + 75.0;
        var var125: Float = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5;
        curLevelViewport4.y = curLevelViewport4.ty = var125 - 50.0;
        curLevelViewport4.dx = curLevelViewport4.dy = 0.0;
        curLevelViewport4.updateRealPos();
        curLevelViewport4.oldRealX = curLevelViewport4.realX;
        curLevelViewport4.oldRealY = curLevelViewport4.realY;
        this.boss.setPosCase(this.collector.cx, this.collector.cy - 1, null, null);
        this.collector.destroy();
        var var144: Int = 0;
        while (true) {
            var length2: Int = cells.length;
            if (var144 >= length2) {
                break;
            }
            c = cells[var144];
            var144++;
            if (c != null && c.parent != null) {
                c.parent.removeChild(c);
            }
        }
        new StartCollectorFight(this.hero);
    }, 0.3);
    
        };
        }
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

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
        tw2.create_(var8, var10, null, 1.3, null, 500.0).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        var hero2: en.Hero = this.hero;
        var var51: LevelMap;
        var var62: Bool;
        if (hero2._level != null) {
            if (hero2._level == null) {
                var51 = null;
            } else {
                var51 = hero2._level.map;
            }
            if (var51 != null) {
                var var149: LevelMap;
                if (hero2._level == null) {
                    var149 = null;
                } else {
                    var149 = hero2._level.map;
                }
                var cx2: Int;
                cx2 = hero2.cx;
                var var154: Int;
                var154 = hero2.cy + 1;
                var var178: LevelMap;
                var var180: Int;
                var var181: Int;
                if (cx2 < 0 || cx2 >= var149.wid || var154 < 0 || var154 >= var149.hei || var149.collisions[cx2 + var154 * var149.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = hero2.yr;
                    if (hero2._level == null) {
                        var54 = null;
                    } else {
                        var54 = hero2._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var54.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                    if (yr2 >= groundYr && hero2.dy == 0.0) {
                        var62 = true;
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var178 = null;
                            } else {
                                var178 = hero2._level.map;
                            }
                            var180 = hero2.cx;
                            var181 = hero2.cy;
                            var62 = var180 >= 0 && var180 < var178.wid && var181 >= 0 && var181 < var178.hei && var178.collisions[var180 + var181 * var178.wid] & 512 != 0;
                        } else {
                            var62 = false;
                        }
                    }
                } else {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        if (hero2._level == null) {
                            var178 = null;
                        } else {
                            var178 = hero2._level.map;
                        }
                        var180 = hero2.cx;
                        var181 = hero2.cy;
                        var62 = var180 >= 0 && var180 < var178.wid && var181 >= 0 && var181 < var178.hei && var178.collisions[var180 + var181 * var178.wid] & 512 != 0;
                    } else {
                        var62 = false;
                    }
                }
            } else {
                var62 = false;
            }
        } else {
            var62 = false;
        }
        if (!var62) {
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

    
        }, 0, "onGround");
            this.cm.__add(function(): Void {

    
        }, 300, null);
        }
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(this.hero, this.collector, cast 192, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.collector);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (this.hero.hasSkin("king", null)) {
            this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Oh... Je vois que vous avez retrouvé votre enveloppe originelle.", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("ohYes", null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1000, null);
        } else {
            this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Bienvenue mon lugubre ami !", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("heyIdle", null, null).reverse().play("hey", 99999, true);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1000, null);
            this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("heyIdle", null, null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.cureMachine);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Voici le Catalyseur, mon... je veux dire, notre dernier espoir.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.25;
        if (var6 == null) {
            var6 = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(var6, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        var var32: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var14: CdInst = cd2._getCdObject(159383552);
        if (var14 != null && var32 < var14.frames && false) {
        } else {
            if (var32 <= 0.0) {
                if (var14 != null) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var14 != null) {
                    var14.frames = var32;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var32));
                }
            }
            if (null != null) {
                if (var32 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var49 = cd2._getCdObject(159383552);
                    if (var49 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var49.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(16777215, 1.0, 0.4, 0.1, 0.5, null);
    }, 0, null);
        this.cm.__add(function() {
        var cureMachineFocusTop: en.FocusEntity = this.cureMachine.focusTop;
        var cureMachineFocusTop2: en.FocusEntity = this.cureMachine.focusTop;
        pr.Game.ME.curLevel.viewport.goTo((cureMachineFocusTop.cx + cureMachineFocusTop.xr) * 24.0, (cureMachineFocusTop2.cy + cureMachineFocusTop2.yr) * 24.0 - cureMachineFocusTop2.hei * 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.15;
        if (var6 == null) {
            var6 = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(var6, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        var var32: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var14: CdInst = cd2._getCdObject(159383552);
        if (var14 != null && var32 < var14.frames && false) {
        } else {
            if (var32 <= 0.0) {
                if (var14 != null) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var14 != null) {
                    var14.frames = var32;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var32));
                }
            }
            if (null != null) {
                if (var32 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var49 = cd2._getCdObject(159383552);
                    if (var49 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var49.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.set_zoom(1.5);
        curLevelViewport.updateSizes();
    
        }, 0, null);
        this.cm.__add(function() {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var cureMachineFocusTop: en.FocusEntity = this.cureMachine.focusTop;
        var cureMachineFocusTop2: en.FocusEntity = this.cureMachine.focusTop;
        var var14: Float = cureMachineFocusTop.cx + cureMachineFocusTop.xr;
        curLevelViewport.x = curLevelViewport.tx = var14 * 24.0;
        var var20: Float = cureMachineFocusTop2.cy + cureMachineFocusTop2.yr;
        var var24: Float = cureMachineFocusTop2.hei * 0.5;
        curLevelViewport.y = curLevelViewport.ty = var20 * 24.0 - var24;
        curLevelViewport.dx = curLevelViewport.dy = 0.0;
        curLevelViewport.updateRealPos();
        curLevelViewport.oldRealX = curLevelViewport.realX;
        curLevelViewport.oldRealY = curLevelViewport.realY;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function() {
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var var54: (Void -> Float);
        var var56: ((Float) -> Void);
        var var86: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var viewportX: Float = pr.Game.ME.curLevel.viewport.x;
        var cureMachineFocusBot: en.FocusEntity = this.cureMachine.focusBot;
        var var49: Float = (cureMachineFocusBot.cy + cureMachineFocusBot.yr) * 24.0 - cureMachineFocusBot.hei * 0.5;
        var tw2: Tweenie = curLevelViewport.tw;
        var var16: (Void -> Dynamic) = () -> curLevelViewport.realX;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (curLevelViewport).realX = cast(var1, Float);
    
        };
        var19 = var18;
        tw2.create_(var17, var19, null, viewportX, null, cast 3000);
        var tw3: Tweenie = curLevelViewport.tw;
        var var53: (Void -> Dynamic) = () -> curLevelViewport.realY;
        if (var53 == null) {
            var54 = null;
        } else {
            var54 = () -> cast(var53(), Float);
        }
        var var55: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (curLevelViewport).realY = cast(var1, Float);
    
        };
        var56 = var55;
        tw3.create_(var54, var56, null, var49, null, cast 3000);
        var cd2: Cooldown = curLevelViewport.cd;
        var var69: Float = Math.ffloor(3.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var29: CdInst = cd2._getCdObject(155189248);
        if (var29 != null && var69 < var29.frames && false) {
        } else {
            if (var69 <= 0.0) {
                if (var29 != null) {
                    cd2.cdList.remove(var29);
                    var29.frames = 0.0;
                    var29.cb = null;
                    cd2.fastCheck.remove(var29.k);
                }
            } else {
                cd2.fastCheck.set(155189248, true);
                if (var29 != null) {
                    var29.frames = var69;
                } else {
                    cd2.cdList.push(new CdInst(155189248, var69));
                }
            }
            if (null != null) {
                if (var69 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var86 = cd2._getCdObject(155189248);
                    if (var86 == null) {
                        throw 'cannot bind onComplete(${155189248}): cooldown ${155189248} isn\'t running';
                    }
                    var86.cb = null;
                }
            }
        }
        curLevelViewport.goTo(viewportX, var49, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 3000, null);
        this.cm.__add(function(): Void {

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(var6, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        var var32: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var14: CdInst = cd2._getCdObject(159383552);
        if (var14 != null && var32 < var14.frames && false) {
        } else {
            if (var32 <= 0.0) {
                if (var14 != null) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var14 != null) {
                    var14.frames = var32;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var32));
                }
            }
            if (null != null) {
                if (var32 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var49 = cd2._getCdObject(159383552);
                    if (var49 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var49.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {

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
        tw2.create_(var8, var10, null, 1.3, null, 1500.0).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        pr.Game.ME.curLevel.viewport.goTo((arg0Hero.cx + arg0Hero.xr) * 24.0 + 100.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5 - 50.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2500, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (var12 in cd2.cdList) {
            if (var12.k == 159383552) {
                cd2.cdList.remove(var12);
                var12.frames = 0.0;
                var12.cb = null;
                cd2.fastCheck.remove(var12.k);
                break;
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Combien d'aberrations avez-vous fait disparaître cette fois ? Combien de Cellules m’avez-vous amenées ?", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.cureMachine);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Auriez-vous l’amabilité de les déposer dans le Catalyseur, s’il vous plaît ?", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(this.hero, this.collector, cast 120, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        var var44: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        var var28: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(159383552);
        if (var11 != null && var28 < var11.frames && false) {
        } else {
            if (var28 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var11 != null) {
                    var11.frames = var28;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var28));
                }
            }
            if (null != null) {
                if (var28 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var44 = cd2._getCdObject(159383552);
                    if (var44 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var44.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x + 50.0, pr.Game.ME.curLevel.viewport.y - 40.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/cine/rtc_collector_cells_load.wav", hxd.res.Sound) : hxd.res.Sound), this.hero.get_headX(), this.hero.get_headY() - 48.0, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("carryItem", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(176160768);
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
                arg0Cd.fastCheck.set(176160768, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(176160768, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(176160768);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${176160768}): cooldown ${176160768} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 5.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        for (c in cells) {
            this.cm.__add(function(): Void {

        var headX: Float = this.hero.get_headX();
        var var11: Float = this.hero.get_headY() - 48.0;
        c.posChanged = true;
        c.x = headX;
        c.posChanged = true;
        c.y = var11;
    
        }, 0, null);
            this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw5: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> c.cellScale;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> c.cellScale = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw5, var5, var7, null, 1.0, 200.0);
        _tween.end(function() {
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        var var45: (Void -> Float);
        var var47: ((Float) -> Void);
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/cine/upgrade_invest.wav", hxd.res.Sound) : hxd.res.Sound), c.x, c.y, null, null, null);
        var tw3: Tweenie = this.tw;
        var var20: (Void -> Dynamic) = () -> c.x;
        if (var20 == null) {
            var21 = null;
        } else {
            var21 = () -> cast(var20(), Float);
        }
        var var22: ((Dynamic) -> Void) = function(this_: Dynamic) {
        c.posChanged = true;
        c.x = cast(this_, Float);
        };
        var23 = var22;
        var _tween: Tween = Tweenie.inlineL357(tw3, var21, var23, null, posCureMachineHole.x, (0.1 + Math.random() * 0.1) * 1000.0);
        var tw4: Tweenie = this.tw;
        var var44: (Void -> Dynamic) = () -> c.y;
        if (var44 == null) {
            var45 = null;
        } else {
            var45 = () -> cast(var44(), Float);
        }
        var var46: ((Dynamic) -> Void) = function(this_: Dynamic) {
        c.posChanged = true;
        c.y = cast(this_, Float);
        };
        var47 = var46;
        _tween = Tweenie.inlineL357(tw4, var45, var47, null, posCureMachineHole.y, (0.1 + Math.random() * 0.1) * 1000.0);
        _tween.end(function() {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> c.cellScale;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> c.cellScale = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 200.0);
        _tween.end(function() {
        if (c != null && c.parent != null) {
            c.parent.removeChild(c);
        }
        });
        });
    });
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 20, null);
        }
        this.cm.__add(function(): Void {

    
        }, 700, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (var12 in cd2.cdList) {
            if (var12.k == 159383552) {
                cd2.cdList.remove(var12);
                var12.frames = 0.0;
                var12.cb = null;
                cd2.fastCheck.remove(var12.k);
                break;
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 0.3);
    }, 0, null);
        this.cm.__add(function() {
        var tw2: Tweenie;
        var var21: (Void -> Dynamic);
        var var22: (Void -> Float);
        var var23: ((Dynamic) -> Void);
        var var24: ((Float) -> Void);
        var tw3: Tweenie;
        var var51: (Void -> Dynamic);
        var var52: (Void -> Float);
        var var53: ((Dynamic) -> Void);
        var var54: ((Float) -> Void);
        var tw4: Tweenie;
        var var89: (Void -> Dynamic);
        var var90: (Void -> Float);
        var var91: ((Dynamic) -> Void);
        var var92: ((Float) -> Void);
        var tw5: Tweenie;
        var var102: (Void -> Dynamic);
        var var103: (Void -> Float);
        var cureMachine2: ((Dynamic) -> Void);
        var var105: ((Float) -> Void);
        var cd2: tool.Cooldown;
        var var119: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var var3: en.inter.CMState = en.inter.CMState.LockHole;
        arg0CureMachine.state = var3;
        if (var3 == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var audioTmp3 = arg0CureMachine._level.lAudio;
            var loaderTmp3 = hxd.Res.get_loader();
            audioTmp3.playEventAt((cast loaderTmp3.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound) : hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (var3 == en.inter.CMState.EmptyBigTank) {
                tw2 = arg0CureMachine.tw;
                var21 = () -> arg0CureMachine.frontBlue.alpha;
                if (var21 == null) {
                    var22 = null;
                } else {
                    var22 = () -> cast(var21(), Float);
                }
                var23 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontBlue.alpha = cast(var1, Float);
    
        };
                var24 = var23;
                tw2.create_(var22, var24, null, 0.0, null, cast 4000);
                tw3 = arg0CureMachine.tw;
                var51 = () -> arg0CureMachine.frontSmallBlue.alpha;
                if (var51 == null) {
                    var52 = null;
                } else {
                    var52 = () -> cast(var51(), Float);
                }
                var53 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                var54 = var53;
                tw3.create_(var52, var54, null, 1.0, null, cast 4000);
                var audioTmp4 = arg0CureMachine._level.lAudio;
                var loaderTmp4 = hxd.Res.get_loader();
                audioTmp4.playEventAt((cast loaderTmp4.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (var3 == en.inter.CMState.EmptyLittleTank) {
                    tw4 = arg0CureMachine.tw;
                    var89 = () -> arg0CureMachine.frontSmallBlue.alpha;
                    if (var89 == null) {
                        var90 = null;
                    } else {
                        var90 = () -> cast(var89(), Float);
                    }
                    var91 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                    var92 = var91;
                    tw4.create_(var90, var92, null, 0.0, null, cast 1000);
                    tw5 = arg0CureMachine.tw;
                    var102 = () -> arg0CureMachine.smallTankFill.scaleY;
                    if (var102 == null) {
                        var103 = null;
                    } else {
                        var103 = () -> cast(var102(), Float);
                    }
                    cureMachine2 = function(var1: Dynamic): Void {

        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.posChanged = true;
        arg0SmallTankFill.scaleY = cast(var1, Float);
    
        };
                    var105 = cureMachine2;
                    tw5.create_(var103, var105, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    cd2 = arg0CureMachine.cd;
                    var119 = Math.ffloor(arg0CureMachine.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(536870912);
                    if (get2 != null && var119 < get2.frames && false) {
                    } else {
                        if (var119 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var119;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(536870912, var119);
                                cd2.fastCheck.set(536870912, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    arg0CureMachine.delayer.addS(null, function(): Void {

        var play2: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play2.genSpeed = 0.1;
        play2.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
    
        }, 0.35);
                } else {
                    if (var3 == en.inter.CMState.WaitFinal) {
                        arg0CureMachine.onSkip();
                    }
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function() {
        var tw2: Tweenie;
        var var21: (Void -> Dynamic);
        var var22: (Void -> Float);
        var var23: ((Dynamic) -> Void);
        var var24: ((Float) -> Void);
        var tw3: Tweenie;
        var var51: (Void -> Dynamic);
        var var52: (Void -> Float);
        var var53: ((Dynamic) -> Void);
        var var54: ((Float) -> Void);
        var tw4: Tweenie;
        var var89: (Void -> Dynamic);
        var var90: (Void -> Float);
        var var91: ((Dynamic) -> Void);
        var var92: ((Float) -> Void);
        var tw5: Tweenie;
        var var102: (Void -> Dynamic);
        var var103: (Void -> Float);
        var cureMachine2: ((Dynamic) -> Void);
        var var105: ((Float) -> Void);
        var cd2: tool.Cooldown;
        var var119: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var var3: en.inter.CMState = en.inter.CMState.ShakeSteam;
        arg0CureMachine.state = var3;
        if (var3 == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var audioTmp5 = arg0CureMachine._level.lAudio;
            var loaderTmp5 = hxd.Res.get_loader();
            audioTmp5.playEventAt((cast loaderTmp5.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound) : hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (var3 == en.inter.CMState.EmptyBigTank) {
                tw2 = arg0CureMachine.tw;
                var21 = () -> arg0CureMachine.frontBlue.alpha;
                if (var21 == null) {
                    var22 = null;
                } else {
                    var22 = () -> cast(var21(), Float);
                }
                var23 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontBlue.alpha = cast(var1, Float);
    
        };
                var24 = var23;
                tw2.create_(var22, var24, null, 0.0, null, cast 4000);
                tw3 = arg0CureMachine.tw;
                var51 = () -> arg0CureMachine.frontSmallBlue.alpha;
                if (var51 == null) {
                    var52 = null;
                } else {
                    var52 = () -> cast(var51(), Float);
                }
                var53 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                var54 = var53;
                tw3.create_(var52, var54, null, 1.0, null, cast 4000);
                var audioTmp6 = arg0CureMachine._level.lAudio;
                var loaderTmp6 = hxd.Res.get_loader();
                audioTmp6.playEventAt((cast loaderTmp6.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (var3 == en.inter.CMState.EmptyLittleTank) {
                    tw4 = arg0CureMachine.tw;
                    var89 = () -> arg0CureMachine.frontSmallBlue.alpha;
                    if (var89 == null) {
                        var90 = null;
                    } else {
                        var90 = () -> cast(var89(), Float);
                    }
                    var91 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                    var92 = var91;
                    tw4.create_(var90, var92, null, 0.0, null, cast 1000);
                    tw5 = arg0CureMachine.tw;
                    var102 = () -> arg0CureMachine.smallTankFill.scaleY;
                    if (var102 == null) {
                        var103 = null;
                    } else {
                        var103 = () -> cast(var102(), Float);
                    }
                    cureMachine2 = function(var1: Dynamic): Void {

        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.posChanged = true;
        arg0SmallTankFill.scaleY = cast(var1, Float);
    
        };
                    var105 = cureMachine2;
                    tw5.create_(var103, var105, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    cd2 = arg0CureMachine.cd;
                    var119 = Math.ffloor(arg0CureMachine.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(536870912);
                    if (get2 != null && var119 < get2.frames && false) {
                    } else {
                        if (var119 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var119;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(536870912, var119);
                                cd2.fastCheck.set(536870912, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    arg0CureMachine.delayer.addS(null, function(): Void {

        var play2: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play2.genSpeed = 0.1;
        play2.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
    
        }, 0.35);
                } else {
                    if (var3 == en.inter.CMState.WaitFinal) {
                        arg0CureMachine.onSkip();
                    }
                }
            }
        }
    }, 0, null);
        this.cm.__add(function() {
        var cureMachineFocusHole: en.FocusEntity = this.cureMachine.focusHole;
        var cureMachineFocusHole2: en.FocusEntity = this.cureMachine.focusHole;
        pr.Game.ME.curLevel.viewport.goTo((cureMachineFocusHole.cx + cureMachineFocusHole.xr) * 24.0, (cureMachineFocusHole2.cy + cureMachineFocusHole2.yr) * 24.0 - cureMachineFocusHole2.hei * 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {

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
        tw2.create_(var8, var10, null, 1.0, null, cast 1000).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 4.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 3000, null);
        this.cm.__add(function(): Void {

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(var6, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        var var32: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var14: CdInst = cd2._getCdObject(159383552);
        if (var14 != null && var32 < var14.frames && false) {
        } else {
            if (var32 <= 0.0) {
                if (var14 != null) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var14 != null) {
                    var14.frames = var32;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var32));
                }
            }
            if (null != null) {
                if (var32 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var49 = cd2._getCdObject(159383552);
                    if (var49 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var49.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Tout repose sur cette machine, celle qui devrait élaborer... La Panacée.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (var12 in cd2.cdList) {
            if (var12.k == 159383552) {
                cd2.cdList.remove(var12);
                var12.frames = 0.0;
                var12.cb = null;
                cd2.fastCheck.remove(var12.k);
                break;
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Avez-vous déjà entendu parler de ce mythe ? Le remède à tout les maux...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "...distillé à partir de l’essence même de la vie.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("idleThink", null, null).reverse().onEnd(() -> this.cm.signal("anim"));
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "anim");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("no", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.cureMachine);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {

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
        tw2.create_(var8, var10, null, 1.5, null, cast 3000).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.2;
        if (var6 == null) {
            var6 = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(var6, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        var var32: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var14: CdInst = cd2._getCdObject(159383552);
        if (var14 != null && var32 < var14.frames && false) {
        } else {
            if (var32 <= 0.0) {
                if (var14 != null) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var14 != null) {
                    var14.frames = var32;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var32));
                }
            }
            if (null != null) {
                if (var32 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var49 = cd2._getCdObject(159383552);
                    if (var49 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var49.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function() {
        var arg0Collector: en.inter.npc.Collector = this.collector;
        var arg0Collector2: en.inter.npc.Collector = this.collector;
        pr.Game.ME.curLevel.viewport.goTo((arg0Collector.cx + arg0Collector.xr) * 24.0, (arg0Collector2.cy + arg0Collector2.yr) * 24.0 - arg0Collector2.hei * 0.5, null);
    }, 0, null);
        this.cm.__add(function() {
        var tw2: Tweenie;
        var var21: (Void -> Dynamic);
        var var22: (Void -> Float);
        var var23: ((Dynamic) -> Void);
        var var24: ((Float) -> Void);
        var tw3: Tweenie;
        var var51: (Void -> Dynamic);
        var var52: (Void -> Float);
        var var53: ((Dynamic) -> Void);
        var var54: ((Float) -> Void);
        var tw4: Tweenie;
        var var89: (Void -> Dynamic);
        var var90: (Void -> Float);
        var var91: ((Dynamic) -> Void);
        var var92: ((Float) -> Void);
        var tw5: Tweenie;
        var var102: (Void -> Dynamic);
        var var103: (Void -> Float);
        var cureMachine2: ((Dynamic) -> Void);
        var var105: ((Float) -> Void);
        var cd2: tool.Cooldown;
        var var119: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var var3: en.inter.CMState = en.inter.CMState.EmptyBigTank;
        arg0CureMachine.state = var3;
        if (var3 == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var audioTmp7 = arg0CureMachine._level.lAudio;
            var loaderTmp7 = hxd.Res.get_loader();
            audioTmp7.playEventAt((cast loaderTmp7.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound) : hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (var3 == en.inter.CMState.EmptyBigTank) {
                tw2 = arg0CureMachine.tw;
                var21 = () -> arg0CureMachine.frontBlue.alpha;
                if (var21 == null) {
                    var22 = null;
                } else {
                    var22 = () -> cast(var21(), Float);
                }
                var23 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontBlue.alpha = cast(var1, Float);
    
        };
                var24 = var23;
                tw2.create_(var22, var24, null, 0.0, null, cast 4000);
                tw3 = arg0CureMachine.tw;
                var51 = () -> arg0CureMachine.frontSmallBlue.alpha;
                if (var51 == null) {
                    var52 = null;
                } else {
                    var52 = () -> cast(var51(), Float);
                }
                var53 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                var54 = var53;
                tw3.create_(var52, var54, null, 1.0, null, cast 4000);
                var audioTmp8 = arg0CureMachine._level.lAudio;
                var loaderTmp8 = hxd.Res.get_loader();
                audioTmp8.playEventAt((cast loaderTmp8.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (var3 == en.inter.CMState.EmptyLittleTank) {
                    tw4 = arg0CureMachine.tw;
                    var89 = () -> arg0CureMachine.frontSmallBlue.alpha;
                    if (var89 == null) {
                        var90 = null;
                    } else {
                        var90 = () -> cast(var89(), Float);
                    }
                    var91 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                    var92 = var91;
                    tw4.create_(var90, var92, null, 0.0, null, cast 1000);
                    tw5 = arg0CureMachine.tw;
                    var102 = () -> arg0CureMachine.smallTankFill.scaleY;
                    if (var102 == null) {
                        var103 = null;
                    } else {
                        var103 = () -> cast(var102(), Float);
                    }
                    cureMachine2 = function(var1: Dynamic): Void {

        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.posChanged = true;
        arg0SmallTankFill.scaleY = cast(var1, Float);
    
        };
                    var105 = cureMachine2;
                    tw5.create_(var103, var105, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    cd2 = arg0CureMachine.cd;
                    var119 = Math.ffloor(arg0CureMachine.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(536870912);
                    if (get2 != null && var119 < get2.frames && false) {
                    } else {
                        if (var119 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var119;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(536870912, var119);
                                cd2.fastCheck.set(536870912, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    arg0CureMachine.delayer.addS(null, function(): Void {

        var play2: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play2.genSpeed = 0.1;
        play2.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
    
        }, 0.35);
                } else {
                    if (var3 == en.inter.CMState.WaitFinal) {
                        arg0CureMachine.onSkip();
                    }
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 3.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "endCellsTransfert");
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (var12 in cd2.cdList) {
            if (var12.k == 159383552) {
                cd2.cdList.remove(var12);
                var12.frames = 0.0;
                var12.cb = null;
                cd2.fastCheck.remove(var12.k);
                break;
            }
        }
    
        }, 0, null);
        this.cm.__add(function() {
        var tw2: Tweenie;
        var var21: (Void -> Dynamic);
        var var22: (Void -> Float);
        var var23: ((Dynamic) -> Void);
        var var24: ((Float) -> Void);
        var tw3: Tweenie;
        var var51: (Void -> Dynamic);
        var var52: (Void -> Float);
        var var53: ((Dynamic) -> Void);
        var var54: ((Float) -> Void);
        var tw4: Tweenie;
        var var89: (Void -> Dynamic);
        var var90: (Void -> Float);
        var var91: ((Dynamic) -> Void);
        var var92: ((Float) -> Void);
        var tw5: Tweenie;
        var var102: (Void -> Dynamic);
        var var103: (Void -> Float);
        var cureMachine2: ((Dynamic) -> Void);
        var var105: ((Float) -> Void);
        var cd2: tool.Cooldown;
        var var119: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var var3: en.inter.CMState = en.inter.CMState.Wait1;
        arg0CureMachine.state = var3;
        if (var3 == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var audioTmp9 = arg0CureMachine._level.lAudio;
            var loaderTmp9 = hxd.Res.get_loader();
            audioTmp9.playEventAt((cast loaderTmp9.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound) : hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (var3 == en.inter.CMState.EmptyBigTank) {
                tw2 = arg0CureMachine.tw;
                var21 = () -> arg0CureMachine.frontBlue.alpha;
                if (var21 == null) {
                    var22 = null;
                } else {
                    var22 = () -> cast(var21(), Float);
                }
                var23 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontBlue.alpha = cast(var1, Float);
    
        };
                var24 = var23;
                tw2.create_(var22, var24, null, 0.0, null, cast 4000);
                tw3 = arg0CureMachine.tw;
                var51 = () -> arg0CureMachine.frontSmallBlue.alpha;
                if (var51 == null) {
                    var52 = null;
                } else {
                    var52 = () -> cast(var51(), Float);
                }
                var53 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                var54 = var53;
                tw3.create_(var52, var54, null, 1.0, null, cast 4000);
                var audioTmp10 = arg0CureMachine._level.lAudio;
                var loaderTmp10 = hxd.Res.get_loader();
                audioTmp10.playEventAt((cast loaderTmp10.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (var3 == en.inter.CMState.EmptyLittleTank) {
                    tw4 = arg0CureMachine.tw;
                    var89 = () -> arg0CureMachine.frontSmallBlue.alpha;
                    if (var89 == null) {
                        var90 = null;
                    } else {
                        var90 = () -> cast(var89(), Float);
                    }
                    var91 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                    var92 = var91;
                    tw4.create_(var90, var92, null, 0.0, null, cast 1000);
                    tw5 = arg0CureMachine.tw;
                    var102 = () -> arg0CureMachine.smallTankFill.scaleY;
                    if (var102 == null) {
                        var103 = null;
                    } else {
                        var103 = () -> cast(var102(), Float);
                    }
                    cureMachine2 = function(var1: Dynamic): Void {

        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.posChanged = true;
        arg0SmallTankFill.scaleY = cast(var1, Float);
    
        };
                    var105 = cureMachine2;
                    tw5.create_(var103, var105, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    cd2 = arg0CureMachine.cd;
                    var119 = Math.ffloor(arg0CureMachine.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(536870912);
                    if (get2 != null && var119 < get2.frames && false) {
                    } else {
                        if (var119 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var119;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(536870912, var119);
                                cd2.fastCheck.set(536870912, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    arg0CureMachine.delayer.addS(null, function(): Void {

        var play2: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play2.genSpeed = 0.1;
        play2.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
    
        }, 0.35);
                } else {
                    if (var3 == en.inter.CMState.WaitFinal) {
                        arg0CureMachine.onSkip();
                    }
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Enfin, à en croire les écrits des Premiers Alchimistes.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Des histoires absurdes imaginées par de vieux séniles. Des contes pour enfant crédules...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Dépendance. Perte d’empathie. Soif de violence. Folie. Destruction.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Jouer avec l’essence vitale n’a jamais rien apporté de bénéfique.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.cureMachine);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function() {
        var tw2: Tweenie;
        var var21: (Void -> Dynamic);
        var var22: (Void -> Float);
        var var23: ((Dynamic) -> Void);
        var var24: ((Float) -> Void);
        var tw3: Tweenie;
        var var51: (Void -> Dynamic);
        var var52: (Void -> Float);
        var var53: ((Dynamic) -> Void);
        var var54: ((Float) -> Void);
        var tw4: Tweenie;
        var var89: (Void -> Dynamic);
        var var90: (Void -> Float);
        var var91: ((Dynamic) -> Void);
        var var92: ((Float) -> Void);
        var tw5: Tweenie;
        var var102: (Void -> Dynamic);
        var var103: (Void -> Float);
        var cureMachine2: ((Dynamic) -> Void);
        var var105: ((Float) -> Void);
        var cd2: tool.Cooldown;
        var var119: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var var3: en.inter.CMState = en.inter.CMState.EmptyLittleTank;
        arg0CureMachine.state = var3;
        if (var3 == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var audioTmp11 = arg0CureMachine._level.lAudio;
            var loaderTmp11 = hxd.Res.get_loader();
            audioTmp11.playEventAt((cast loaderTmp11.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound) : hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (var3 == en.inter.CMState.EmptyBigTank) {
                tw2 = arg0CureMachine.tw;
                var21 = () -> arg0CureMachine.frontBlue.alpha;
                if (var21 == null) {
                    var22 = null;
                } else {
                    var22 = () -> cast(var21(), Float);
                }
                var23 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontBlue.alpha = cast(var1, Float);
    
        };
                var24 = var23;
                tw2.create_(var22, var24, null, 0.0, null, cast 4000);
                tw3 = arg0CureMachine.tw;
                var51 = () -> arg0CureMachine.frontSmallBlue.alpha;
                if (var51 == null) {
                    var52 = null;
                } else {
                    var52 = () -> cast(var51(), Float);
                }
                var53 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                var54 = var53;
                tw3.create_(var52, var54, null, 1.0, null, cast 4000);
                var audioTmp12 = arg0CureMachine._level.lAudio;
                var loaderTmp12 = hxd.Res.get_loader();
                audioTmp12.playEventAt((cast loaderTmp12.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (var3 == en.inter.CMState.EmptyLittleTank) {
                    tw4 = arg0CureMachine.tw;
                    var89 = () -> arg0CureMachine.frontSmallBlue.alpha;
                    if (var89 == null) {
                        var90 = null;
                    } else {
                        var90 = () -> cast(var89(), Float);
                    }
                    var91 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                    var92 = var91;
                    tw4.create_(var90, var92, null, 0.0, null, cast 1000);
                    tw5 = arg0CureMachine.tw;
                    var102 = () -> arg0CureMachine.smallTankFill.scaleY;
                    if (var102 == null) {
                        var103 = null;
                    } else {
                        var103 = () -> cast(var102(), Float);
                    }
                    cureMachine2 = function(var1: Dynamic): Void {

        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.posChanged = true;
        arg0SmallTankFill.scaleY = cast(var1, Float);
    
        };
                    var105 = cureMachine2;
                    tw5.create_(var103, var105, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    cd2 = arg0CureMachine.cd;
                    var119 = Math.ffloor(arg0CureMachine.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(536870912);
                    if (get2 != null && var119 < get2.frames && false) {
                    } else {
                        if (var119 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var119;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(536870912, var119);
                                cd2.fastCheck.set(536870912, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    arg0CureMachine.delayer.addS(null, function(): Void {

        var play2: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play2.genSpeed = 0.1;
        play2.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
    
        }, 0.35);
                } else {
                    if (var3 == en.inter.CMState.WaitFinal) {
                        arg0CureMachine.onSkip();
                    }
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "potionFill");
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var cureMachineCd: tool.Cooldown = this.cureMachine.cd;
        var var20: Float = Math.ffloor(0.01 * this.cureMachine.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cureMachineCd.fastCheck.get(536870912);
        if (get2 != null && var20 < get2.frames && false) {
        } else {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cureMachineCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    cureMachineCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(536870912, var20);
                    cureMachineCd.fastCheck.set(536870912, cdInst);
                    cureMachineCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_ping.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 700, null);
        this.cm.__add(function() {
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_loop.wav", hxd.res.Sound) : hxd.res.Sound);
        var arg0Collector: en.inter.npc.Collector = this.collector;
        var arg0Collector2: en.inter.npc.Collector = this.collector;
        curLevelLAudio.playEventAt(loadCache2, (arg0Collector.cx + arg0Collector.xr) * 24.0, (arg0Collector2.cy + arg0Collector2.yr) * 24.0 - arg0Collector2.hei * 0.5, null, null, null).holdWhile(() -> !this.destroyed, true, 0.0, null);
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.collector.spr.get_anim().play("npcCollectorTake", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.25;
        }
        play2.onEnd(() -> this.cm.signal("anim"));
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "anim");
        this.cm.__add(function() {
        var tw2: Tweenie;
        var var21: (Void -> Dynamic);
        var var22: (Void -> Float);
        var var23: ((Dynamic) -> Void);
        var var24: ((Float) -> Void);
        var tw3: Tweenie;
        var var51: (Void -> Dynamic);
        var var52: (Void -> Float);
        var var53: ((Dynamic) -> Void);
        var var54: ((Float) -> Void);
        var tw4: Tweenie;
        var var89: (Void -> Dynamic);
        var var90: (Void -> Float);
        var var91: ((Dynamic) -> Void);
        var var92: ((Float) -> Void);
        var tw5: Tweenie;
        var var102: (Void -> Dynamic);
        var var103: (Void -> Float);
        var cureMachine2: ((Dynamic) -> Void);
        var var105: ((Float) -> Void);
        var cd2: tool.Cooldown;
        var var119: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var var3: en.inter.CMState = en.inter.CMState.WaitFinal;
        arg0CureMachine.state = var3;
        if (var3 == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var audioTmp13 = arg0CureMachine._level.lAudio;
            var loaderTmp13 = hxd.Res.get_loader();
            audioTmp13.playEventAt((cast loaderTmp13.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound) : hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (var3 == en.inter.CMState.EmptyBigTank) {
                tw2 = arg0CureMachine.tw;
                var21 = () -> arg0CureMachine.frontBlue.alpha;
                if (var21 == null) {
                    var22 = null;
                } else {
                    var22 = () -> cast(var21(), Float);
                }
                var23 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontBlue.alpha = cast(var1, Float);
    
        };
                var24 = var23;
                tw2.create_(var22, var24, null, 0.0, null, cast 4000);
                tw3 = arg0CureMachine.tw;
                var51 = () -> arg0CureMachine.frontSmallBlue.alpha;
                if (var51 == null) {
                    var52 = null;
                } else {
                    var52 = () -> cast(var51(), Float);
                }
                var53 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                var54 = var53;
                tw3.create_(var52, var54, null, 1.0, null, cast 4000);
                var audioTmp14 = arg0CureMachine._level.lAudio;
                var loaderTmp14 = hxd.Res.get_loader();
                audioTmp14.playEventAt((cast loaderTmp14.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (var3 == en.inter.CMState.EmptyLittleTank) {
                    tw4 = arg0CureMachine.tw;
                    var89 = () -> arg0CureMachine.frontSmallBlue.alpha;
                    if (var89 == null) {
                        var90 = null;
                    } else {
                        var90 = () -> cast(var89(), Float);
                    }
                    var91 = function(var1: Dynamic): Void {

        (arg0CureMachine).frontSmallBlue.alpha = cast(var1, Float);
    
        };
                    var92 = var91;
                    tw4.create_(var90, var92, null, 0.0, null, cast 1000);
                    tw5 = arg0CureMachine.tw;
                    var102 = () -> arg0CureMachine.smallTankFill.scaleY;
                    if (var102 == null) {
                        var103 = null;
                    } else {
                        var103 = () -> cast(var102(), Float);
                    }
                    cureMachine2 = function(var1: Dynamic): Void {

        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.posChanged = true;
        arg0SmallTankFill.scaleY = cast(var1, Float);
    
        };
                    var105 = cureMachine2;
                    tw5.create_(var103, var105, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    cd2 = arg0CureMachine.cd;
                    var119 = Math.ffloor(arg0CureMachine.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(536870912);
                    if (get2 != null && var119 < get2.frames && false) {
                    } else {
                        if (var119 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var119;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(536870912, var119);
                                cd2.fastCheck.set(536870912, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    arg0CureMachine.delayer.addS(null, function(): Void {

        var play2: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play2.genSpeed = 0.1;
        play2.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
    
        }, 0.35);
                } else {
                    if (var3 == en.inter.CMState.WaitFinal) {
                        arg0CureMachine.onSkip();
                    }
                }
            }
        }
    }, 0, null);
        this.cm.__add(function() {
        var loop2: AnimManager = this.collector.spr.get_anim().play("npcCollectorIdlePotion", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.25;
        }
    }, 0, null);
        this.cm.__add(function(): Void {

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
        tw2.create_(var8, var10, null, 1.3, null, 500.0).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.collector.lookAt(this.hero);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        pr.Game.ME.curLevel.viewport.goTo((arg0Hero.cx + arg0Hero.xr) * 24.0 + 75.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5 - 50.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Seulement... J’ai déjà écumé chaque recoin de l’île, plongé mes mains dans les entrailles des morts...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "...et disséqué les vivants. Peu furent volontaires, tous m'ont supplié d'arrêter.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function() {
        var loop2: AnimManager = this.collector.spr.get_anim().play("npcCollectorIdlePotionUp", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.25;
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Est-ce là le seul espoir qu'il me reste ? De vieux contes et légendes ?", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.collector.say(GetText.inlineL113(Lang.t, "Pathétique...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.collector.spr.get_anim().play("npcCollectorDrink", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.25;
        }
        play2.stopOnLastFrame().onEnd(() -> this.cm.signal("anim"));
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp15 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp15 = hxd.Res.get_loader();
        audioTmp15.playEventAt((cast loaderTmp15.loadCache("sfx/cine/rtc_collector_potion_drink.wav", hxd.res.Sound) : hxd.res.Sound), this.collector.get_headX(), this.collector.get_headY(), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.customMask(16777215, 0.35, 0.04, 0.1, 0.15000000000000002, null), 2000, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_white_screen.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 2000, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "anim");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(16777215, 0.35, 0.04, 0.1, 0.15000000000000002, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp16 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp16 = hxd.Res.get_loader();
        audioTmp16.playEvent((cast loaderTmp16.loadCache("sfx/cine/rtc_collector_white_screen.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.collector.spr.get_anim().play("npcCollectorFall", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.25;
        }
        play2.play("npcCollectorFallIdle", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.15;
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp17 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp17 = hxd.Res.get_loader();
        audioTmp17.playEvent((cast loaderTmp17.loadCache("sfx/cine/rtc_collector_fall2.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.bumpAng(Math.PI / 2.0, 0.5), 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.customMask(16777215, 0.35, 0.04, 0.1, 0.15000000000000002, null), 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_white_screen.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {

        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_fall.wav", hxd.res.Sound) : hxd.res.Sound);
        var arg0Collector: en.inter.npc.Collector = (this).collector;
        var arg0Collector2: en.inter.npc.Collector = (this).collector;
        curLevelLAudio.playEventAt(loadCache2, (arg0Collector.cx + arg0Collector.xr) * 24.0, (arg0Collector2.cy + arg0Collector2.yr) * 24.0, null, null, null);
    
        }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.stopTracking();
    }, 0, null);
        if (this.boss != null) {
            this.cm.__add(function(): Void {
        this.boss.setPosCase(this.collector.cx, this.collector.cy - 1, null, null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.collector.destroy();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onDisposeCb = function(): Void {

        this.disableBars();
        new CollectorTransform(function() {
        if (this.boss != null) {
            new StartCollectorFight(this.hero);
        }
    });
        if (onEnd != null) {
            onEnd();
        }
    
        };
    }

    public override function update(): Void {
        super.update();
        var var22: Bool;
        if (this.cd.fastCheck.exists(171966464)) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                var var8: LevelMap;
                if (hero2._level == null) {
                    var8 = null;
                } else {
                    var8 = hero2._level.map;
                }
                if (var8 != null) {
                    var var65: LevelMap;
                    if (hero2._level == null) {
                        var65 = null;
                    } else {
                        var65 = hero2._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var var68: Int;
                    var68 = hero2.cy + 1;
                    var var92: LevelMap;
                    var var94: Int;
                    var var95: Int;
                    if (cx2 < 0 || cx2 >= var65.wid || var68 < 0 || var68 >= var65.hei || var65.collisions[cx2 + var68 * var65.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = hero2.yr;
                        var var12: LevelMap;
                        if (hero2._level == null) {
                            var12 = null;
                        } else {
                            var12 = hero2._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var12.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var22 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var92 = null;
                                } else {
                                    var92 = hero2._level.map;
                                }
                                var94 = hero2.cx;
                                var95 = hero2.cy;
                                var22 = var94 >= 0 && var94 < var92.wid && var95 >= 0 && var95 < var92.hei && var92.collisions[var94 + var95 * var92.wid] & 512 != 0;
                            } else {
                                var22 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var92 = null;
                            } else {
                                var92 = hero2._level.map;
                            }
                            var94 = hero2.cx;
                            var95 = hero2.cy;
                            var22 = var94 >= 0 && var94 < var92.wid && var95 >= 0 && var95 < var92.hei && var92.collisions[var94 + var95 * var92.wid] & 512 != 0;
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
            var22 = false;
        }
        if (var22) {
            var cd2: Cooldown = this.cd;
            for (var28 in cd2.cdList) {
                if (var28.k == 171966464) {
                    cd2.cdList.remove(var28);
                    var28.frames = 0.0;
                    var28.cb = null;
                    cd2.fastCheck.remove(var28.k);
                    break;
                }
            }
            this.cm.signal("onGround");
        }
        if (this.cd.fastCheck.exists(176160768)) {
            pr.Game.ME.curLevel.fx.chargePunchGolem(0, this.hero.get_headX(), this.hero.get_headY() - 48.0, 100.0, Cooldown.inlineL215(1.0, this.cd, 176160768), cast(Text.COLORS.get("CE"), Int));
        }
        var cd3: Cooldown = this.cd;
        var var144: Float = (1.0 + Math.random()) * this.cd.baseFps;
        var var44: Bool;
        if (cd3.fastCheck.exists(180355072)) {
            var44 = true;
        } else {
            var var153: Float = Math.ffloor(var144 * 1000.0) / 1000.0;
            var var156: CdInst = cd3._getCdObject(180355072);
            if (var156 != null && var153 < var156.frames && false) {
            } else {
                if (var153 <= 0.0) {
                    if (var156 != null) {
                        cd3.cdList.remove(var156);
                        var156.frames = 0.0;
                        var156.cb = null;
                        cd3.fastCheck.remove(var156.k);
                    }
                } else {
                    cd3.fastCheck.set(180355072, true);
                    if (var156 != null) {
                        var156.frames = var153;
                    } else {
                        cd3.cdList.push(new CdInst(180355072, var153));
                    }
                }
                if (null != null) {
                    if (var153 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var175: CdInst;
                        var175 = cd3._getCdObject(180355072);
                        if (var175 == null) {
                            throw 'cannot bind onComplete(${180355072}): cooldown ${180355072} isn\'t running';
                        }
                        var175.cb = null;
                    }
                }
            }
            var44 = false;
        }
        if (!var44) {
            var anim: AnimManager = this.collector.spr.get_anim();
            var p: HParticle;
            var var51: AnimManager;
            var var256: en.inter.npc.Collector;
            var var257: en.inter.npc.Collector;
            var var61: AnimManager;
            var var317: en.inter.npc.Collector;
            var var318: en.inter.npc.Collector;
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "npcCollectorIdlePotion") {
                    var collector3: en.inter.npc.Collector;
                    collector3 = this.collector;
                    var collector2: en.inter.npc.Collector;
                    collector2 = this.collector;
                    p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (collector3.cx + collector3.xr) * 24.0 + this.collector.dir * 35, (collector2.cy + collector2.yr) * 24.0 - collector2.hei * 0.5 + 30.0, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                    p.rotation = Math.random() * 6.28;
                } else {
                    var51 = this.collector.spr.get_anim();
                    if (!var51.destroyed && var51.stack.length > 0) {
                        if (var51.stack[0].group == "npcCollectorIdlePotionUp") {
                            var256 = this.collector;
                            var257 = this.collector;
                            p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (var256.cx + var256.xr) * 24.0 + this.collector.dir * 45, (var257.cy + var257.yr) * 24.0 - var257.hei * 0.5, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                            p.rotation = Math.random() * 6.28;
                        } else {
                            var61 = this.collector.spr.get_anim();
                            if (!var61.destroyed && var61.stack.length > 0) {
                                if (var61.stack[0].group == "npcCollectorFallIdle") {
                                    var317 = this.collector;
                                    var318 = this.collector;
                                    p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (var317.cx + var317.xr) * 24.0 + this.collector.dir * 52, (var318.cy + var318.yr) * 24.0 - var318.hei * 0.5 + 50.0, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                                    p.rotation = Math.random() * 6.28;
                                }
                            }
                        }
                    } else {
                        var61 = this.collector.spr.get_anim();
                        if (!var61.destroyed && var61.stack.length > 0) {
                            if (var61.stack[0].group == "npcCollectorFallIdle") {
                                var317 = this.collector;
                                var318 = this.collector;
                                p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (var317.cx + var317.xr) * 24.0 + this.collector.dir * 52, (var318.cy + var318.yr) * 24.0 - var318.hei * 0.5 + 50.0, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                                p.rotation = Math.random() * 6.28;
                            }
                        }
                    }
                }
            } else {
                var51 = this.collector.spr.get_anim();
                if (!var51.destroyed && var51.stack.length > 0) {
                    if (var51.stack[0].group == "npcCollectorIdlePotionUp") {
                        var256 = this.collector;
                        var257 = this.collector;
                        p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (var256.cx + var256.xr) * 24.0 + this.collector.dir * 45, (var257.cy + var257.yr) * 24.0 - var257.hei * 0.5, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                        p.rotation = Math.random() * 6.28;
                    } else {
                        var61 = this.collector.spr.get_anim();
                        if (!var61.destroyed && var61.stack.length > 0) {
                            if (var61.stack[0].group == "npcCollectorFallIdle") {
                                var317 = this.collector;
                                var318 = this.collector;
                                p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (var317.cx + var317.xr) * 24.0 + this.collector.dir * 52, (var318.cy + var318.yr) * 24.0 - var318.hei * 0.5 + 50.0, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                                p.rotation = Math.random() * 6.28;
                            }
                        }
                    }
                } else {
                    var61 = this.collector.spr.get_anim();
                    if (!var61.destroyed && var61.stack.length > 0) {
                        if (var61.stack[0].group == "npcCollectorFallIdle") {
                            var317 = this.collector;
                            var318 = this.collector;
                            p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (var317.cx + var317.xr) * 24.0 + this.collector.dir * 52, (var318.cy + var318.yr) * 24.0 - var318.hei * 0.5 + 50.0, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                            p.rotation = Math.random() * 6.28;
                        }
                    }
                }
            }
        }
    }












































































































}
