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
        var hero: en.Hero = this.hero;
        var rtBatchDir = 1;
        if (hero.onDirChange != null && hero.dir != rtBatchDir) {
            hero.onDirChange(rtBatchDir);
        }
        @:bypassAccessor hero.dir = rtBatchDir;
        var tw2: Tweenie = this.tw;
        tw2.terminate_(function(): Dynamic { return this.bars; }, function(_setV: Dynamic): Void { this.bars = cast(_setV, Float); }, false);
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
        var cdInst: CdInst;
        var arg0Cd: Cooldown = (this).cd;
        arg0Cd._setCd(591396864, 99999.0 * (this).cd.baseFps, false, null);
        }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "startFall");
        this.cm.__add(function() {
        var cdInst: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd._setCd(171966464, 99999.0 * this.cd.baseFps, false, null);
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
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_giant_sniff.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_giant_sniff.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 600, null);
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
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;

        tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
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
            for (item in cd2.cdList) {
                if (item.k == 591396864) {
                    cd2.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd2.fastCheck.remove(item.k);
                    break;
                }
            }
            this.cm.signal("startFall");
        }
        var flag: Bool;
        if (this.cd.fastCheck.exists(171966464)) {
            var hero: en.Hero = this.hero;
            if (hero._level != null) {
                var levelMap: LevelMap;
                if (hero._level == null) {
                    levelMap = null;
                } else {
                    levelMap = hero._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (hero._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = hero._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero.cx;
                    var n: Int;
                    n = hero.cy + 1;
                    if (levelMap2.hasColl(cx2, n) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                        flag = true;
                    } else if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                        var levelMap3: LevelMap;
                        if (hero._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = hero._level.map;
                        }
                        var cx: Int;
                        cx = hero.cx;
                        var cy: Int;
                        cy = hero.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var cd3: Cooldown = this.cd;
            for (item2 in cd3.cdList) {
                if (item2.k == 171966464) {
                    cd3.cdList.remove(item2);
                    item2.frames = 0.0;
                    item2.cb = null;
                    cd3.fastCheck.remove(item2.k);
                    break;
                }
            }
            this.cm.signal("touchGround");
        }
    }
}
