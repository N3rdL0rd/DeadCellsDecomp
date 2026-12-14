// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;

enum __ClosureCtx_6393 {
    Ctx(arg0: Array<Float>, arg1: EnterThroneRoomAsKing);
}

class EnterThroneRoomAsKing extends GameCinematic {
    public var boss: en.mob.boss.KingsHand;
    public var hero: en.Hero;
    public var forceFieldsClosed: Bool;
    public var forceFields: Array<en.inter.ForceField>;
    public var firstForceFieldX: Int;
    public var impactX: Float;
    public var impactY: Float;

    public function new(_hero: en.Hero) {
        var var67: Int;
        this.forceFieldsClosed = false;
        super();
        this.hero = _hero;
        var game: pr.Game = pr.Game.ME;
        this.boss = (cast this.hero._level.boss : en.mob.boss.KingsHand);
        this.hero.cancelVelocities();
        this.hero.resetTpItems();
        for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e.destroy();
        }
        this.forceFields = pr.Level.inlineL41(this.hero._level.entitiesByClass, 47407);
        if (this.forceFields[0].cx < this.forceFields[1].cx) {
            var67 = this.forceFields[0].cx;
        } else {
            var67 = this.forceFields[1].cx;
        }
        this.firstForceFieldX = var67;
        var timeToRun: Array<Float> = [0.0];
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var arg0Boss: en.mob.boss.KingsHand = this.boss;
        if (arg0Boss.onDirChange != null && arg0Boss.dir != -1) {
            arg0Boss.onDirChange(-1);
        }
        arg0Boss.dir = -1;
    }, 0, null);
        this.cm.__add(() -> this.hero.cancelVelocities(), 0, null);
        this.cm.__add(() -> this.hero.lookAt(this.boss), 0, null);
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        this.cm.__add(__anon_12465, 500, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.boss, false), 0, null);
        this.cm.__add(__anon_12467, 500, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Mon... Mon roi ??", null), null, null, null), 0, null);
        this.cm.__add(__anon_12469, 250, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("idleStand", null, null).onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true), 0, null);
        this.cm.__add(__anon_12472, 0, "anim");
        this.cm.__add(__anon_12473, 500, null);
        this.cm.__add(__anon_12474, 0, "");
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("knee", null, null).stopOnLastFrame(), 0, null);
        this.cm.__add(__anon_12477, 300, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_kneel.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12479, 700, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Comment est-ce possible ?", null), null, null, null), 0, null);
        this.cm.__add(__anon_12481, 500, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("knee", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true), 0, null);
        this.cm.__add(__anon_12484, 0, "anim");
        this.cm.__add(__anon_12485, 500, null);
        this.cm.__add(__anon_12486, 0, "");
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_move.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12491, 0, "anim");
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "?!", null), null, null, null), 0, null);
        this.cm.__add(__anon_12493, 1000, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_move.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12497, 0, "anim");
        this.cm.__add(__anon_12498, 1500, null);
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_move.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12503, 0, "anim");
        this.cm.__add(__anon_12504, 500, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "?!?", null), null, null, null), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_move.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12509, 0, "anim");
        this.cm.__add(__anon_12510, 500, null);
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("lookBack", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_move.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12515, 0, "anim");
        this.cm.__add(__anon_12516, 200, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "?!?!", null), null, null, null), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("lookBack", null, null).reverse().onEnd(() -> this.cm.signal("anim")).play("stand", 99999, true), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_move.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12521, 0, "anim");
        this.cm.__add(__anon_12522, 200, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("show", null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_point.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.surprise(this.boss, null), 0, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Attendez... vous n'êtes pas le Roi !", null), null, null, null), 0, null);
        this.cm.__add(__anon_12527, 0, "");
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Vous lui avez volé son corps !", null), null, null, null), 0, null);
        this.cm.__add(() -> Audio.ME.playSpeechEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_shout1.wav", hxd.res.Sound) : hxd.res.Sound), null, null), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("pasContent", null, null), 0, null);
        this.cm.__add(__anon_12532, 0, "");
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("imposteur", null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_point.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12536, 300, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "IMPOSTEUR !!", null), null, null, null), 0, null);
        this.cm.__add(() -> Audio.ME.playSpeechEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_shout2.wav", hxd.res.Sound) : hxd.res.Sound), null, null), 0, null);
        this.cm.__add(__anon_12539, 0, "");
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("walk", null, null), 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.7 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(536870912);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(536870912, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(536870912, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(536870912);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${536870912}): cooldown ${536870912} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_12543, 700, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("runShield", null, null).loop(null), 0, null);
        this.cm.__add(() -> {
        var heroCx: Int = this.hero.cx;
        var heroXr: Float = this.hero.xr;
        var var16: Float = heroCx + heroXr + 1.0;
        var bossCx: Int = this.boss.cx;
        var bossXr: Float = this.boss.xr;
        var var28: Float = Math.abs((var16 - (bossCx + bossXr - 0.75)) / 18.0);
        var var9: Array<Float> = timeToRun;
        var9[0] = var28;
        return;
    }, 0, null);
        this.cm.__add((__anon_12546).bind(__ClosureCtx_6393.Ctx(timeToRun, this)), 0, null);
        this.cm.__add(__anon_12548, 0, "running");
        this.cm.__add(() -> this.impactX = (this.hero.cx - 1.0) * 24.0, 0, null);
        this.cm.__add(() -> this.impactY = (this.hero.cy + this.hero.yr - 1.5) * 24.0, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_hit_hero.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.impact(this.impactX, this.impactY, 50, -1, 0.8), 0, null);
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.playAnimOld("fx_bloodA/bloodA", this.impactX, this.impactY, -1, 3.0, null, false), 0, null);
        }
        this.cm.__add(() -> this.boss.spr.get_anim().play("idle", null, null).loop(null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(2.5, 0.6, 0.3), 0, null);
        var boss2: en.mob.boss.KingsHand = this.boss;
        if (boss2._infos == null) {
            boss2._infos = Data.mob.byId.get(boss2.type);
        }
        if (boss2._infos.props.combatMusic != null) {
            this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        var arg0Boss: en.mob.boss.KingsHand = this.boss;
        if (arg0Boss._infos == null) {
            arg0Boss._infos = Data.mob.byId.get(arg0Boss.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(arg0Boss._infos.props.combatMusic, null);
        var arg0Boss2: en.mob.boss.KingsHand = this.boss;
        if (arg0Boss2._infos == null) {
            arg0Boss2._infos = Data.mob.byId.get(arg0Boss2.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(arg0Boss2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
        }
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(545259520);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(545259520, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(545259520, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(545259520);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${545259520}): cooldown ${545259520} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(function() {
        var reverse2: AnimManager = this.hero.spr.get_anim().play("rolling", null, null).reverse();
        if (!reverse2.destroyed && reverse2.stack.length > 0) {
            reverse2.stack[reverse2.stack.length - 1].speed = 2.0;
        }
        reverse2.loop(null);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, false), 0, null);
        this.cm.__add(__anon_12560, 400, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("land", null, null).loop(null), 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(549453824);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(549453824, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(549453824, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(549453824);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${549453824}): cooldown ${549453824} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_12563, 1000, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("idle", null, null).loop(null), 0, null);
        this.cm.__add(__anon_12565, 500, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("runB", null, null).loop(null), 0, null);
        this.cm.__add(function() {
        var var38: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var22: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(553648128);
        if (var8 == null || var22 >= var8.frames || !false) {
            if (var22 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(553648128, true);
                if (var8 != null) {
                    var8.frames = var22;
                } else {
                    arg0Cd.cdList.push(new CdInst(553648128, var22));
                }
            }
            if (null != null) {
                if (var22 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var38 = arg0Cd._getCdObject(553648128);
                    if (var38 == null) {
                        throw 'cannot bind onComplete(${553648128}): cooldown ${553648128} isn\'t running';
                    }
                    var38.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_12568, 700, null);
        this.cm.__add(__anon_12569, 500, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("idle", null, null).loop(null), 0, null);
        this.cm.__add(__anon_12571, 500, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("no", null, null), 0, null);
        this.cm.__add(__anon_12573, 500, null);
        this.cm.__add(() -> this.boss.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> HUD.ME.show(null), 0, null);
        this.cm.__add(() -> this.boss.setNemesisTarget(this.hero), 0, null);
        this.cm.__add(() -> this.boss.unlockAi(), 0, null);
        this.cm.__add(() -> this.boss.setReady(), 0, null);
        this.cm.__add(function() {
        var bossCd: tool.Cooldown = this.boss.cd;
        var get2: tool.Cooldown.CdInst = bossCd.fastCheck.get(157286400);
        if (get2 != null) {
            bossCd.cdList.remove(get2);
            get2.frames = 0.0;
            bossCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function update(): Void {
        var animFrame: Int;
        super.update();
        if (this.cd.fastCheck.exists(536870912)) {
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
                pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_step.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            }
        }
        if (this.cd.fastCheck.exists(541065216)) {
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
                pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_hotk_step.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            }
        }
        if (this.cd.fastCheck.exists(545259520)) {
            var var117: Float = 0.25 + 0.75 * this.cd._getRatio(545259520);
            this.hero.dx = -2.3 * var117;
        }
        if (this.cd.fastCheck.exists(549453824)) {
            var var130: Float = 0.3 + 0.7 * this.cd._getRatio(549453824);
            this.hero.dx = -0.5 * var130;
        }
        if (this.cd.fastCheck.exists(553648128)) {
            this.hero.dx = 0.4;
            if (!this.forceFieldsClosed && this.hero.cx > 38) {
                for (e in this.forceFields) {
                    e.close(null);
                }
                this.forceFieldsClosed = true;
            }
        }
    }

    public static function __anon_12465(): Void {
    }

    public static function __anon_12467(): Void {
    }

    public static function __anon_12469(): Void {
    }

    public static function __anon_12472(): Void {
    }

    public static function __anon_12473(): Void {
    }

    public static function __anon_12474(): Void {
    }

    public static function __anon_12477(): Void {
    }

    public static function __anon_12479(): Void {
    }

    public static function __anon_12481(): Void {
    }

    public static function __anon_12484(): Void {
    }

    public static function __anon_12485(): Void {
    }

    public static function __anon_12486(): Void {
    }

    public static function __anon_12491(): Void {
    }

    public static function __anon_12493(): Void {
    }

    public static function __anon_12497(): Void {
    }

    public static function __anon_12498(): Void {
    }

    public static function __anon_12503(): Void {
    }

    public static function __anon_12504(): Void {
    }

    public static function __anon_12509(): Void {
    }

    public static function __anon_12510(): Void {
    }

    public static function __anon_12515(): Void {
    }

    public static function __anon_12516(): Void {
    }

    public static function __anon_12521(): Void {
    }

    public static function __anon_12522(): Void {
    }

    public static function __anon_12527(): Void {
    }

    public static function __anon_12532(): Void {
    }

    public static function __anon_12536(): Void {
    }

    public static function __anon_12539(): Void {
    }

    public static function __anon_12543(): Void {
    }

    public static function __anon_12546(timeToRun: __ClosureCtx_6393): Void {
        var var49: CdInst;
        var cd2: Cooldown = (switch (timeToRun) { case __ClosureCtx_6393.Ctx(_, __param): __param; }).cd;
        var var27: Float = (switch (timeToRun) { case __ClosureCtx_6393.Ctx(__param, _): __param; })[0] * (switch (timeToRun) { case __ClosureCtx_6393.Ctx(_, __param): __param; }).cd.baseFps;
        var var11: (Void -> Void) = () -> (switch (timeToRun) { case __ClosureCtx_6393.Ctx(_, __param): __param; }).cm.signal("running");
        var var31: Float = Math.ffloor(var27 * 1000.0) / 1000.0;
        var var13: CdInst = cd2._getCdObject(541065216);
        if (var13 == null || var31 >= var13.frames || !false) {
            if (var31 <= 0.0) {
                if (var13 != null) {
                    cd2.cdList.remove(var13);
                    var13.frames = 0.0;
                    var13.cb = null;
                    cd2.fastCheck.remove(var13.k);
                }
            } else {
                cd2.fastCheck.set(541065216, true);
                if (var13 != null) {
                    var13.frames = var31;
                } else {
                    cd2.cdList.push(new CdInst(541065216, var31));
                }
            }
            if (var11 != null) {
                if (var31 <= 0.0) {
                    (switch (timeToRun) { case __ClosureCtx_6393.Ctx(_, __param): __param; }).cm.signal("running");
                } else {
                    var49 = cd2._getCdObject(541065216);
                    if (var49 == null) {
                        throw 'cannot bind onComplete(${541065216}): cooldown ${541065216} isn\'t running';
                    }
                    var49.cb = var11;
                }
            }
        }
    }

    public static function __anon_12548(): Void {
    }

    public static function __anon_12560(): Void {
    }

    public static function __anon_12563(): Void {
    }

    public static function __anon_12565(): Void {
    }

    public static function __anon_12568(): Void {
    }

    public static function __anon_12569(): Void {
    }

    public static function __anon_12571(): Void {
    }

    public static function __anon_12573(): Void {
    }
}
