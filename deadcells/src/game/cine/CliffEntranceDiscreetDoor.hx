// This file has been completely decompiled.
package cine;

import tool.Cooldown.__ClosureCtx_5950;
import tool.Cooldown.__ClosureCtx_5953;
class CliffEntranceDiscreetDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.exit.RockDoorWithCultistStatues, onWonder: (Void -> Void)) {
        super();
        var sfx: hxd.res.Sound;
        if (Std.is(door, en.inter.exit.BgDoor)) {
            var loaderTmp: hxd.res.Loader = hxd.Res.get_loader();
            sfx = (cast loaderTmp.loadCache("sfx/gpfeedback/daily_endbonus.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            var loaderTmp: hxd.res.Loader = hxd.Res.get_loader();
            sfx = (cast loaderTmp.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, door, 19.200000000000003, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("knocking", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.8, null, null), 600, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25), 600, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir), 600, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.6, null, null), 850, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25), 850, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir), 850, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.7, null, null), 1200, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.6, 0.5), 1200, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir), 1200, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1300, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        if (onWonder != null) {
            this.cm.__add(function(): Void {
        onWonder();
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 54.0, 1, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown;
        var heroCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var get4: String = Lang.t.get("Comdemned to protect our dead.", null);
        if (hero.life > 0 && !hero.destroyed) {
            hero.say(get4, null, null, null);
            if (hero.lastSay != null) {
                heroCd = hero.cd;
                heroCd2 = hero.cd;
                get2 = hero.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / hero.cd.baseFps * 0.7 * heroCd2.baseFps * 1000.0) / 1000.0;
                get3 = heroCd.fastCheck.get(226492416);
                if (get3 != null && var37 < get3.frames && false) {
                } else {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            heroCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            heroCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            heroCd.fastCheck.set(226492416, cdInst);
                            heroCd.cdList.push(cdInst);
                        }
                    }
                }
                hero.lastSay.hideBg();
                hero.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 4000, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown;
        var heroCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var get4: String = Lang.t.get("The wardens will recognize their own.", null);
        if (hero.life > 0 && !hero.destroyed) {
            hero.say(get4, null, null, null);
            if (hero.lastSay != null) {
                heroCd = hero.cd;
                heroCd2 = hero.cd;
                get2 = hero.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / hero.cd.baseFps * 0.7 * heroCd2.baseFps * 1000.0) / 1000.0;
                get3 = heroCd.fastCheck.get(226492416);
                if (get3 != null && var37 < get3.frames && false) {
                } else {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            heroCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            heroCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            heroCd.fastCheck.set(226492416, cdInst);
                            heroCd.cdList.push(cdInst);
                        }
                    }
                }
                hero.lastSay.hideBg();
                hero.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 4000, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("remainIdle", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }















}
