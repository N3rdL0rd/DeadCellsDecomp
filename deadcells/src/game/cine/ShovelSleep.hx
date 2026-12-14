// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_6880 {
    Ctx(arg0: en.Hero, arg1: en.inter.ShovelCampFire, arg2: ShovelSleep);
}

enum __ClosureCtx_6884 {
    Ctx(arg0: en.Hero, arg1: ShovelSleep);
}

class ShovelSleep extends GameCinematic {
    public function new(hero: en.Hero, campFire: en.inter.ShovelCampFire) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_1", null), null, null, null), 0, null);
        this.cm.__add(__anon_15342, 0, "");
        this.cm.__add(() -> hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_2", null), null, null, null), 0, null);
        this.cm.__add(__anon_15344, 0, "");
        this.cm.__add(() -> hero.closeSay(), 0, null);
        this.cm.__add(() -> hero.dx = 0.0, 0, null);
        this.cm.__add((__anon_15347).bind(__ClosureCtx_6880.Ctx(hero, campFire, this)), 0, null);
        this.cm.__add(__anon_15349, 0, "continue");
        this.cm.__add((__anon_15350).bind(__ClosureCtx_6884.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_15352, 0, "next");
        this.cm.__add(__anon_15353, 500, null);
        this.cm.__add(() -> hero._level.scroller.croppingStep = 10.0, 0, null);
        this.cm.__add(() -> hero._level.scroller.croppingWidthFactor = 1.5, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("sitSleep", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.4;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye, 0, null);
        this.cm.__add(() -> pr.Game.ME.hud.hide(null), 0, null);
        this.cm.__add(() -> hero.closeSay(), 0, null);
        this.cm.__add(__anon_15360, 500, null);
        this.cm.__add(() -> hero._level.scroller.croppingRatio = 0.2, 0, null);
        this.cm.__add((__anon_15362).bind(__ClosureCtx_6884.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_15365, 3500, null);
        this.cm.__add(function() {
        var campFireFire: HSprite = campFire.fire;
        if (campFireFire != null && campFireFire.parent != null) {
            campFireFire.parent.removeChild(campFireFire);
        }
    }, 0, null);
        this.cm.__add(() -> campFire.fireSfx.stop(), 0, null);
        this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        var campFireSpr: HSprite = campFire.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (campFireSpr.allocated && campFireSpr.lib != null) {
                campFireSpr.lib.removeChild(campFireSpr);
            }
            campFireSpr.lib = null;
            if (campFireSpr.allocated) {
                campFireSpr.lib.addChild(campFireSpr);
            }
            if (campFireSpr.pivot.isUndefined) {
                pivot2 = campFireSpr.pivot;
                pivot2.centerFactorX = campFireSpr.lib.defaultCenterX;
                pivot2.centerFactorY = campFireSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (campFireSpr.groupName != "SKR_ash") {
            campFireSpr.groupName = "SKR_ash";
        }
        if (!campFireSpr.destroyed && campFireSpr.lib != null && campFireSpr.groupName != null) {
            var lib3: SpriteLib = campFireSpr.lib;
            var groupName2: String = campFireSpr.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            campFireSpr.group = var16;
            var lib2: SpriteLib = campFireSpr.lib;
            var groupName3: String = campFireSpr.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            campFireSpr.frameData = var21;
            if (campFireSpr.frameData == null) {
                throw 'Unknown frame: ${campFireSpr.groupName}(${0})';
            }
            if (campFireSpr.rawTile == null) {
                campFireSpr.rawTile = campFireSpr.lib.pages[campFireSpr.frameData.page].clone();
            } else {
                campFireSpr.rawTile.setTexture(campFireSpr.lib.pages[campFireSpr.frameData.page].innerTex);
            }
            if (campFireSpr.lastPage != campFireSpr.frameData.page && campFireSpr.onPageChange != null) {
                campFireSpr.onPageChange();
            }
            campFireSpr.lastPage = campFireSpr.frameData.page;
            campFireSpr.setFrame(0);
        } else {
            campFireSpr.setEmptyTexture();
        }
    }, 0, null);
        this.cm.__add(function() {
        var sprPivot: SpritePivot = campFire.spr.pivot;
        sprPivot.centerFactorX = 0.75;
        sprPivot.centerFactorY = 1.0;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
    }, 0, null);
        this.cm.__add(() -> tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "KingScepter", campFire.cx + 2, campFire.cy), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
        this.cm.__add(__anon_15374, 900, null);
        this.cm.__add((__anon_15375).bind(__ClosureCtx_6884.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_15378, 2200, null);
        this.cm.__add(() -> hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_3", null), null, null, null), 0, null);
        this.cm.__add(function() {
        if (hero.onDirChange != null && hero.dir != 1) {
            hero.onDirChange(1);
        }
        hero.dir = 1;
    }, 0, null);
        this.cm.__add(__anon_15381, 0, "");
        this.cm.__add(() -> hero.closeSay(), 0, null);
        this.cm.__add(() -> pr.Game.ME.hud.show(null), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_15342(): Void {
    }

    public static function __anon_15344(): Void {
    }

    public static function __anon_15347(hero: __ClosureCtx_6880): Void {
        (switch (hero) { case __ClosureCtx_6880.Ctx(_, _, __param): __param; }).walkUntil((switch (hero) { case __ClosureCtx_6880.Ctx(__param, _, _): __param; }), ((switch (hero) { case __ClosureCtx_6880.Ctx(_, __param, _): __param; }).cx - 4) * 24, -1, 0.1, true, function() {
        var var1: Int;
        if ((switch (hero) { case __ClosureCtx_6880.Ctx(_, __param, _): __param; }) == null) {
            var1 = (switch (hero) { case __ClosureCtx_6880.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var16: Float = (switch (hero) { case __ClosureCtx_6880.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6880.Ctx(__param, _, _): __param; }).xr;
            var1 = (((switch (hero) { case __ClosureCtx_6880.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6880.Ctx(_, __param, _): __param; }).xr) * 24.0 < var16 * 24.0 ? -1 : 1);
        }
        var var26: Int = (var1 >= 0 ? 1 : -1);
        if ((switch (hero) { case __ClosureCtx_6880.Ctx(__param, _, _): __param; }).onDirChange != null && (switch (hero) { case __ClosureCtx_6880.Ctx(__param, _, _): __param; }).dir != var26) {
            (switch (hero) { case __ClosureCtx_6880.Ctx(__param, _, _): __param; }).onDirChange(var26);
        }
        (switch (hero) { case __ClosureCtx_6880.Ctx(__param, _, _): __param; }).dir = var26;
        (switch (hero) { case __ClosureCtx_6880.Ctx(_, _, __param): __param; }).cm.signal("continue");
    });
    }

    public static function __anon_15349(): Void {
    }

    public static function __anon_15350(hero: __ClosureCtx_6884): Void {
        (switch (hero) { case __ClosureCtx_6884.Ctx(__param, _): __param; }).spr.get_anim().play("sit", null, null).stopOnLastFrame().onEnd(() -> (switch (hero) { case __ClosureCtx_6884.Ctx(_, __param): __param; }).cm.signal("next"));
    }

    public static function __anon_15352(): Void {
    }

    public static function __anon_15353(): Void {
    }

    public static function __anon_15360(): Void {
    }

    public static function __anon_15362(hero: __ClosureCtx_6884): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6884.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6884.Ctx(__param, _): __param; })._level.scroller.croppingRatio;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_6884.Ctx(__param, _): __param; })._level.scroller.croppingRatio = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, 0.2, 1.0, TType.TEaseOut, 3500.0);
    }

    public static function __anon_15365(): Void {
    }

    public static function __anon_15374(): Void {
    }

    public static function __anon_15375(hero: __ClosureCtx_6884): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6884.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6884.Ctx(__param, _): __param; })._level.scroller.croppingRatio;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_6884.Ctx(__param, _): __param; })._level.scroller.croppingRatio = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, null, cast 2000);
    }

    public static function __anon_15378(): Void {
    }

    public static function __anon_15381(): Void {
    }
}
