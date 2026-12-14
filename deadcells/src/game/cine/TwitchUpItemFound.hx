// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.LogManager;
import ui.icon.Icon;

enum __ClosureCtx_7066 {
    Ctx(arg0: en.Hero, arg1: TwitchUpItemFound);
}

enum __ClosureCtx_7070 {
    Ctx(arg0: en.Hero, arg1: Int, arg2: TwitchUpItemFound);
}

class TwitchUpItemFound extends GameCinematic {
    public var icon: Icon;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        var var11: String = "";
        super();
        hero.cancelVelocities();
        var itemKind3: tool.InventItemKind = item.kind;
        switch (itemKind3) {
            case Weapon(enumParam155):
                var11 = enumParam155;
            case Active(enumParam156):
                var11 = enumParam156;
            case Talisman(enumParam157):
                var11 = enumParam157;
            case BagItem(enumParam158):
                var11 = enumParam158;
            case __D_Passive:
                var11 = null;
            case Consumable(enumParam159):
                var11 = enumParam159;
            case PreciousLoot(enumParam160):
                var11 = enumParam160;
            case Meta(enumParam161):
                var11 = enumParam161;
            case Perk(enumParam162):
                var11 = enumParam162;
            case Skin(enumParam163):
                var11 = enumParam163;
            case Head(enumParam164):
                var11 = enumParam164;
            case Aspect(enumParam165):
                var11 = enumParam165;
            case BossRushStatueUnlock(enumParam166):
                var11 = enumParam166;
        }
        this.icon = Icon.createItemIcon(var11, null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_ROOM_MAIN);
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.x = iconX;
        icon2.posChanged = true;
        icon2.y = iconY - ih * 0.5;
        var c: Int = 13005369;
        var fromShrine: Bool = Std.is(e, en.inter.UpgradeShrine);
        if (!fromShrine) {
            e.visible = false;
        }
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null), 0, null);
        this.cm.__add(__anon_16569, 0, "walk");
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("idleCastA", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.0;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        if (!fromShrine) {
            this.cm.__add((__anon_16571).bind(__ClosureCtx_7066.Ctx(hero, this)), 0, null);
            this.cm.__add((__anon_16574).bind(__ClosureCtx_7070.Ctx(hero, ih, this)), 0, null);
        }
        this.cm.__add(__anon_16577, 320, null);
        if (fromShrine) {
            this.cm.__add(() -> (cast e : en.inter.UpgradeShrine).breakIt(), 0, null);
        } else {
            this.cm.__add(() -> e.destroy(), 0, null);
        }
        this.cm.__add(__anon_16580, 100, null);
        this.cm.__add(function() {
        var var15: String;
        var var14: String = "";
        var var42: String;
        var var52: String;
        var var62: String;
        var var73: String;
        var var83: String;
        var var93: String;
        var var103: String;
        var var113: String;
        var var123: String;
        var var133: String;
        var var143: String;
        var var30: h2d.Tile = cast null;
        var log2: LogManager = pr.Game.ME.log;
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(_):
                var onlyName: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var15 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var15 = "";
                }
                var14 = (onlyName : LocaleString).add(var15);
            case Active(_):
                var onlyName2: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var42 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var42 = "";
                }
                var14 = (onlyName2 : LocaleString).add(var42);
            case Talisman(_):
                var onlyName3: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var52 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var52 = "";
                }
                var14 = (onlyName3 : LocaleString).add(var52);
            case BagItem(_):
                var onlyName4: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var62 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var62 = "";
                }
                var14 = (onlyName4 : LocaleString).add(var62);
            case __D_Passive:
                var14 = "";
            case Consumable(_):
                var onlyName5: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var73 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var73 = "";
                }
                var14 = (onlyName5 : LocaleString).add(var73);
            case PreciousLoot(_):
                var onlyName6: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var83 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var83 = "";
                }
                var14 = (onlyName6 : LocaleString).add(var83);
            case Meta(_):
                var onlyName7: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var93 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var93 = "";
                }
                var14 = (onlyName7 : LocaleString).add(var93);
            case Perk(_):
                var onlyName8: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var103 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var103 = "";
                }
                var14 = (onlyName8 : LocaleString).add(var103);
            case Skin(_):
                var onlyName9: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var113 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var113 = "";
                }
                var14 = (onlyName9 : LocaleString).add(var113);
            case Head(_):
                var onlyName10: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var123 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var123 = "";
                }
                var14 = (onlyName10 : LocaleString).add(var123);
            case Aspect(_):
                var onlyName11: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var133 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var133 = "";
                }
                var14 = (onlyName11 : LocaleString).add(var133);
            case BossRushStatueUnlock(_):
                var onlyName12: String = item.getOnlyName(false);
                if (item.hasLevels()) {
                    var143 = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    var143 = "";
                }
                var14 = (onlyName12 : LocaleString).add(var143);
        }
        var itemKind2: tool.InventItemKind = item.kind;
        switch (itemKind2) {
            case Weapon(enumParam173):
                var30 = Assets.getItem(enumParam173);
            case Active(enumParam174):
                var30 = Assets.getItem(enumParam174);
            case Talisman(enumParam175):
                var30 = Assets.getItem(enumParam175);
            case BagItem(enumParam176):
                var30 = Assets.getItem(enumParam176);
            case __D_Passive:
                var30 = null;
            case Consumable(enumParam177):
                var30 = Assets.getItem(enumParam177);
            case PreciousLoot(enumParam178):
                var30 = Assets.getItem(enumParam178);
            case Meta(enumParam179):
                var30 = Assets.getItem(enumParam179);
            case Perk(enumParam180):
                var30 = Assets.getItem(enumParam180);
            case Skin(enumParam181):
                var30 = Assets.getItem(enumParam181);
            case Head(enumParam182):
                var30 = Assets.getItem(enumParam182);
            case Aspect(enumParam183):
                var30 = Assets.getItem(enumParam183);
            case BossRushStatueUnlock(enumParam184):
                var30 = Assets.getItem(enumParam184);
        }
        log2.twitch(var14, null, null, var30);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_power.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.majorItemPick(this.icon.x, this.icon.y, c), 0, null);
        this.cm.__add(() -> this.icon.set_visible(false), 0, null);
        this.cm.__add(__anon_16585, 100, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.5, 0.5, 0.1), 0, null);
        this.cm.__add(__anon_16588, 100, null);
        this.cm.__add(() -> HUD.ME.show(null), 0, null);
        this.cm.__add(() -> this.hideBars(null), 0, null);
        this.cm.__add(__anon_16591, 250, null);
        this.cm.__add(() -> hero.applyItemPickEffect(e, item), 0, null);
        if (onComplete != null) {
            this.cm.__add(() -> onComplete(true), 0, null);
        }
        this.cm.__add(__anon_16594, 150, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
        this.icon = null;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_16569(): Void {
    }

    public static function __anon_16571(hero: __ClosureCtx_7066): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7066.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7066.Ctx(_, __param): __param; }).icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7066.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_7066.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_7066.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_7066.Ctx(__param, _): __param; }).dir * 25, TType.TEaseIn, 250.0);
    }

    public static function __anon_16574(hero: __ClosureCtx_7070): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7070.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7070.Ctx(_, _, __param): __param; }).icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(ih: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7070.Ctx(_, _, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.y = cast(ih, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_7070.Ctx(__param, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_7070.Ctx(__param, _, _): __param; }).yr) * 24.0 - 25.0 - (switch (hero) { case __ClosureCtx_7070.Ctx(_, __param, _): __param; }) * 0.5, TType.TEaseIn, 100.0);
    }

    public static function __anon_16577(): Void {
    }

    public static function __anon_16580(): Void {
    }

    public static function __anon_16585(): Void {
    }

    public static function __anon_16588(): Void {
    }

    public static function __anon_16591(): Void {
    }

    public static function __anon_16594(): Void {
    }
}
