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
        for (e in (cast this.boss._level.entitiesByClass.get(1428) : Array<en.Bullet>)) {
            e.destroy();
        }
        this.forceFields = (cast this.hero._level.entitiesByClass.get(47407));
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
            this.boss.say(Lang.t.get("Mon... Mon roi ??",null), null, null, null);
            250;
            this.boss.spr.get_anim().play("idleStand", null, null).onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
            end("anim");
            500;
            end;
            this.boss.closeSay();
            this.boss.spr.get_anim().play("knee", null, null).stopOnLastFrame();
            300;
        });
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_kneel, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 700, null);
        this.cm.__add(function(): Void {
        this.boss.say(Lang.t.get("Comment est-ce possible ?",null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("knee", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        this.boss.say(Lang.t.get("?!",null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.boss.say(Lang.t.get("?!?",null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void {
        this.boss.say(Lang.t.get("?!?!",null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_move, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("show", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_point, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.surprise(this.boss, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.say(Lang.t.get("Attendez... vous n'êtes pas le Roi !",null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.say(Lang.t.get("Vous lui avez volé son corps !",null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        Audio.ME.playSpeechEvent(hxd.Res.sfx.cine.rtc_hotk_shout1, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("pasContent", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("imposteur", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_point, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 300, null);
        this.cm.__add(function(): Void {
        this.boss.say(Lang.t.get("IMPOSTEUR !!",null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        Audio.ME.playSpeechEvent(hxd.Res.sfx.cine.rtc_hotk_shout2, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("walk", null, null);
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd.setF("walking", 0.7 * this.cd.baseFps, true, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 700, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("runShield", null, null).loop(null);
    }, 0, null);
        this.cm.__add(() -> {
        var heroCx: Int = this.hero.cx;
        var heroXr: Float = this.hero.xr;
        var value: Float = heroCx + heroXr + 1.0;
        var bossCx: Int = this.boss.cx;
        var bossXr: Float = this.boss.xr;
        var timeToRun2: Float = Math.abs((value - (bossCx + bossXr - 0.75)) / 18.0);
        timeToRun = timeToRun2;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        var getCdObject: CdInst;
        var cd2: Cooldown = this.cd;
        var value3: Float = timeToRun * this.cd.baseFps;
        var signal: (Void -> Void) = () -> this.cm.signal("running");
        var frames: Float = Math.ffloor(value3 * 1000.0) / 1000.0;
        var getCdObject2: CdInst = cd2._getCdObject(541065216);
        if (getCdObject2 != null && frames < getCdObject2.frames && false) {
        } else {
            if (frames <= 0.0) {
                if (getCdObject2 != null) {
                    cd2.cdList.remove(getCdObject2);
                    getCdObject2.frames = 0.0;
                    getCdObject2.cb = null;
                    cd2.fastCheck.remove(getCdObject2.k);
                }
            } else {
                cd2.fastCheck.set(libs.Cooldown.getKey("runningShield"), true);
                if (getCdObject2 != null) {
                    getCdObject2.frames = frames;
                } else {
                    cd2.cdList.push(new CdInst(541065216, frames));
                }
            }
            if (signal != null) {
                if (frames <= 0.0) {
                    this.cm.signal("running");
                } else {
                    getCdObject = cd2._getCdObject(541065216);
                    if (getCdObject == null) {
                        throw 'cannot bind onComplete(${541065216}): cooldown ${541065216} isn\'t running';
                    }
                    getCdObject.cb = signal;
                }
            }
        }
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "running");
        this.cm.__add(function(): Void {
        this.impactX = (this.hero.cx - 1.0) * 24.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.impactY = (this.hero.cy + this.hero.yr - 1.5) * 24.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_hotk_hit_hero, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.impact(this.impactX, this.impactY, 50, -1, 0.8);
    }, 0, null);
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playAnimOld("fx_bloodA/bloodA", this.impactX, this.impactY, -1, 3.0, null, false);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(2.5, 0.6, 0.3);
    }, 0, null);
        var boss: en.mob.boss.KingsHand = this.boss;
        if (boss._infos == null) {
            boss._infos = Data.mob.byId.get(boss.type);
        }
        if (boss._infos.props.combatMusic != null) {
            this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var arg0Boss: en.mob.boss.KingsHand = this.boss;
        if (arg0Boss._infos == null) {
            arg0Boss._infos = Data.mob.byId.get(arg0Boss.type);
        }
        var loop: hxd.res.Sound = tool.MusicManager.get(arg0Boss._infos.props.combatMusic, null);
        var arg0Boss2: en.mob.boss.KingsHand = this.boss;
        if (arg0Boss2._infos == null) {
            arg0Boss2._infos = Data.mob.byId.get(arg0Boss2.type);
        }
        me.overrideMusic(loop, tool.MusicManager.get(arg0Boss2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
        }
        this.cm.__add(function() {
        var cdInst: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd.setF("heroRolling", 0.4 * this.cd.baseFps, true, null);
    }, 0, null);
        this.cm.__add(function() {
        var reverse: AnimManager = this.hero.spr.get_anim().play("rolling", null, null).reverse();
        if (!reverse.destroyed && reverse.stack.length > 0) {
            reverse.stack[reverse.stack.length - 1].speed = 2.0;
        }
        reverse.loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 400, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("land", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd.setF("heroSliding", 0.5 * this.cd.baseFps, true, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("runB", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function() {
        var cdInst2: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd.setF("comingBack", this.cd.baseFps, true, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 700, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("no", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.boss.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.setNemesisTarget(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.unlockAi();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.setReady();
    }, 0, null);
        this.cm.__add(function() {
        var bossCd: tool.Cooldown = this.boss.cd;
        bossCd.unset("introWait");
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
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
