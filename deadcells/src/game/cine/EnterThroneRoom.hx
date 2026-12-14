// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

enum __ClosureCtx_6270_EnterThroneRoom {
    Ctx(arg0: pr.Game, arg1: Text);
}

enum __ClosureCtx_6386 {
    Ctx(arg0: Text, arg1: EnterThroneRoom);
}

class EnterThroneRoom extends GameCinematic {
    public var boss: en.mob.boss.KingsHand;
    public var throne: en.inter.Throne;

    public function new(hero: en.Hero) {
        var var79: Int;
        var var93: Int;
        super();
        var game: pr.Game = pr.Game.ME;
        var forceFields: Array<en.inter.ForceField> = pr.Level.inlineL41(hero._level.entitiesByClass, 47407);
        var boss2: en.mob.Boss = hero._level.boss;
        this.boss = (cast boss2 : en.mob.boss.KingsHand);
        this.throne = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 7136) : Array<Dynamic>)[0];
        hero.cancelVelocities();
        hero.resetTpItems();
        for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e.destroy();
        }
        var langT: GetText = Lang.t;
        var boss4: en.mob.boss.KingsHand = this.boss;
        if (boss4._infos == null) {
            boss4._infos = Data.mob.byId.get(boss4.type);
        }
        var nameBossTxt: Text = Assets.makeMedievalText(langT.get(boss4._infos.name, null), true, null, null);
        game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var79 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var79 = hxd.Window.getInstance().get_width();
        }
        var var87: Int = Std.int(var79 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.posChanged = true;
        nameBossTxt.x = var87;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var93 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var93 = hxd.Window.getInstance().get_height();
        }
        nameBossTxt.posChanged = true;
        nameBossTxt.y = var93 * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var arg0Boss: en.mob.boss.KingsHand = this.boss;
        if (arg0Boss.onDirChange != null && arg0Boss.dir != 1) {
            arg0Boss.onDirChange(1);
        }
        arg0Boss.dir = 1;
    }, 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("land", null, null).loop(null), 0, null);
        this.cm.__add(() -> hero.lookAt(this.boss), 0, null);
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        this.cm.__add(__anon_12360, 500, null);
        var boss3: en.mob.boss.KingsHand = this.boss;
        if (boss3._infos == null) {
            boss3._infos = Data.mob.byId.get(boss3.type);
        }
        if (boss3._infos.props.combatMusic != null) {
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
        this.cm.__add(__anon_12362, 0, null);
        if (this.throne == null) {
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.boss, false), 0, null);
        } else {
            this.cm.__add(function() {
        var arg0Boss: en.mob.boss.KingsHand = this.boss;
        var arg0Throne: en.inter.Throne = this.throne;
        var arg0Boss2: en.mob.boss.KingsHand = this.boss;
        pr.Game.ME.curLevel.viewport.goTo(((arg0Boss.cx + arg0Boss.xr) * 24.0 + (arg0Throne.cx + arg0Throne.xr) * 24.0 * 1.5) / 2.5, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5 - 30.0, null);
    }, 0, null);
        }
        this.cm.__add(__anon_12367, 900, null);
        this.cm.__add(() -> this.boss.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(__anon_12369, 600, null);
        if (this.throne != null) {
            if (this.throne.kingIsDead()) {
                this.cm.__add(__anon_12370, 500, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("idleCastBombLoad", null, null).play("castBombLoad", 99999, true), 0, null);
                this.cm.__add(__anon_12372, 400, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("castBomb", null, null).stopOnLastFrame(), 0, null);
                this.cm.__add(__anon_12374, 200, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/explo_stereo.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound), 0.6, null, null), 0, null);
                this.cm.__add(__anon_12377, 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.2, 0.5, 3.0), 0, null);
                this.cm.__add(__anon_12379, 1000, null);
            } else {
                this.cm.__add(() -> this.boss.spr.get_anim().play("shieldKing", null, null).onEnd(() -> this.cm.signal("anim")), 0, null);
                this.cm.__add(() -> this.cm.__addParallel((__anon_12383).bind(this), 200, null), 0, null);
                this.cm.__add(__anon_12384, 500, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound), 0.6, null, null), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_hand_shieldTheKing.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
                this.cm.__add(__anon_12387, 0, null);
                this.cm.__add(() -> this.cm.__addParallel(__anon_12389, 400, null), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.2, 0.5, 3.0), 0, null);
                this.cm.__add(__anon_12391, 300, null);
                this.cm.__add(function() {
        var arg0Throne: en.inter.Throne = this.throne;
        var arg0Throne2: en.inter.Throne = this.throne;
        pr.Game.ME.curLevel.fx.throneShieldStart((arg0Throne.cx + arg0Throne.xr) * 24.0, (arg0Throne2.cy + arg0Throne2.yr) * 24.0 - arg0Throne2.hei * 0.5 - 15.0, 50.0, 70.0);
    }, 0, null);
                this.cm.__add(() -> this.throne.setAffectS(28, 99999.0, 0.0, null), 0, null);
                this.cm.__add(__anon_12394, 1100, null);
            }
        }
        this.cm.__add(() -> this.boss.spr.get_anim().play("volte", null, null).stopOnLastFrame().onEnd(() -> this.cm.signal("anim")), 0, null);
        this.cm.__add(__anon_12397, 0, "anim");
        this.cm.__add(() -> this.boss.spr.get_anim().play("volteCrouch", null, null).stopOnLastFrame().onEnd(() -> this.cm.signal("anim")), 0, null);
        this.cm.__add(__anon_12400, 0, "anim");
        this.cm.__add(() -> this.boss.lookAt(hero), 0, null);
        this.cm.__add(__anon_12402, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo((this.boss.playZone.left + this.boss.playZone.wid * 0.5) * 24.0, this.boss.playZone.walkY * 24 - 30, null), 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.boss.spr.get_anim().play("stomp", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 2.1;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_hand_jump.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12408, 50, null);
        this.cm.__add(__anon_12409, 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.72 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(532676608);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(532676608, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(532676608, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(532676608);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${532676608}): cooldown ${532676608} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_12411, 620, null);
        this.cm.__add(__anon_12412, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/explo_stereo.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null), 0, null);
        this.cm.__add(__anon_12417, 0, null);
        this.cm.__add(function() {
        var arg0Boss: en.mob.boss.KingsHand = this.boss;
        var arg0Boss2: en.mob.boss.KingsHand = this.boss;
        pr.Game.ME.curLevel.fx.khStompCore((arg0Boss.cx + arg0Boss.xr) * 24.0 + this.boss.dir * 15, (arg0Boss2.cy + arg0Boss2.yr) * 24.0, 11446152, 3670010);
    }, 0, null);
        this.cm.__add(() -> this.cm.__addParallel((__anon_12420).bind(this), 200, null), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null), 200, null), 0, null);
        this.cm.__add(function() {
        var arg0Boss: en.mob.boss.KingsHand = this.boss;
        var arg0Boss2: en.mob.boss.KingsHand = this.boss;
        pr.Game.ME.curLevel.fx.khIntroJump((arg0Boss.cx + arg0Boss.xr) * 24.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - 10.0, this.boss.dir);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.2, 2.5, 3.0), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.bumpAng(-1.57, cast 3), 0, null);
        this.cm.__add(() -> this.boss.setSideFloorState(false), 0, null);
        this.cm.__add(__anon_12427, 400, null);
        for (e1 in forceFields) {
            this.cm.__add(() -> e1.close(null), 0, null);
        }
        this.cm.__add(__anon_12429, 1000, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.boss.spr.get_anim().play("stompIdle", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.66;
        }
        play2.onEnd(() -> this.cm.signal("anim"));
    }, 0, null);
        this.cm.__add(__anon_12432, 0, "anim");
        this.cm.__add(__anon_12433, 350, null);
        this.cm.__add(function() {
        var arg0Boss: en.mob.boss.KingsHand = this.boss;
        var arg0Boss2: en.mob.boss.KingsHand = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((arg0Boss.cx + arg0Boss.xr) * 24.0 - 50.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5 - 15.0, null);
    }, 0, null);
        this.cm.__add(__anon_12435, 200, null);
        this.cm.__add(() -> this.boss.lookAt(hero), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("taunt", null, null), 0, null);
        this.cm.__add(__anon_12438, 500, null);
        this.cm.__add((__anon_12439).bind(__ClosureCtx_6386.Ctx(nameBossTxt, this)), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_hand_introTaunt.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12443, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.3, 0.3, 3.0), 0, null);
        this.cm.__add(__anon_12445, 1400, null);
        this.cm.__add((__anon_12446).bind(__ClosureCtx_6270_EnterThroneRoom.Ctx(game, nameBossTxt)), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
        this.cm.__add(() -> HUD.ME.show(null), 0, null);
        this.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
        this.cm.__add(() -> this.boss.unlockAi(), 0, null);
        this.cm.__add(function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var viewport2: Viewport = this.boss._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (__anon_12455).bind(viewport2, _);
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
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
        super.update();
        if (this.cd.fastCheck.exists(532676608)) {
            var var12: Float = 0.67 * this.boss.dir;
            var var17: Float = 0.6 + 0.4 * this.cd._getRatio(532676608);
            this.boss.dx = var12 * var17;
        }
    }

    public static function __anon_12360(): Void {
    }

    public static function __anon_12362(): Void {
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
        tw2.create_(var8, var10, null, 1.3, null, 300.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_12367(): Void {
    }

    public static function __anon_12369(): Void {
    }

    public static function __anon_12370(): Void {
    }

    public static function __anon_12372(): Void {
    }

    public static function __anon_12374(): Void {
    }

    public static function __anon_12377(): Void {
        var var1: Null<Float> = 0.25;
        var var3: Null<Float> = 1.5;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16762368, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_12379(): Void {
    }

    public static function __anon_12383(arg0: EnterThroneRoom): Void {
        var arg0Boss: en.mob.boss.KingsHand = arg0.boss;
        var arg0Boss2: en.mob.boss.KingsHand = arg0.boss;
        var arg0Throne: en.inter.Throne = arg0.throne;
        var arg0Throne2: en.inter.Throne = arg0.throne;
        pr.Game.ME.curLevel.fx.throneShieldStartCharge(0.3, (arg0Boss.cx + arg0Boss.xr) * 24.0 + 72 * arg0.boss.dir, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5 - 48.0, (arg0Throne.cx + arg0Throne.xr) * 24.0, (arg0Throne2.cy + arg0Throne2.yr) * 24.0 - arg0Throne2.hei * 0.5 - 15.0);
    }

    public static function __anon_12384(): Void {
    }

    public static function __anon_12387(): Void {
        var var1: Null<Float> = 0.4;
        var var3: Null<Float> = 0.5;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16762368, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_12389(): Void {
        var var1: Null<Float> = 0.25;
        var var3: Null<Float> = 1.5;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16762368, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_12391(): Void {
    }

    public static function __anon_12394(): Void {
    }

    public static function __anon_12397(): Void {
    }

    public static function __anon_12400(): Void {
    }

    public static function __anon_12402(): Void {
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
    }

    public static function __anon_12408(): Void {
    }

    public static function __anon_12409(): Void {
        var var1: Null<Float> = 0.15;
        var var3: Null<Float> = 0.3;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(7308232, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_12411(): Void {
    }

    public static function __anon_12412(): Void {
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
        tw2.create_(var8, var10, null, 1.2, null, 100.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_12417(): Void {
        var var1: Null<Float> = 0.28;
        var var4: Null<Float> = cast 1;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(5561314, cast(var1, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
    }

    public static function __anon_12420(arg0: EnterThroneRoom): Void {
        var arg0Boss: en.mob.boss.KingsHand = arg0.boss;
        var arg0Boss2: en.mob.boss.KingsHand = arg0.boss;
        pr.Game.ME.curLevel.fx.khStompCore((arg0Boss.cx + arg0Boss.xr) * 24.0 + arg0.boss.dir * 50, (arg0Boss2.cy + arg0Boss2.yr) * 24.0, 11446152, 3670010);
    }

    public static function __anon_12427(): Void {
    }

    public static function __anon_12429(): Void {
    }

    public static function __anon_12432(): Void {
    }

    public static function __anon_12433(): Void {
    }

    public static function __anon_12435(): Void {
    }

    public static function __anon_12438(): Void {
    }

    public static function __anon_12439(nameBossTxt: __ClosureCtx_6386): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6386.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6386.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6386.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 1.0, null, 200.0);
    }

    public static function __anon_12443(): Void {
        var var1: Null<Float> = 0.15;
        var var3: Null<Float> = 1.5;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16762368, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_12445(): Void {
    }

    public static function __anon_12446(game: __ClosureCtx_6270_EnterThroneRoom): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6270_EnterThroneRoom.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6270_EnterThroneRoom.Ctx(_, __param): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (nameBossTxt) -> (switch (game) { case __ClosureCtx_6270_EnterThroneRoom.Ctx(_, __param): __param; }).alpha = cast(nameBossTxt, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, null, 600.0);
        _tween.end((switch (game) { case __ClosureCtx_6270_EnterThroneRoom.Ctx(_, __param): __param; }).remove);
    }

    public static function __anon_12455(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}
