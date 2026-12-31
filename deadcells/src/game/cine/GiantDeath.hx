// This file has been completely decompiled.
package cine;

import level.LevelMap;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;

class GiantDeath extends GameCinematic {
    public var boss: en.mob.boss.Giant;
    public var hero: en.Hero;
    public var heroLanded: Bool;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        var boss3: en.mob.Boss = hero._level.boss;
        this.boss = Std.downcast(boss3, en.mob.boss.Giant);
        this.heroLanded = true;
        var heroTarget: Float = (this.boss.combatZoneCXMin + 4.25) * 24.0;
        var groundY: Float = (this.boss.leftHand.giant.combatZoneCYMax - 1 + 1) * 24;
        if (!pr.Game.ME.isTraining() && !pr.Game.ME.isBossRush()) {
            this.cm.create({
                HUD.ME.hideBossBar();
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_die, null, null, null);
                Audio.ME.overrideMusic(tool.MusicManager.get("giant_rtc", null), null, null);
                pr.Game.ME.curLevel.fx.flashMask(16777215, 0.5, 0.2);
                this.boss.spr.set(null, "sadBroken", 0);
                this.boss.moveTo(this.boss.get_idleX(), groundY - 144.0, 0.5, null);
                this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, groundY, 0.25, null);
                this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, groundY, 0.25, null);
                this.boss.leftHand.forceClosed = true;
                this.boss.rightHand.forceClosed = true;
                this.boss.leftHand.collisionMode = CollisionMode.None;
                this.boss.rightHand.collisionMode = CollisionMode.None;
                this.boss.rightHand.collisionMode = CollisionMode.None;
                this.boss.leftHand.hasGravity = false;
                this.boss.rightHand.hasGravity = false;
                this.boss.leftHand.disableBar();
                this.boss.rightHand.disableBar();
                this.boss.leftHand.cleanDOT();
                this.boss.rightHand.cleanDOT();
                this.boss.eye.cleanDOT();
                hero.bump((heroTarget - (hero.cx + hero.xr) * 24.0) / 24.0 * 0.2, -0.6, true);
                this.trackHeroLanding();
                end("heroLanded");
                500;
                pr.Game.ME.curLevel.viewport.goTo(heroTarget + (this.boss.getFootX() - heroTarget) * 0.5, this.boss.get_headY() + (hero.get_headY() - this.boss.get_headY()) * 0.66, null);
                this.heroWalkUntil(hero, heroTarget, 1, () -> this.cm.signal(null));
                end;
                200;
                this.boss.say(Lang.t.get("Vous étiez un exemple pour nous tous...",null), null, null, null);
                end;
                this.boss.closeSay();
                100;
                this.boss.spr.set(null, "coughStart", 0);
                this.boss.setHeadOffset(0.0, -4.0, null, null);
                300;
                this.boss.spr.set(null, "coughEnd", 0);
                this.boss.setHeadOffset(0.0, 0.0, cast 0, 28.799999999999997);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_kof, null, null, null);
                300;
                this.boss.setHeadOffset(0.0, 0.0, cast 0, 28.799999999999997);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_kof, null, null, null);
                300;
                this.boss.setHeadOffset(0.0, 0.0, cast 0, 28.799999999999997);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_kof, null, null, null);
                300;
                this.boss.spr.set(null, "sadBroken", 0);
                200;
                this.boss.say(Lang.t.get("Pourquoi vous êtes vous conforté dans le choix de la destruction?",null), null, null, null);
                end;
                this.boss.closeSay();
                500;
                hero.spr.get_anim().play("what", null, null);
                800;
                this.boss.say(Lang.t.get("Vous avez même fini par détruire votre propre corps...",null), null, null, null);
                end;
                this.boss.closeSay();
                300;
                hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true);
                1000;
                hero.spr.get_anim().play("idleThink", null, null).reverse();
                this.boss.spr.set(null, "coughStart", 0);
                this.boss.setHeadOffset(0.0, -4.0, null, null);
                100;
                this.boss.spr.set(null, "coughEnd", 0);
                this.boss.setHeadOffset(0.0, 0.0, cast 0, 28.799999999999997);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_kof, null, null, null);
                this.boss.moveTo(this.boss.get_idleX(), groundY - 96.0, 0.5, null);
                400;
                this.boss.spr.set(null, "sadBroken", 0);
                this.boss.setHeadOffset(0.0, 28.799999999999997, null, null);
                500;
                this.boss.say(Lang.t.get("Mon roi...",null), null, null, null);
                end;
                this.boss.closeSay();
                200;
                this.boss.spr.set(null, "coughEnd", 0);
                this.boss.setHeadOffset(0.0, 28.799999999999997, cast 0, 57.599999999999994);
                this.boss.moveTo(this.boss.get_idleX(), groundY - 48.0, 0.5, null);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_kof, null, null, null);
                800;
                this.boss.say(Lang.t.get("Vous...",null), null, null, null);
                end;
                this.boss.closeSay();
                200;
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_lava_die, 0.5, null, null);
                this.boss.moveTo(this.boss.get_idleX(), groundY + 144.0, 1.5, null);
                this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, groundY + 192.0, 2.0, null);
                this.boss.rightHand.spr.get_anim().stopWithoutStateAnims(null, null);
                this.boss.rightHand.spr.get_anim().play("handNormal", null, null).loop(null);
                this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY - 72.0, 1.0, null);
                2000;
                this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY, 1.0, null);
                1000;
                this.boss.rightHand.spr.get_anim().play("handFuck", null, null).loop(null);
                this.boss.rightHand.stopMove();
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_fuck, null, null, null);
                pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 1.0);
                this.boss.say(Lang.t.get("VOUS ETES UN GROS CON !!!",null), null, null, null);
                this.boss.lastSay.offset(96.0, 192.0);
                Audio.ME.stopOverrideMusic(null);
                800 >> hero.spr.get_anim().play("fuckOff", null, null).stopOnLastFrame();
                2000;
                this.boss.closeSay();
                this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY + 192.0, 1.5, null);
                3000;
                this.boss.kill();
                pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
                this.destroyed = true;
            });
        } else {
            this.cm.create({
                HUD.ME.hideBossBar();
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_die, null, null, null);
                Audio.ME.overrideMusic(tool.MusicManager.get("giant_rtc", null), null, null);
                pr.Game.ME.curLevel.fx.flashMask(16777215, 0.5, 0.2);
                this.boss.spr.set(null, "sadBroken", 0);
                this.boss.moveTo(this.boss.get_idleX(), groundY - 144.0, 0.5, null);
                this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, groundY, 0.25, null);
                this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, groundY, 0.25, null);
                this.boss.leftHand.forceClosed = true;
                this.boss.rightHand.forceClosed = true;
                this.boss.leftHand.collisionMode = CollisionMode.None;
                this.boss.rightHand.collisionMode = CollisionMode.None;
                this.boss.rightHand.collisionMode = CollisionMode.None;
                this.boss.leftHand.hasGravity = false;
                this.boss.rightHand.hasGravity = false;
                this.boss.leftHand.disableBar();
                this.boss.rightHand.disableBar();
                this.boss.leftHand.cleanDOT();
                this.boss.rightHand.cleanDOT();
                this.boss.eye.cleanDOT();
                hero.bump((heroTarget - (hero.cx + hero.xr) * 24.0) / 24.0 * 0.2, -0.6, true);
                this.trackHeroLanding();
                end("heroLanded");
                500;
                pr.Game.ME.curLevel.viewport.goTo(heroTarget + (this.boss.getFootX() - heroTarget) * 0.5, this.boss.get_headY() + (hero.get_headY() - this.boss.get_headY()) * 0.66, null);
                this.heroWalkUntil(hero, heroTarget, 1, () -> this.cm.signal(null));
                end;
                200;
                this.boss.spr.set(null, "sadBroken", 0);
                200;
                this.boss.moveTo(this.boss.get_idleX(), groundY - 96.0, 0.5, null);
                400;
                this.boss.moveTo(this.boss.get_idleX(), groundY - 48.0, 0.5, null);
                800;
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_lava_die, 0.5, null, null);
                this.boss.moveTo(this.boss.get_idleX(), groundY + 144.0, 1.5, null);
                this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, groundY + 192.0, 2.0, null);
                this.boss.rightHand.spr.get_anim().stopWithoutStateAnims(null, null);
                this.boss.rightHand.spr.get_anim().play("handNormal", null, null).loop(null);
                this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY - 72.0, 1.0, null);
                1000;
                this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY, 1.0, null);
                500;
                1000;
                this.boss.closeSay();
                this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY + 192.0, 1.5, null);
                3000;
                this.boss.kill();
                pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
                this.destroyed = true;
            });
        }
        this.onSkip = function() {
        this.boss.kill();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;

        curLevelViewport.tw.createMs(curLevelViewport.zoom, 1.0, 500.0).update(curLevelViewport.updateSizes);
        this.destroyed = true;
    };
    }

    public override function onDispose(): Void {
        super.onDispose();
    }

    public function trackHeroLanding(): Void {
        this.heroLanded = false;
    }

    public override function update(): Void {
        super.update();
        var landed: Bool;
        if (!this.heroLanded) {
            var h: en.Hero = this.hero;
            if (h._level != null) {
                var m: LevelMap = h._level == null ? null : h._level.map;
                if (m != null) {
                    var m2: LevelMap = h._level == null ? null : h._level.map;
                    var cx:Int = h.cx;
                    var cy:Int = h.cy + 1;
                    if (m2.hasColl(cx, cy) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
                        landed = true;
                    } else if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                        var m3: LevelMap = h._level == null ? null : h._level.map;
                        var x:Int = h.cx;
                        var y:Int = h.cy;
                        landed = x >= 0 && x < m3.wid && y >= 0 && y < m3.hei && m3.collisions[x + y * m3.wid] & 512 != 0;
                    } else {
                        landed = false;
                    }
                } else {
                    landed = false;
                }
            } else {
                landed = false;
            }
        } else {
            landed = false;
        }
        if (landed) {
            this.cm.signal("heroLanded");
            this.heroLanded = true;
        }
    }
}
