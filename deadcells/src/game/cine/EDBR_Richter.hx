// This file has been completely decompiled.
package cine;

import cine.EnterDookuBossRoom.EnterDookuBRCineBase;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_6113;
import libs.Cooldown.__ClosureCtx_6115;
import libs.Cooldown.__ClosureCtx_6117;
class EDBR_Richter extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 35699) : Array<Dynamic>)[0];
        if (boss != null) {
            this.cm.__beginNewQueue();
            this.cm.__add(() -> Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null), 0, null);
            this.cm.__add(() -> {
        var var1: Room;
        var var4: LevelMap;
        if (boss._level == null) {
            var1 = null;
        } else {
            if (boss._level == null) {
                var4 = null;
            } else {
                var4 = boss._level.map;
            }
            var1 = var4.getRoomAt(boss.cx, boss.cy);
        }
        this.heroWalkUntil(h, (var1.x + middleM.cx + 5) * 24, -1, 2.0, null);
        return;
    }, 0, null);
            this.cm.__add(__anon_11044, 1000, null);
            this.cm.__add(__anon_11045, 0, null);
            this.cm.__add((__anon_11046).bind(__ClosureCtx_6113.Ctx(h, this)), 0, null);
            this.cm.__add(__anon_11048, 0, "start");
            this.cm.__add(() -> h.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_1 || DIE MONSTER", null), null, null, null), 0, null);
            this.cm.__add(__anon_11050, 0, "");
            this.cm.__add(() -> h.closeSay(), 0, null);
            this.cm.__add(() -> fakeDooku.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_2 || IT WAS NOT BY...", null), 0, null, null), 0, null);
            this.cm.__add(__anon_11053, 0, "");
            this.cm.__add(() -> fakeDooku.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_3 || I WAS CALLED HERE...", null), 0, null, null), 0, null);
            this.cm.__add(__anon_11055, 0, "");
            this.cm.__add(() -> fakeDooku.closeSay(), 0, null);
            this.cm.__add(() -> h.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_4 || Tribute!?!", null), null, null, null), 0, null);
            this.cm.__add(__anon_11058, 0, "");
            this.cm.__add(() -> h.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_5 || You steal men's souls...", null), null, null, null), 0, null);
            this.cm.__add(__anon_11060, 0, "");
            this.cm.__add(() -> h.closeSay(), 0, null);
            this.cm.__add(() -> fakeDooku.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_6 || Religions", null), 0, null, null), 0, null);
            this.cm.__add(__anon_11063, 0, "");
            this.cm.__add(() -> fakeDooku.closeSay(), 0, null);
            this.cm.__add(() -> h.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_7 || Your words are as ...", null), null, null, null), 0, null);
            this.cm.__add(__anon_11066, 0, "");
            this.cm.__add(() -> h.closeSay(), 0, null);
            this.cm.__add((__anon_11068).bind(__ClosureCtx_6115.Ctx(fakeDooku, this)), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_dracula_drink.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
            this.cm.__add(__anon_11071, 2700, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_dracula_break_glass.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
            this.cm.__add(__anon_11073, 0, "next");
            this.cm.__add(function() {
        var loop2: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(() -> fakeDooku.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_8 || WHAT IS A MAN ", null), 0, null, null), 0, null);
            this.cm.__add(__anon_11076, 0, "");
            this.cm.__add(() -> fakeDooku.closeSay(), 0, null);
            this.cm.__add((__anon_11078).bind(__ClosureCtx_6115.Ctx(fakeDooku, this)), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_dracula_stand_up.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
            this.cm.__add(__anon_11081, 0, "next1");
            this.cm.__add(function() {
        var play2: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(() -> fakeDooku.say(GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_9 || But enough talk.. ", null), 0, 0, 40), 0, null);
            this.cm.__add(__anon_11084, 0, "");
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play2: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play2.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_dracula_teleport.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
            this.cm.__add(__anon_11089, 2500, null);
            if (boss._infos == null) {
                boss._infos = Data.mob.byId.get(boss.type);
            }
            if (boss._infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        if (boss._infos == null) {
            boss._infos = Data.mob.byId.get(boss.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(boss._infos.props.combatMusic, null);
        if (boss._infos == null) {
            boss._infos = Data.mob.byId.get(boss.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(boss._infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(() -> h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims()), 0, null);
            this.cm.__add(() -> h.lookAt(boss), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1), 0, null);
            this.cm.__add(__anon_11095, 700, null);
            this.cm.__add((__anon_11096).bind(__ClosureCtx_6117.Ctx(nameBossTxt, this)), 0, null);
            this.cm.__add(() -> FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null), 0, null);
            this.cm.__add(() -> boss.visible = true, 0, null);
            this.cm.__add(() -> boss.spr.set_visible(true), 0, null);
            this.cm.__add(__anon_11102, 1500, null);
            this.cm.__add(function() {
        var var10: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_RICHTER_INTRO_10 || After tp text ", null);
        boss.say(var10, 0, null, null);
    }, 0, null);
            this.cm.__add(__anon_11104, 0, "");
            this.cm.__add(() -> parent.killCine(this), 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuRichterCine", 1);
    }

    public override function canSkip(): Bool {
        var var6: Null<Int>;
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        if (userStory.counters.exists("hasSeenDookuRichterCine")) {
            var6 = userStory.counters.get("hasSeenDookuRichterCine");
        } else {
            var6 = 0;
        }
        return var6 == 1;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_11044(): Void {
    }

    public static function __anon_11045(): Void {
        var var43: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var cd2: Cooldown = curLevelViewport.cd;
        var var27: Float = Math.ffloor(3.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(226492416);
        if (var11 == null || var27 >= var11.frames || !false) {
            if (var27 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(226492416, true);
                if (var11 != null) {
                    var11.frames = var27;
                } else {
                    cd2.cdList.push(new CdInst(226492416, var27));
                }
            }
            if (null != null) {
                if (var27 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var43 = cd2._getCdObject(226492416);
                    if (var43 == null) {
                        throw 'cannot bind onComplete(${226492416}): cooldown ${226492416} isn\'t running';
                    }
                    var43.cb = null;
                }
            }
        }
    }

    public static function __anon_11046(h: __ClosureCtx_6113): Void {
        (switch (h) { case __ClosureCtx_6113.Ctx(__param, _): __param; }).spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> (switch (h) { case __ClosureCtx_6113.Ctx(_, __param): __param; }).cm.signal("start")).play("lookInZ", 99999, true);
    }

    public static function __anon_11048(): Void {
    }

    public static function __anon_11050(): Void {
    }

    public static function __anon_11053(): Void {
    }

    public static function __anon_11055(): Void {
    }

    public static function __anon_11058(): Void {
    }

    public static function __anon_11060(): Void {
    }

    public static function __anon_11063(): Void {
    }

    public static function __anon_11066(): Void {
    }

    public static function __anon_11068(fakeDooku: __ClosureCtx_6115): Void {
        var play2: AnimManager = (switch (fakeDooku) { case __ClosureCtx_6115.Ctx(__param, _): __param; }).spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = (switch (fakeDooku) { case __ClosureCtx_6115.Ctx(__param, _): __param; }).animSpd;
        }
        play2.onEnd(() -> (switch (fakeDooku) { case __ClosureCtx_6115.Ctx(_, __param): __param; }).cm.signal("next"));
    }

    public static function __anon_11071(): Void {
    }

    public static function __anon_11073(): Void {
    }

    public static function __anon_11076(): Void {
    }

    public static function __anon_11078(fakeDooku: __ClosureCtx_6115): Void {
        var play2: AnimManager = (switch (fakeDooku) { case __ClosureCtx_6115.Ctx(__param, _): __param; }).spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = (switch (fakeDooku) { case __ClosureCtx_6115.Ctx(__param, _): __param; }).animSpd;
        }
        play2.onEnd(() -> (switch (fakeDooku) { case __ClosureCtx_6115.Ctx(_, __param): __param; }).cm.signal("next1"));
    }

    public static function __anon_11081(): Void {
    }

    public static function __anon_11084(): Void {
    }

    public static function __anon_11089(): Void {
    }

    public static function __anon_11095(): Void {
    }

    public static function __anon_11096(nameBossTxt: __ClosureCtx_6117): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6117.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6117.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6117.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_11102(): Void {
    }

    public static function __anon_11104(): Void {
    }
}
