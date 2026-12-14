// This file has been completely decompiled.
package cine;

import level.ItemGen;
import level.LevelAudio;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_6897;
class StaphyRoomCine extends GameCinematic {
    public var hero: en.Hero;
    public var lilStaphy: en.mob.S_LilStaphy;

    public function new(h: en.Hero, manager: en.StaphyRoomManager) {
        super();
        this.hero = h;
        var x: Float = (manager.cx + manager.xr) * 24.0;
        var y: Float = (manager.cy + manager.yr) * 24.0 - manager.hei * 0.5;
        var heart: HSprite = new HSprite(Assets.gameElements, "littleheart", 0, null);
        if (null != null) {
            null.addChild(heart);
        }
        var heartPivot: SpritePivot = heart.pivot;
        heartPivot.centerFactorX = 0.0;
        heartPivot.centerFactorY = 0.0;
        heartPivot.usingFactor = true;
        heartPivot.isUndefined = false;
        if (null != null) {
            heart.smooth = null;
        }
        this.hero._level.scroller.addChildAt(heart, Const.DP_FOREGROUND_FX);
        heart.alpha = 0.0;
        var heartPivot2: SpritePivot = heart.pivot;
        heartPivot2.centerFactorX = 0.5;
        heartPivot2.centerFactorY = 0.5;
        heartPivot2.usingFactor = true;
        heartPivot2.isUndefined = false;
        this.cm.__beginNewQueue();
        this.cm.__add(__anon_15518, 500, null);
        this.cm.__add(() -> this.hero.lookAt(manager), 0, null);
        this.cm.__add(__anon_15520, 500, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(manager, null), 0, null);
        this.cm.__add(() -> this.heroWalkUntil(this.hero, (manager.cx + manager.xr) * 24.0 - 120 * this.hero.dir, this.hero.dir, 4.0, null), 0, null);
        this.cm.__add(__anon_15523, 0, "walk");
        this.cm.__add(__anon_15524, 600, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(3.0, 3.0, 1.0), 0, null);
        this.cm.__add(__anon_15526, 100, null);
        this.cm.__add(() -> this.hero.bump(-this.hero.dir * 0.4, -0.1, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.bloodHitFree(x, y, 1), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound) : hxd.res.Sound), x, y, cast 1, null, null), 0, null);
        this.cm.__add(__anon_15531, 500, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 0.5), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.bloodHitFree(x, y, -1), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/hit_blood.wav", hxd.res.Sound) : hxd.res.Sound), x, y, cast 1, null, null), 0, null);
        this.cm.__add(__anon_15535, 700, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 0.5), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.bloodHitFree(x, y, 1), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound) : hxd.res.Sound), x, y, cast 1, null, null), 0, null);
        this.cm.__add(__anon_15539, 1000, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(5.0, 5.0, 1.5), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.gibExplosion(x, y), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/hit_blood_stack.wav", hxd.res.Sound) : hxd.res.Sound), x, y, cast 1, null, null), 0, null);
        this.cm.__add(() -> this.dropKey(manager.cx, manager.cy), 0, null);
        this.cm.__add(() -> {
        var s_LilStaphy: en.mob.S_LilStaphy = new en.mob.S_LilStaphy(this.hero._level, manager.cx, manager.cy, 1, 1, this.hero, tool.InventItem.fromItem("SpawnLilStaphy", null), 0);
        s_LilStaphy.init();
        this.lilStaphy = s_LilStaphy;
        return;
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.lilStaphy, null), 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var lilStaphyCd: tool.Cooldown = this.lilStaphy.cd;
        var var20: Float = Math.ffloor(99999.0 * this.lilStaphy.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = lilStaphyCd.fastCheck.get(517996544);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    lilStaphyCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    lilStaphyCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(517996544, var20);
                    lilStaphyCd.fastCheck.set(517996544, cdInst);
                    lilStaphyCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var lilStaphyCd: tool.Cooldown = this.lilStaphy.cd;
        var var20: Float = Math.ffloor(99999.0 * this.lilStaphy.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = lilStaphyCd.fastCheck.get(490733568);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    lilStaphyCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    lilStaphyCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(490733568, var20);
                    lilStaphyCd.fastCheck.set(490733568, cdInst);
                    lilStaphyCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(() -> this.lilStaphy.setAffectS(15, 99999.0, 0.0, null), 0, null);
        this.cm.__add(function() {
        var var5: Int;
        var arg0LilStaphy: en.mob.S_LilStaphy = this.lilStaphy;
        var arg0Hero: en.Hero = this.hero;
        var arg0LilStaphy2: en.mob.S_LilStaphy = this.lilStaphy;
        if (arg0LilStaphy2 == null) {
            var5 = arg0Hero.dir;
        } else {
            var5 = ((arg0LilStaphy2.cx + arg0LilStaphy2.xr) * 24.0 < (arg0Hero.cx + arg0Hero.xr) * 24.0 ? -1 : 1);
        }
        var var20: Int = (var5 >= 0 ? 1 : -1);
        if (arg0LilStaphy.onDirChange != null && arg0LilStaphy.dir != var20) {
            arg0LilStaphy.onDirChange(var20);
        }
        arg0LilStaphy.dir = var20;
    }, 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true), 0, null);
        this.cm.__add(__anon_15551, 1200, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.lilStaphy.spr.get_anim().play("staphy_1_idleB", null, null);
        var arg0LilStaphy2: en.mob.S_LilStaphy = this.lilStaphy;
        if (arg0LilStaphy2._infos == null) {
            arg0LilStaphy2._infos = Data.mob.byId.get(arg0LilStaphy2.type);
        }
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(arg0LilStaphy2._infos.props.idleAnimSpeed, Float);
        }
        play2.play("staphy_1_idleA", 99999, true);
        var arg0LilStaphy: en.mob.S_LilStaphy = this.lilStaphy;
        if (arg0LilStaphy._infos == null) {
            arg0LilStaphy._infos = Data.mob.byId.get(arg0LilStaphy.type);
        }
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(arg0LilStaphy._infos.props.idleAnimSpeed, Float);
        }
    }, 0, null);
        this.cm.__add(__anon_15553, 500, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.lilStaphy.spr.get_anim().play("staphy_1_idleB", null, null);
        var arg0LilStaphy2: en.mob.S_LilStaphy = this.lilStaphy;
        if (arg0LilStaphy2._infos == null) {
            arg0LilStaphy2._infos = Data.mob.byId.get(arg0LilStaphy2.type);
        }
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(arg0LilStaphy2._infos.props.idleAnimSpeed, Float);
        }
        play2.play("staphy_1_idleA", 99999, true);
        var arg0LilStaphy: en.mob.S_LilStaphy = this.lilStaphy;
        if (arg0LilStaphy._infos == null) {
            arg0LilStaphy._infos = Data.mob.byId.get(arg0LilStaphy.type);
        }
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(arg0LilStaphy._infos.props.idleAnimSpeed, Float);
        }
    }, 0, null);
        this.cm.__add(__anon_15555, 200, null);
        this.cm.__add(() -> this.lilStaphy.lookAt(this.hero), 0, null);
        this.cm.__add(function() {
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_mushroom_land.wav", hxd.res.Sound) : hxd.res.Sound);
        var arg0LilStaphy: en.mob.S_LilStaphy = this.lilStaphy;
        var arg0LilStaphy2: en.mob.S_LilStaphy = this.lilStaphy;
        curLevelLAudio.playEventAt(loadCache2, (arg0LilStaphy.cx + arg0LilStaphy.xr) * 24.0, (arg0LilStaphy2.cy + arg0LilStaphy2.yr) * 24.0 - arg0LilStaphy2.hei * 0.5, null, null, null);
    }, 0, null);
        this.cm.__add(__anon_15558, 500, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.lilStaphy.spr.get_anim().play("staphy_1_idleB", null, null);
        var arg0LilStaphy2: en.mob.S_LilStaphy = this.lilStaphy;
        if (arg0LilStaphy2._infos == null) {
            arg0LilStaphy2._infos = Data.mob.byId.get(arg0LilStaphy2.type);
        }
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(arg0LilStaphy2._infos.props.idleAnimSpeed, Float);
        }
        play2.play("staphy_1_idleA", 99999, true);
        var arg0LilStaphy: en.mob.S_LilStaphy = this.lilStaphy;
        if (arg0LilStaphy._infos == null) {
            arg0LilStaphy._infos = Data.mob.byId.get(arg0LilStaphy.type);
        }
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(arg0LilStaphy._infos.props.idleAnimSpeed, Float);
        }
    }, 0, null);
        this.cm.__add(__anon_15560, 250, null);
        this.cm.__add(function() {
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_mushroom_jump.wav", hxd.res.Sound) : hxd.res.Sound);
        var arg0LilStaphy: en.mob.S_LilStaphy = this.lilStaphy;
        var arg0LilStaphy2: en.mob.S_LilStaphy = this.lilStaphy;
        curLevelLAudio.playEventAt(loadCache2, (arg0LilStaphy.cx + arg0LilStaphy.xr) * 24.0, (arg0LilStaphy2.cy + arg0LilStaphy2.yr) * 24.0 - arg0LilStaphy2.hei * 0.5, null, null, null);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.surprise(this.lilStaphy, null), 0, null);
        this.cm.__add(() -> heart.alpha = 1.0, 0, null);
        this.cm.__add(() -> {
        var lilStaphy2: en.mob.S_LilStaphy = this.lilStaphy;
        var var20: Float = (lilStaphy2.cx + lilStaphy2.xr) * 24.0 + 20 * this.lilStaphy.dir;
        var lilStaphy3: en.mob.S_LilStaphy = this.lilStaphy;
        heart.posChanged = true;
        heart.x = var20;
        heart.posChanged = true;
        heart.y = (lilStaphy3.cy + lilStaphy3.yr) * 24.0 - lilStaphy3.hei * 0.5 - 20.0;
        return;
    }, 0, null);
        this.cm.__add((__anon_15565).bind(__ClosureCtx_6897.Ctx(heart, this)), 0, null);
        this.cm.__add((__anon_15568).bind(__ClosureCtx_6897.Ctx(heart, this)), 0, null);
        this.cm.__add((__anon_15571).bind(__ClosureCtx_6897.Ctx(heart, this)), 0, null);
        this.cm.__add(__anon_15574, 700, null);
        this.cm.__add((__anon_15575).bind(__ClosureCtx_6897.Ctx(heart, this)), 0, null);
        this.cm.__add((__anon_15578).bind(__ClosureCtx_6897.Ctx(heart, this)), 0, null);
        this.cm.__add(__anon_15581, 200, null);
        this.cm.__add(() -> this.lilStaphy.removeAllAffects(15), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("idle", null, null).loop(null), 0, null);
        this.cm.__add(__anon_15585, 700, null);
        this.cm.__add(() -> this.disableBars(), 0, null);
        this.cm.__add(() -> this.dropLilStaphy(this.lilStaphy.cx, this.lilStaphy.cy), 0, null);
        this.cm.__add(() -> this.lilStaphy.destroy(), 0, null);
        this.cm.__add(__anon_15589, 400, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_15591, 700, null);
        this.cm.__add(() -> this.hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.tw.update();
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }

    public function dropKey(cx: Int, cy: Int): Void {
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(pr.Game.ME.curLevel, cx, cy, tool.InventItem.fromItem("ShipwreckKey", null), true, false);
        e.init();
        e.dx = 0.2;
        e.dy = -0.2;
    }

    public function dropLilStaphy(cx: Int, cy: Int): Void {
        var activeItem: tool.InventItem = pr.Game.ME.hero.inventory.getActiveOn(0);
        if (activeItem != null) {
            var e: en.inter.ItemDrop = new en.inter.ItemDrop(pr.Game.ME.curLevel, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, activeItem, false, false);
            e.init();
            e.dx = this.hero.dir * 0.2;
            e.dy = -0.2;
            pr.Game.ME.hero.inventory.remove(activeItem);
        }
        var up: Int = 0;
        var ig: ItemGen = new ItemGen(Std.random(999999), false);
        var staphyItem: tool.InventItem = tool.InventItem.fromItem("SpawnLilStaphy", pr.Game.ME.curLevel.map.lootLevel);
        ig.generateStats(staphyItem, pr.Game.ME.user, up, true, true, false, 0, null);
        ig.finalizeLegendary(staphyItem);
        pr.Game.ME.hero.inventory.add(staphyItem);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_active.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_15518(): Void {
    }

    public static function __anon_15520(): Void {
    }

    public static function __anon_15523(): Void {
    }

    public static function __anon_15524(): Void {
    }

    public static function __anon_15526(): Void {
    }

    public static function __anon_15531(): Void {
    }

    public static function __anon_15535(): Void {
    }

    public static function __anon_15539(): Void {
    }

    public static function __anon_15551(): Void {
    }

    public static function __anon_15553(): Void {
    }

    public static function __anon_15555(): Void {
    }

    public static function __anon_15558(): Void {
    }

    public static function __anon_15560(): Void {
    }

    public static function __anon_15565(heart: __ClosureCtx_6897): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (heart) { case __ClosureCtx_6897.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).scaleX;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).posChanged = true;
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).scaleX = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 0, 1.0, TType.TEaseOut, 100.0);
    }

    public static function __anon_15568(heart: __ClosureCtx_6897): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (heart) { case __ClosureCtx_6897.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).scaleY;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).posChanged = true;
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).scaleY = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 0, 1.0, TType.TEaseOut, 100.0);
    }

    public static function __anon_15571(heart: __ClosureCtx_6897): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (heart) { case __ClosureCtx_6897.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).posChanged = true;
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).y = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).y, (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).y - 20.0, TType.TEaseOut, 800.0);
    }

    public static function __anon_15574(): Void {
    }

    public static function __anon_15575(heart: __ClosureCtx_6897): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (heart) { case __ClosureCtx_6897.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).scaleX;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).posChanged = true;
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).scaleX = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, 1.0, 0.0, TType.TEaseIn, 100.0);
    }

    public static function __anon_15578(heart: __ClosureCtx_6897): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (heart) { case __ClosureCtx_6897.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).scaleY;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).posChanged = true;
        (switch (heart) { case __ClosureCtx_6897.Ctx(__param, _): __param; }).scaleY = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, 1.0, 0.0, TType.TEaseIn, 100.0);
    }

    public static function __anon_15581(): Void {
    }

    public static function __anon_15585(): Void {
    }

    public static function __anon_15589(): Void {
    }

    public static function __anon_15591(): Void {
    }
}
