// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;

class EnterThroneRoomAsKing extends GameCinematic {
    public var boss: en.mob.boss.KingsHand;
    public var hero: en.Hero;
    public var forceFieldsClosed: Bool;
    public var forceFields: Array<en.inter.ForceField>;
    public var firstForceFieldX: Int;
    public var impactX: Float;
    public var impactY: Float;

    public function new(_hero: en.Hero) {
        this.forceFieldsClosed = false;
        super();
        this.hero = _hero;
        var game: pr.Game = pr.Game.ME;
        this.boss = (cast this.hero._level.boss : en.mob.boss.KingsHand);
        this.hero.cancelVelocities();
        this.hero.resetTpItems();
        for (e in this.boss._level.getEntities(en.Bullet)) {
            e.destroy();
        }
        this.forceFields = (cast this.hero._level.getEntities(en.inter.ForceField));
        var cx: Int = (this.forceFields[0].cx < this.forceFields[1].cx ? this.forceFields[0].cx : this.forceFields[1].cx);
        this.firstForceFieldX = cx;
        var timeToRun: Float = 0.0;
        this.cm.create({
            this.boss.dir = -1;
            this.hero.cancelVelocities();
            this.hero.lookAt(this.boss);
            HUD.ME.hide(null);
            500;
            pr.Game.ME.curLevel.viewport.track(this.boss, false);
            500;
            this.boss.say(Lang.t._("Mon... Mon roi ??"), null, null, null);
            250;
            this.boss.spr.get_anim().play("idleStand", null, null).onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
            end("anim");
            500;
            end;
            this.boss.closeSay();
            this.boss.spr.get_anim().play("knee", null, null).stopOnLastFrame();
            300;
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_kneel, null, null, null);
            700;
            this.boss.say(Lang.t._("Comment est-ce possible ?"), null, null, null);
            500;
            this.boss.spr.get_anim().play("knee", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
            end("anim");
            500;
            end;
            this.boss.closeSay();
            this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
            end("anim");
            this.boss.say(Lang.t._("?!"), null, null, null);
            1000;
            this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
            end("anim");
            1500;
            this.boss.closeSay();
            this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
            end("anim");
            500;
            this.boss.say(Lang.t._("?!?"), null, null, null);
            this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
            end("anim");
            500;
            this.boss.closeSay();
            this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
            end("anim");
            200;
            this.boss.say(Lang.t._("?!?!"), null, null, null);
            this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
            end("anim");
            200;
            this.boss.spr.get_anim().play("show", null, null);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_point, null, null, null);
            pr.Game.ME.curLevel.fx.surprise(this.boss, null);
            this.boss.say(Lang.t._("Attendez... vous n'êtes pas le Roi !"), null, null, null);
            end;
            this.boss.closeSay();
            this.boss.say(Lang.t._("Vous lui avez volé son corps !"), null, null, null);
            Audio.ME.playSpeechEvent(hxd.Res.sfx.cine.rtc_hotk_shout1, null, null);
            this.boss.spr.get_anim().play("pasContent", null, null);
            end;
            this.boss.closeSay();
            this.boss.spr.get_anim().play("imposteur", null, null);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_point, null, null, null);
            300;
            this.boss.say(Lang.t._("IMPOSTEUR !!"), null, null, null);
            Audio.ME.playSpeechEvent(hxd.Res.sfx.cine.rtc_hotk_shout2, null, null);
            end;
            this.boss.closeSay();
            this.boss.spr.get_anim().play("walk", null, null);
            this.cd.setF("walking", 0.7 * this.cd.baseFps, true, null);
            700;
            this.boss.spr.get_anim().play("runShield", null, null).loop(null);
            @:step {
                var heroCx: Int = this.hero.cx;
                var heroXr: Float = this.hero.xr;
                var value: Float = heroCx + heroXr + 1.0;
                var bossCx: Int = this.boss.cx;
                var bossXr: Float = this.boss.xr;
                var timeToRun2: Float = Math.abs((value - (bossCx + bossXr - 0.75)) / 18.0);
                timeToRun = timeToRun2;
            };
            this.cd.setS("runningShield", timeToRun, () -> this.cm.signal("running"));
            end("running");
            this.impactX = (this.hero.cx - 1.0) * 24.0;
            this.impactY = (this.hero.cy + this.hero.yr - 1.5) * 24.0;
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_hit_hero, null, null, null);
            pr.Game.ME.curLevel.fx.impact(this.impactX, this.impactY, 50, -1, 0.8);
            if (Main.ME != null && Main.ME.options.noBlood == false) {
                pr.Game.ME.curLevel.fx.playAnimOld("fx_bloodA/bloodA", this.impactX, this.impactY, -1, 3.0, null, false);
            }
            this.boss.spr.get_anim().play("idle", null, null).loop(null);
            pr.Game.ME.curLevel.viewport.shakeS(2.5, 0.6, 0.3);
            if (this.boss.infos.props.combatMusic != null) {
                @:step {
                    var me: Audio = Audio.ME;
                    var loop: hxd.res.Sound = tool.MusicManager.get(this.boss.infos.props.combatMusic, null);
                    me.overrideMusic(loop, tool.MusicManager.get(this.boss.infos.props.combatMusicIntro, null), null);
                };
            }
            @:step {
                var arg0Cd: Cooldown = this.cd;
                arg0Cd.setF("heroRolling", 0.4 * this.cd.baseFps, true, null);
            };
            this.hero.spr.get_anim().play("rolling", null, null).reverse().setSpeed(2.0).loop(null);
            pr.Game.ME.curLevel.viewport.track(this.hero, false);
            400;
            this.hero.spr.get_anim().play("land", null, null).loop(null);
            @:step {
                var arg0Cd: Cooldown = this.cd;
                arg0Cd.setF("heroSliding", 0.5 * this.cd.baseFps, true, null);
            };
            1000;
            this.hero.spr.get_anim().play("idle", null, null).loop(null);
            500;
            this.hero.spr.get_anim().play("runB", null, null).loop(null);
            @:step {
                var arg0Cd: Cooldown = this.cd;
                arg0Cd.setF("comingBack", this.cd.baseFps, true, null);
            };
            700;
            500;
            this.hero.spr.get_anim().play("idle", null, null).loop(null);
            500;
            this.hero.spr.get_anim().play("no", null, null);
            500;
            this.boss.spr.get_anim().stopWithStateAnims();
            this.hero.spr.get_anim().stopWithStateAnims();
            HUD.ME.show(null);
            this.boss.setNemesisTarget(this.hero);
            this.boss.unlockAi();
            this.boss.setReady();
            @:step {
                var bossCd: tool.Cooldown = this.boss.cd;
                bossCd.unset("introWait");
            };
            this.destroyed = true;
        });
    }

    public override function update(): Void {
        super.update();
        var animFrame: Int;
        if (this.cd.has("walking")) {
            this.boss.dx = 0.1 * this.boss.dir;
            var anim: AnimManager = this.boss.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0 || anim.spr.frame != anim.spr.totalFrames() - 1) {
                if (!anim.destroyed && anim.stack.length > 0) {
                    animFrame = anim.stack[0].animCursor;
                } else {
                    animFrame = 0;
                }
            } else {
                animFrame = anim.spr.totalFrames() - 1;
            }
            if (animFrame == 9 || animFrame == 26) {
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_step, null, null, null);
            }
        }
        if (this.cd.has("runningShield")) {
            this.boss.dx = 0.6 * this.boss.dir;
            var anim2: AnimManager = this.boss.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0 || anim2.spr.frame != anim2.spr.totalFrames() - 1) {
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    animFrame = anim2.stack[0].animCursor;
                } else {
                    animFrame = 0;
                }
            } else {
                animFrame = anim2.spr.totalFrames() - 1;
            }
            if (animFrame == 1 || animFrame == 7) {
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_step, null, null, null);
            }
        }
        if (this.cd.has("heroRolling")) {
            var value: Float = 0.25 + 0.75 * this.cd._getRatio(libs.Cooldown.getKey("heroRolling"));
            this.hero.dx = -2.3 * value;
        }
        if (this.cd.has("heroSliding")) {
            var value2: Float = 0.3 + 0.7 * this.cd._getRatio(libs.Cooldown.getKey("heroSliding"));
            this.hero.dx = -0.5 * value2;
        }
        if (this.cd.has("comingBack")) {
            this.hero.dx = 0.4;
            if (!this.forceFieldsClosed && this.hero.cx > 38) {
                for (e in this.forceFields) {
                    e.close(null);
                }
                this.forceFieldsClosed = true;
            }
        }
    }
}
