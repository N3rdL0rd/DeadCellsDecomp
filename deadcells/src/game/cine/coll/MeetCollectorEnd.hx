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
        var cureMachine: en.inter.CureMachine = this.cureMachine;
        var posCureMachineHole: tool.FPoint = new tool.FPoint(cureMachine.hole.x, cureMachine.hole.y);
        var cells: Array<UpgradeCell> = ([] : Array<UpgradeCell>);
        var c: UpgradeCell;
        for (_ in 0...100) {
            c = new UpgradeCell(pr.Game.ME, true, cast 0, null);
            var me: pr.Game = pr.Game.ME;
            me.curLevel.scroller.addChildAt(c, Const.DP_ROOM_MAIN);
            cells.push(c);
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var smooth_blueGlow: Null<Bool> = null;
            var parent_blueGlow: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var blueGlow: HSprite = new HSprite(Assets.fx, "fxGlowBlue", n);
            if (parent_blueGlow != null) {
                parent_blueGlow.addChild(blueGlow);
            }
            var blueGlowPivot: SpritePivot = blueGlow.pivot;
            blueGlowPivot.centerFactorX = cast(centerFactorX, Float);
            blueGlowPivot.centerFactorY = cast(centerFactorY, Float);
            blueGlowPivot.usingFactor = true;
            blueGlowPivot.isUndefined = false;
            if (smooth_blueGlow != null) {
                blueGlow.smooth = smooth_blueGlow;
            }
            blueGlow.alpha = 0.5;
            blueGlow.blendMode = h2d.BlendMode.Add;
            blueGlow.scaleX = 0.5;
            blueGlow.scaleY = 0.5;
            c.addChildAt(blueGlow, 0);
        }
        this.hero.substractCells(this.hero.cells, true);
        var levelMap: LevelMap;
        if (this.boss != null) {
            this.onSkip = function(): Void {
        pr.Game.ME.curLevel.fx.customMask(0, 1.0, 0.2, 0.1, 0.2, false);
        this.onDisposeCb = null;
        this.closeAllSays();
        pr.Game.ME.delayer.addS(null, function() {
        this.cureMachine.onSkip();
        this.hero.setPosCase(this.collector.cx - 5, this.collector.cy - 1, null, null);
        pr.Game.ME.curLevel.viewport.stopTracking();
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;

        curLevelViewport.tw.terminate_(function(): Dynamic { return curLevelViewport.realX; }, function(realX: Dynamic): Void { curLevelViewport.realX = cast(realX, Float); }, false);
        curLevelViewport.tw.terminate_(function(): Dynamic { return curLevelViewport.realY; }, function(realX: Dynamic): Void { curLevelViewport.realY = cast(realX, Float); }, false);
        var cd2: Cooldown = curLevelViewport.cd;
        for (item2 in cd2.cdList) {
            if (item2.k == 155189248) {
                cd2.cdList.remove(item2);
                item2.frames = 0.0;
                item2.cb = null;
                cd2.fastCheck.remove(item2.k);
                break;
            }
        }
        var curLevelViewport2: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport2.customSlowSpeed = -1.0;
        var cd3: Cooldown = curLevelViewport2.cd;
        for (item3 in cd3.cdList) {
            if (item3.k == 159383552) {
                cd3.cdList.remove(item3);
                item3.frames = 0.0;
                item3.cb = null;
                cd3.fastCheck.remove(item3.k);
                break;
            }
        }
        var curLevelViewport3: Viewport = pr.Game.ME.curLevel.viewport;

        curLevelViewport3.tw.create_(function(): Dynamic { return curLevelViewport3.zoom; }, function(realX: Dynamic): Void { curLevelViewport3.set_zoom(cast(realX, Float)); }, null, 1.0, null, cast 0).update(curLevelViewport3.updateSizes);
        var curLevelViewport4: Viewport = pr.Game.ME.curLevel.viewport;
        var hero3: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        curLevelViewport4.x = curLevelViewport4.tx = (hero3.cx + hero3.xr) * 24.0 + 75.0;
        curLevelViewport4.y = curLevelViewport4.ty = ((hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5) - 50.0;
        curLevelViewport4.dx = curLevelViewport4.dy = 0.0;
        curLevelViewport4.updateRealPos();
        curLevelViewport4.oldRealX = curLevelViewport4.realX;
        curLevelViewport4.oldRealY = curLevelViewport4.realY;
        this.boss.setPosCase(this.collector.cx, this.collector.cy - 1, null, null);
        this.collector.destroy();
        var n2: Int = 0;
        while (true) {
            if (n2 >= cells.length) {
                break;
            }
            var c: UpgradeCell = cells[n2];
            n2++;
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
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(realX: Dynamic): Void { curLevelViewport.set_zoom(cast(realX, Float)); }, null, 1.3, null, 500.0).update(curLevelViewport.updateSizes);
        }, 0, null);
        var hero2: en.Hero = this.hero;
        var levelMap2: LevelMap;
        var flag: Bool;
        if (hero2._level != null) {
            if (hero2._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = hero2._level.map;
            }
            if (levelMap2 != null) {
                var levelMap3: LevelMap;
                var n3: Int;
                var n4: Int;
                flag = (hero2._level == null ? null : hero2._level.map).hasColl(hero2.cx, hero2.cy + 1) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0 || !hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero2._level == null ? null : hero2._level.map); var sx: Int = hero2.cx; var sy: Int = hero2.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; });
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            this.cm.__add(function(): Void {
        var cdInst2: CdInst;
        this.cd._setCd(171966464, 99999.0 * this.cd.baseFps, false, null);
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
        var value: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var customSlowSpeed: Null<Float> = 0.25;
        if (customSlowSpeed == null) {
            customSlowSpeed = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(customSlowSpeed, Float);
        curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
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
        var value: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var customSlowSpeed: Null<Float> = 0.15;
        if (customSlowSpeed == null) {
            customSlowSpeed = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(customSlowSpeed, Float);
        curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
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
        curLevelViewport.x = curLevelViewport.tx = (cureMachineFocusTop.cx + cureMachineFocusTop.xr) * 24.0;
        curLevelViewport.y = curLevelViewport.ty = (cureMachineFocusTop2.cy + cureMachineFocusTop2.yr) * 24.0 - (cureMachineFocusTop2.hei * 0.5);
        curLevelViewport.dx = curLevelViewport.dy = 0.0;
        curLevelViewport.updateRealPos();
        curLevelViewport.oldRealX = curLevelViewport.realX;
        curLevelViewport.oldRealY = curLevelViewport.realY;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 300, null);
        this.cm.__add(function(): Void {
        var cdInst3: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var viewportX: Float = pr.Game.ME.curLevel.viewport.x;
        var cureMachineFocusBot: en.FocusEntity = this.cureMachine.focusBot;
        var value: Float = (cureMachineFocusBot.cy + cureMachineFocusBot.yr) * 24.0 - cureMachineFocusBot.hei * 0.5;

        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.realX; }, function(realX: Dynamic): Void {
        (curLevelViewport).realX = cast(realX, Float);
        }, null, viewportX, null, cast 3000);
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.realY; }, function(realX: Dynamic): Void {
        (curLevelViewport).realY = cast(realX, Float);
        }, null, value, null, cast 3000);
        curLevelViewport.cd._setCd(155189248, 3.0 * curLevelViewport.cd.baseFps, false, null);
        curLevelViewport.goTo(viewportX, value, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 3000, null);
        this.cm.__add(function(): Void {
        var value: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var customSlowSpeed: Null<Float> = 0.5;
        if (customSlowSpeed == null) {
            customSlowSpeed = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(customSlowSpeed, Float);
        curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(realX: Dynamic): Void { curLevelViewport.set_zoom(cast(realX, Float)); }, null, 1.3, null, 1500.0).update(curLevelViewport.updateSizes);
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
        for (item in cd2.cdList) {
            if (item.k == 159383552) {
                cd2.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                cd2.fastCheck.remove(item.k);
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
        var cdInst4: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x + 50.0, pr.Game.ME.curLevel.viewport.y - 40.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "walk");
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEventAt(rtMotion19Loader.loadCache("sfx/cine/rtc_collector_cells_load.wav", hxd.res.Sound), this.hero.get_headX(), this.hero.get_headY() - 48.0, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("carryItem", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        var cdInst2: CdInst;
        this.cd._setCd(176160768, 0.5 * this.cd.baseFps, false, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 5.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        for (c in cells) {
            this.cm.__add(function(): Void {
        var moved20283: Float = this.hero.get_headX();
        var moved20349: Float = (this.hero.get_headY() - 48.0);
        c.x = moved20283;
        c.y = moved20349;
        }, 0, null);
            this.cm.__add(function(): Void {
        var _tween: Tween = this.tw.create_(function(): Dynamic { return c.cellScale; }, function(this_: Dynamic): Void { c.cellScale = cast(this_, Float); }, null, 1.0, null, 200.0);
        _tween.end(function(): Void {
        var rtMotion105Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion105Loader = hxd.Res.get_loader();
        rtMotion105Target.playEventAt(rtMotion105Loader.loadCache("sfx/cine/upgrade_invest.wav", hxd.res.Sound), c.x, c.y, null, null, null);
        var _tween: Tween = this.tw.create_(function(): Dynamic { return c.x; }, function(this_: Dynamic): Void {
        c.x = cast(this_, Float);
        }, null, posCureMachineHole.x, null, (0.1 + Math.random() * 0.1) * 1000.0);

        _tween = this.tw.create_(function(): Dynamic { return c.y; }, function(this_: Dynamic): Void {
        c.y = cast(this_, Float);
        }, null, posCureMachineHole.y, null, (0.1 + Math.random() * 0.1) * 1000.0);
        _tween.end(function() {
        (this.tw.create_(function(): Dynamic { return c.cellScale; }, function(this_: Dynamic): Void { c.cellScale = cast(this_, Float); }, null, 0.0, null, 200.0)).end(function() {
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
        for (item in cd2.cdList) {
            if (item.k == 159383552) {
                cd2.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                cd2.fastCheck.remove(item.k);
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
        this.cm.__add(function(): Void {
        var value2: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var lockHole: en.inter.CMState = en.inter.CMState.LockHole;
        arg0CureMachine.state = lockHole;
        if (lockHole == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var rtMotion1143Target = arg0CureMachine._level.lAudio;
            var rtMotion1143Loader = hxd.Res.get_loader();
            rtMotion1143Target.playEventAt(rtMotion1143Loader.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (lockHole == en.inter.CMState.EmptyBigTank) {
                var tw2: Tweenie = arg0CureMachine.tw;
                tw2.create_(function(): Dynamic { return arg0CureMachine.frontBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 4000);
                var tw3: Tweenie = arg0CureMachine.tw;
                tw3.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 1.0, null, cast 4000);
                var rtMotion2487Target = arg0CureMachine._level.lAudio;
                var rtMotion2487Loader = hxd.Res.get_loader();
                rtMotion2487Target.playEventAt(rtMotion2487Loader.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (lockHole == en.inter.CMState.EmptyLittleTank) {
                    var tw4: Tweenie = arg0CureMachine.tw;
                    tw4.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 1000);
                    var tw5: Tweenie = arg0CureMachine.tw;
                    tw5.create_(function(): Dynamic { return arg0CureMachine.smallTankFill.scaleY; }, function(realX: Dynamic): Void {
        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.scaleY = cast(realX, Float);
        }, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    var cd2: tool.Cooldown = arg0CureMachine.cd;
                    cd2._setF(536870912, arg0CureMachine.cd.baseFps, false);
                    arg0CureMachine.delayer.addS(null, function(): Void {
        var play: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play.genSpeed = 0.1;
        play.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound); }) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
        }, 0.35);
                } else {
                    if (lockHole == en.inter.CMState.WaitFinal) {
                        arg0CureMachine.onSkip();
                    }
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function(): Void {
        var value2: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var lockHole: en.inter.CMState = en.inter.CMState.ShakeSteam;
        arg0CureMachine.state = lockHole;
        if (lockHole == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var rtMotion1145Target = arg0CureMachine._level.lAudio;
            var rtMotion1145Loader = hxd.Res.get_loader();
            rtMotion1145Target.playEventAt(rtMotion1145Loader.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (lockHole == en.inter.CMState.EmptyBigTank) {
                var tw2: Tweenie = arg0CureMachine.tw;
                tw2.create_(function(): Dynamic { return arg0CureMachine.frontBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 4000);
                var tw3: Tweenie = arg0CureMachine.tw;
                tw3.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 1.0, null, cast 4000);
                var rtMotion2489Target = arg0CureMachine._level.lAudio;
                var rtMotion2489Loader = hxd.Res.get_loader();
                rtMotion2489Target.playEventAt(rtMotion2489Loader.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (lockHole == en.inter.CMState.EmptyLittleTank) {
                    var tw4: Tweenie = arg0CureMachine.tw;
                    tw4.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 1000);
                    var tw5: Tweenie = arg0CureMachine.tw;
                    tw5.create_(function(): Dynamic { return arg0CureMachine.smallTankFill.scaleY; }, function(realX: Dynamic): Void {
        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.scaleY = cast(realX, Float);
        }, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    var cd2: tool.Cooldown = arg0CureMachine.cd;
                    cd2._setF(536870912, arg0CureMachine.cd.baseFps, false);
                    arg0CureMachine.delayer.addS(null, function(): Void {
        var play: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play.genSpeed = 0.1;
        play.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound); }) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
        }, 0.35);
                } else {
                    if (lockHole == en.inter.CMState.WaitFinal) {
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
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(realX: Dynamic): Void { curLevelViewport.set_zoom(cast(realX, Float)); }, null, 1.0, null, cast 1000).update(curLevelViewport.updateSizes);
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 4.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 3000, null);
        this.cm.__add(function(): Void {
        var value: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var customSlowSpeed: Null<Float> = 0.5;
        if (customSlowSpeed == null) {
            customSlowSpeed = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(customSlowSpeed, Float);
        curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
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
        for (item in cd2.cdList) {
            if (item.k == 159383552) {
                cd2.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                cd2.fastCheck.remove(item.k);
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
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(realX: Dynamic): Void { curLevelViewport.set_zoom(cast(realX, Float)); }, null, 1.5, null, cast 3000).update(curLevelViewport.updateSizes);
        }, 0, null);
        this.cm.__add(function(): Void {
        var value: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var customSlowSpeed: Null<Float> = 0.2;
        if (customSlowSpeed == null) {
            customSlowSpeed = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(customSlowSpeed, Float);
        curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
        }, 0, null);
        this.cm.__add(function() {
        var arg0Collector: en.inter.npc.Collector = this.collector;
        var arg0Collector2: en.inter.npc.Collector = this.collector;
        pr.Game.ME.curLevel.viewport.goTo((arg0Collector.cx + arg0Collector.xr) * 24.0, (arg0Collector2.cy + arg0Collector2.yr) * 24.0 - arg0Collector2.hei * 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var value2: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var lockHole: en.inter.CMState = en.inter.CMState.EmptyBigTank;
        arg0CureMachine.state = lockHole;
        if (lockHole == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var rtMotion1147Target = arg0CureMachine._level.lAudio;
            var rtMotion1147Loader = hxd.Res.get_loader();
            rtMotion1147Target.playEventAt(rtMotion1147Loader.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (lockHole == en.inter.CMState.EmptyBigTank) {
                var tw2: Tweenie = arg0CureMachine.tw;
                tw2.create_(function(): Dynamic { return arg0CureMachine.frontBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 4000);
                var tw3: Tweenie = arg0CureMachine.tw;
                tw3.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 1.0, null, cast 4000);
                var rtMotion2491Target = arg0CureMachine._level.lAudio;
                var rtMotion2491Loader = hxd.Res.get_loader();
                rtMotion2491Target.playEventAt(rtMotion2491Loader.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (lockHole == en.inter.CMState.EmptyLittleTank) {
                    var tw4: Tweenie = arg0CureMachine.tw;
                    tw4.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 1000);
                    var tw5: Tweenie = arg0CureMachine.tw;
                    tw5.create_(function(): Dynamic { return arg0CureMachine.smallTankFill.scaleY; }, function(realX: Dynamic): Void {
        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.scaleY = cast(realX, Float);
        }, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    var cd2: tool.Cooldown = arg0CureMachine.cd;
                    cd2._setF(536870912, arg0CureMachine.cd.baseFps, false);
                    arg0CureMachine.delayer.addS(null, function(): Void {
        var play: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play.genSpeed = 0.1;
        play.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound); }) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
        }, 0.35);
                } else {
                    if (lockHole == en.inter.CMState.WaitFinal) {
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
        for (item in cd2.cdList) {
            if (item.k == 159383552) {
                cd2.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                cd2.fastCheck.remove(item.k);
                break;
            }
        }
        }, 0, null);
        this.cm.__add(function(): Void {
        var value2: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var lockHole: en.inter.CMState = en.inter.CMState.Wait1;
        arg0CureMachine.state = lockHole;
        if (lockHole == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var rtMotion1140Target = arg0CureMachine._level.lAudio;
            var rtMotion1140Loader = hxd.Res.get_loader();
            rtMotion1140Target.playEventAt(rtMotion1140Loader.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (lockHole == en.inter.CMState.EmptyBigTank) {
                var tw2: Tweenie = arg0CureMachine.tw;
                tw2.create_(function(): Dynamic { return arg0CureMachine.frontBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 4000);
                var tw3: Tweenie = arg0CureMachine.tw;
                tw3.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 1.0, null, cast 4000);
                var rtMotion2484Target = arg0CureMachine._level.lAudio;
                var rtMotion2484Loader = hxd.Res.get_loader();
                rtMotion2484Target.playEventAt(rtMotion2484Loader.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (lockHole == en.inter.CMState.EmptyLittleTank) {
                    var tw4: Tweenie = arg0CureMachine.tw;
                    tw4.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 1000);
                    var tw5: Tweenie = arg0CureMachine.tw;
                    tw5.create_(function(): Dynamic { return arg0CureMachine.smallTankFill.scaleY; }, function(realX: Dynamic): Void {
        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.scaleY = cast(realX, Float);
        }, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    var cd2: tool.Cooldown = arg0CureMachine.cd;
                    cd2._setF(536870912, arg0CureMachine.cd.baseFps, false);
                    arg0CureMachine.delayer.addS(null, function(): Void {
        var play: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play.genSpeed = 0.1;
        play.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound); }) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
        }, 0.35);
                } else {
                    if (lockHole == en.inter.CMState.WaitFinal) {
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
        this.cm.__add(function(): Void {
        var value2: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var lockHole: en.inter.CMState = en.inter.CMState.EmptyLittleTank;
        arg0CureMachine.state = lockHole;
        if (lockHole == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var rtMotion1150Target = arg0CureMachine._level.lAudio;
            var rtMotion1150Loader = hxd.Res.get_loader();
            rtMotion1150Target.playEventAt(rtMotion1150Loader.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (lockHole == en.inter.CMState.EmptyBigTank) {
                var tw2: Tweenie = arg0CureMachine.tw;
                tw2.create_(function(): Dynamic { return arg0CureMachine.frontBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 4000);
                var tw3: Tweenie = arg0CureMachine.tw;
                tw3.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 1.0, null, cast 4000);
                var rtMotion2494Target = arg0CureMachine._level.lAudio;
                var rtMotion2494Loader = hxd.Res.get_loader();
                rtMotion2494Target.playEventAt(rtMotion2494Loader.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (lockHole == en.inter.CMState.EmptyLittleTank) {
                    var tw4: Tweenie = arg0CureMachine.tw;
                    tw4.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 1000);
                    var tw5: Tweenie = arg0CureMachine.tw;
                    tw5.create_(function(): Dynamic { return arg0CureMachine.smallTankFill.scaleY; }, function(realX: Dynamic): Void {
        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.scaleY = cast(realX, Float);
        }, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    var cd2: tool.Cooldown = arg0CureMachine.cd;
                    cd2._setF(536870912, arg0CureMachine.cd.baseFps, false);
                    arg0CureMachine.delayer.addS(null, function(): Void {
        var play: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play.genSpeed = 0.1;
        play.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound); }) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
        }, 0.35);
                } else {
                    if (lockHole == en.inter.CMState.WaitFinal) {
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
        this.cm.__add(function(): Void {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.cureMachine.cd._setF(536870912, 0.01 * this.cureMachine.cd.baseFps, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_ping.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 700, null);
        this.cm.__add(function(): Void {
        var potionAudio = pr.Game.ME.curLevel.lAudio;
        var potionSound = ((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_loop.wav", hxd.res.Sound); }) : hxd.res.Sound));
        var potionA = this.collector;
        var potionB = this.collector;
        potionAudio.playEventAt(potionSound, (potionA.cx + potionA.xr) * 24.0, (potionB.cy + potionB.yr) * 24.0 - potionB.hei * 0.5, null, null, null).holdWhile(() -> !this.destroyed, true, (null : (hxd.snd.Channel -> Void)));
    }, 0, null);
        this.cm.__add(function() {
        var play: AnimManager = this.collector.spr.get_anim().play("npcCollectorTake", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.25;
        }
        play.onEnd(() -> this.cm.signal("anim"));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        var value2: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0CureMachine: en.inter.CureMachine = this.cureMachine;
        var lockHole: en.inter.CMState = en.inter.CMState.WaitFinal;
        arg0CureMachine.state = lockHole;
        if (lockHole == en.inter.CMState.LockHole) {
            arg0CureMachine.hole.setFrame(0);
            var rtMotion1144Target = arg0CureMachine._level.lAudio;
            var rtMotion1144Loader = hxd.Res.get_loader();
            rtMotion1144Target.playEventAt(rtMotion1144Loader.loadCache("sfx/cine/rtc_collector_closemachine.wav", hxd.res.Sound), arg0CureMachine.hole.x, arg0CureMachine.hole.y, null, null, null);
        } else {
            if (lockHole == en.inter.CMState.EmptyBigTank) {
                var tw2: Tweenie = arg0CureMachine.tw;
                tw2.create_(function(): Dynamic { return arg0CureMachine.frontBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 4000);
                var tw3: Tweenie = arg0CureMachine.tw;
                tw3.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 1.0, null, cast 4000);
                var rtMotion2488Target = arg0CureMachine._level.lAudio;
                var rtMotion2488Loader = hxd.Res.get_loader();
                rtMotion2488Target.playEventAt(rtMotion2488Loader.loadCache("sfx/cine/rtc_potion_transfert.wav", hxd.res.Sound), (arg0CureMachine.cx + arg0CureMachine.xr) * 24.0, (arg0CureMachine.cy + arg0CureMachine.yr) * 24.0 - arg0CureMachine.hei * 0.5, null, null, null);
            } else {
                if (lockHole == en.inter.CMState.EmptyLittleTank) {
                    var tw4: Tweenie = arg0CureMachine.tw;
                    tw4.create_(function(): Dynamic { return arg0CureMachine.frontSmallBlue.alpha; }, function(realX: Dynamic): Void {
        (arg0CureMachine).frontSmallBlue.alpha = cast(realX, Float);
        }, null, 0.0, null, cast 1000);
                    var tw5: Tweenie = arg0CureMachine.tw;
                    tw5.create_(function(): Dynamic { return arg0CureMachine.smallTankFill.scaleY; }, function(realX: Dynamic): Void {
        var arg0SmallTankFill: HSprite = (arg0CureMachine).smallTankFill;
        arg0SmallTankFill.scaleY = cast(realX, Float);
        }, null, 0.0, null, cast 1000).end(() -> arg0CureMachine.curGC.cm.signal("potionFill"));
                    var cd2: tool.Cooldown = arg0CureMachine.cd;
                    cd2._setF(536870912, arg0CureMachine.cd.baseFps, false);
                    arg0CureMachine.delayer.addS(null, function(): Void {
        var play: AnimManager = (arg0CureMachine).potion.get_anim().play("cureMachinePotion", null, null);
        play.genSpeed = 0.1;
        play.stopOnLastFrame();
        (arg0CureMachine)._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_serve.wav", hxd.res.Sound); }) : hxd.res.Sound), (arg0CureMachine).potion.x, (arg0CureMachine).potion.y, null, null, null);
        }, 0.35);
                } else {
                    if (lockHole == en.inter.CMState.WaitFinal) {
                        arg0CureMachine.onSkip();
                    }
                }
            }
        }
    }, 0, null);
        this.cm.__add(function() {
        var loop: AnimManager = this.collector.spr.get_anim().play("npcCollectorIdlePotion", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = 0.25;
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(realX: Dynamic): Void { curLevelViewport.set_zoom(cast(realX, Float)); }, null, 1.3, null, 500.0).update(curLevelViewport.updateSizes);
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
        var loop: AnimManager = this.collector.spr.get_anim().play("npcCollectorIdlePotionUp", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = 0.25;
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
        var play: AnimManager = this.collector.spr.get_anim().play("npcCollectorDrink", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.25;
        }
        play.stopOnLastFrame().onEnd(() -> this.cm.signal("anim"));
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
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_white_screen.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 2000, null);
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
        var play: AnimManager = this.collector.spr.get_anim().play("npcCollectorFall", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.25;
        }
        play.play("npcCollectorFallIdle", 99999, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.15;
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
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_white_screen.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_fall.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var arg0Collector: en.inter.npc.Collector = (this).collector;
        var arg0Collector2: en.inter.npc.Collector = (this).collector;
        curLevelLAudio.playEventAt(loadCache, (arg0Collector.cx + arg0Collector.xr) * 24.0, (arg0Collector2.cy + arg0Collector2.yr) * 24.0, null, null, null);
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
        var flag: Bool;
        if (this.cd.fastCheck.exists(171966464)) {
            var hero: en.Hero = this.hero;
            flag = hero._level != null && (hero._level == null ? null : hero._level.map) != null && ((hero._level == null ? null : hero._level.map).hasColl(hero.cx, hero.cy + 1) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0 || !hero.ignoreSlopes && Math.abs(hero.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero._level == null ? null : hero._level.map); var slopeX: Int = hero.cx; var slopeY: Int = hero.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        if (flag) {
            var cd2: Cooldown = this.cd;
            for (item in cd2.cdList) {
                if (item.k == 171966464) {
                    cd2.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd2.fastCheck.remove(item.k);
                    break;
                }
            }
            this.cm.signal("onGround");
        }
        if (this.cd.fastCheck.exists(176160768)) {
            pr.Game.ME.curLevel.fx.chargePunchGolem(0, this.hero.get_headX(), this.hero.get_headY() - 48.0, 100.0, Cooldown.inlineL215(1.0, this.cd, 176160768), cast(Text.COLORS.get("CE"), Int));
        }
        var cd3: Cooldown = this.cd;
        var value: Float = (1.0 + Math.random()) * cd3.baseFps;
        var flag2: Bool;
        if (cd3.fastCheck.exists(180355072)) {
            flag2 = true;
        } else {
            cd3._setCd(180355072, value, false, null);
            flag2 = false;
        }
        if (!flag2) {
            var anim: AnimManager = this.collector.spr.get_anim();
            var p: HParticle;
            var anim2: AnimManager;
            var collector: en.inter.npc.Collector;
            var collector4: en.inter.npc.Collector;
            var anim3: AnimManager;
            var collector5: en.inter.npc.Collector;
            var collector6: en.inter.npc.Collector;
            if ((!anim.destroyed && anim.stack.length > 0) && (anim.stack[0].group == "npcCollectorIdlePotion")) {
                var collector3: en.inter.npc.Collector;
                collector3 = this.collector;
                var collector2: en.inter.npc.Collector;
                collector2 = this.collector;
                p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (collector3.cx + collector3.xr) * 24.0 + this.collector.dir * 35, (collector2.cy + collector2.yr) * 24.0 - collector2.hei * 0.5 + 30.0, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                p.rotation = Math.random() * 6.28;
            } else {
                anim2 = this.collector.spr.get_anim();
                if ((!anim2.destroyed && anim2.stack.length > 0) && (anim2.stack[0].group == "npcCollectorIdlePotionUp")) {
                    collector = this.collector;
                    collector4 = this.collector;
                    p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (collector.cx + collector.xr) * 24.0 + this.collector.dir * 45, (collector4.cy + collector4.yr) * 24.0 - collector4.hei * 0.5, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                    p.rotation = Math.random() * 6.28;
                } else {
                    anim3 = this.collector.spr.get_anim();
                    if (!anim3.destroyed && anim3.stack.length > 0) {
                        if (anim3.stack[0].group == "npcCollectorFallIdle") {
                            collector5 = this.collector;
                            collector6 = this.collector;
                            p = pr.Game.ME.curLevel.fx.playAnimOld("collectorElectricA", (collector5.cx + collector5.xr) * 24.0 + this.collector.dir * 52, (collector6.cy + collector6.yr) * 24.0 - collector6.hei * 0.5 + 50.0, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.35, null, null);
                            p.rotation = Math.random() * 6.28;
                        }
                    }
                }
            }
        }
    }
}
