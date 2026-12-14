// This file has been completely decompiled.
package cine;

import level.Platform;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.icon.Icon;

enum __ClosureCtx_6846_TierItemFoundScoring {
    Ctx(arg0: en.Hero, arg1: Int);
}

enum __ClosureCtx_7039 {
    Ctx(arg0: Entity, arg1: TierItemFoundScoring);
}

enum __ClosureCtx_7041 {
    Ctx(arg0: en.Hero, arg1: TierItemFoundScoring);
}

enum __ClosureCtx_7045 {
    Ctx(arg0: en.Hero, arg1: Int, arg2: TierItemFoundScoring);
}

enum __ClosureCtx_7052 {
    Ctx(arg0: Int, arg1: TierItemFoundScoring);
}

class TierItemFoundScoring extends GameCinematic {
    public var icon: Icon;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        var var13: String = "";
        var var12: String = "";
        var c: Int;
        super();
        hero.cancelVelocities();
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(var11):
                var13 = var11;
                var12 = var11;
            case Active(var46):
                var13 = var46;
                var12 = var46;
            case Talisman(var47):
                var13 = var47;
                var12 = var47;
            case BagItem(var48):
                var13 = var48;
                var12 = var48;
            case __D_Passive:
                var12 = null;
            case Consumable(var50):
                var13 = var50;
                var12 = var50;
            case PreciousLoot(var51):
                var13 = var51;
                var12 = var51;
            case Meta(var52):
                var13 = var52;
                var12 = var52;
            case Perk(var53):
                var13 = var53;
                var12 = var53;
            case Skin(var54):
                var13 = var54;
                var12 = var54;
            case Head(var55):
                var13 = var55;
                var12 = var55;
            case Aspect(var56):
                var13 = var56;
                var12 = var56;
            case BossRushStatueUnlock(var57):
                var13 = var57;
                var12 = var57;
        }
        this.icon = Icon.createItemIcon(var12, null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.x = iconX;
        icon2.posChanged = true;
        icon2.y = iconY - ih * 0.5;
        var itemKind2: tool.InventItemKind = item.kind;
        switch (itemKind2) {
            case Weapon(enumParam285):
                var13 = enumParam285;
            case Active(enumParam286):
                var13 = enumParam286;
            case Talisman(enumParam287):
                var13 = enumParam287;
            case BagItem(enumParam288):
                var13 = enumParam288;
            case __D_Passive:
                var13 = null;
            case Consumable(enumParam289):
                var13 = enumParam289;
            case PreciousLoot(enumParam290):
                var13 = enumParam290;
            case Meta(enumParam291):
                var13 = enumParam291;
            case Perk(enumParam292):
                var13 = enumParam292;
            case Skin(enumParam293):
                var13 = enumParam293;
            case Head(enumParam294):
                var13 = enumParam294;
            case Aspect(enumParam295):
                var13 = enumParam295;
            case BossRushStatueUnlock(enumParam296):
                var13 = enumParam296;
        }
        if (var13 == null) {
            c = 4477883;
        } else {
            c = switch (var13) {
                case "BrutalityUp": 14492213;
                case "SurvivalUp": 7971619;
                case "TacticUp": 11763255;
                default: 4477883;
            }
        }
        var fromShrine: Bool = Std.is(e, en.inter.UpgradeShrine);
        if (!fromShrine) {
            e.visible = false;
        }
        this.cm.__beginNewQueue();
        if (fromShrine) {
            this.cm.__add(() -> this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null), 0, null);
            this.cm.__add(__anon_16472, 0, "walk");
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("throw", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 2.0;
        }
    }, 0, null);
            this.cm.__add(function() {
        var var28: Float;
        var var32: Float;
        var var34: Int;
        var pf: Platform;
        var var41: Float;
        var var16: Float = hero.dir * 0.1;
        if (hero.life > 0 && !hero.destroyed) {
            var var18: Int = (var16 > 0.0 ? 1 : -1);
            var var26: Float = 0.5 + (hero.dx + hero.bdx + (var16 < 0.0 ? -var16 : var16)) * 5.0;
            if (hero.get_pf() == null) {
                var28 = 0.0;
            } else {
                var32 = hero.cx + hero.xr;
                if (var18 == -1) {
                    var34 = hero.get_pf().left;
                } else {
                    pf = hero.get_pf();
                    var34 = pf.left + pf.wid - 1 + 1;
                }
                var41 = var32 - var34;
                var28 = (var41 < 0.0 ? -var41 : var41);
            }
            if (var26 < var28) {
                hero.bump(var16, 0.0, true);
            }
        }
    }, 0, null);
            this.cm.__add((__anon_16475).bind(__ClosureCtx_7039.Ctx(e, this)), 0, null);
            this.cm.__add(__anon_16477, 100, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.5, 0.5, 0.1), 0, null);
            this.cm.__add((__anon_16480).bind(__ClosureCtx_7041.Ctx(hero, this)), 0, null);
            this.cm.__add((__anon_16483).bind(__ClosureCtx_7045.Ctx(hero, ih, this)), 0, null);
            this.cm.__add((__anon_16486).bind(__ClosureCtx_7041.Ctx(hero, this)), 0, null);
            this.cm.__add(__anon_16489, 125, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_power.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null), 0, null);
            this.cm.__add((__anon_16491).bind(__ClosureCtx_6846_TierItemFoundScoring.Ctx(hero, c)), 0, null);
        } else {
            this.cm.__add(() -> e.destroy(), 0, null);
            this.cm.__add(() -> this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null), 0, null);
            this.cm.__add(__anon_16494, 0, "walk");
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("rise", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
            this.cm.__add((__anon_16496).bind(__ClosureCtx_7041.Ctx(hero, this)), 0, null);
            this.cm.__add((__anon_16499).bind(__ClosureCtx_7045.Ctx(hero, ih, this)), 0, null);
            this.cm.__add((__anon_16502).bind(__ClosureCtx_7041.Ctx(hero, this)), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null), 0, null);
            this.cm.__add((__anon_16506).bind(__ClosureCtx_7045.Ctx(hero, c, this)), 0, null);
            this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_shield_charge.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null), 400, null), 0, null);
            this.cm.__add(__anon_16510, 100, null);
        }
        this.cm.__add(function() {
        var var28: Float;
        var var32: Float;
        var var34: Int;
        var pf: Platform;
        var var41: Float;
        var var16: Float = hero.dir * 0.1;
        if (hero.life > 0 && !hero.destroyed) {
            var var18: Int = (var16 > 0.0 ? 1 : -1);
            var var26: Float = 0.5 + (hero.dx + hero.bdx + (var16 < 0.0 ? -var16 : var16)) * 5.0;
            if (hero.get_pf() == null) {
                var28 = 0.0;
            } else {
                var32 = hero.cx + hero.xr;
                if (var18 == -1) {
                    var34 = hero.get_pf().left;
                } else {
                    pf = hero.get_pf();
                    var34 = pf.left + pf.wid - 1 + 1;
                }
                var41 = var32 - var34;
                var28 = (var41 < 0.0 ? -var41 : var41);
            }
            if (var26 < var28) {
                hero.bump(var16, 0.0, true);
            }
        }
    }, 0, null);
        this.cm.__add((__anon_16512).bind(__ClosureCtx_7041.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_16514).bind(__ClosureCtx_7041.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_16517).bind(__ClosureCtx_7045.Ctx(hero, ih, this)), 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.icon.rotation;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Icon: Icon = this.icon;
        arg0Icon.posChanged = true;
        arg0Icon.rotation = cast(_setV, Float);
        };
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.0, TType.TEaseOut, 100.0);
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("carryItem", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 4.0;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(__anon_16524, 150, null);
        this.cm.__add((__anon_16525).bind(__ClosureCtx_7052.Ctx(c, this)), 0, null);
        this.cm.__add(__anon_16526, 100, null);
        this.cm.__add((__anon_16527).bind(__ClosureCtx_7052.Ctx(c, this)), 0, null);
        this.cm.__add((__anon_16528).bind(__ClosureCtx_6846_TierItemFoundScoring.Ctx(hero, c)), 0, null);
        this.cm.__add(() -> this.icon.set_visible(false), 0, null);
        this.cm.__add(__anon_16530, 50, null);
        this.cm.__add(() -> HUD.ME.show(null), 0, null);
        this.cm.__add(() -> this.hideBars(null), 0, null);
        this.cm.__add(__anon_16533, 50, null);
        this.cm.__add(() -> hero.applyItemPickEffect(e, item), 0, null);
        if (onComplete != null) {
            this.cm.__add(() -> onComplete(true), 0, null);
        }
        this.cm.__add(__anon_16536, 25, null);
        this.cm.__add(() -> {
        var play2: AnimManager = hero.spr.get_anim().play("carryItem", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 2.0;
        }
        var var21: (Void -> Void) = (__anon_16538).bind(this.cm.signal);
        play2.reverse().onEnd(var21);
        return;
    }, 0, null);
        this.cm.__add(__anon_16539, 0, "anim");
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

    public static function __anon_16472(): Void {
    }

    public static function __anon_16475(e: __ClosureCtx_7039): Void {
        (switch (e) { case __ClosureCtx_7039.Ctx(_, __param): __param; }).cm.__addParallel(() -> (cast ((switch (e) { case __ClosureCtx_7039.Ctx(__param, _): __param; })) : en.inter.UpgradeShrine).breakIt(), 100, null);
    }

    public static function __anon_16477(): Void {
    }

    public static function __anon_16480(hero: __ClosureCtx_7041): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dir * 25, TType.TEaseIn, 60.0);
    }

    public static function __anon_16483(hero: __ClosureCtx_7045): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(ih: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.y = cast(ih, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).yr) * 24.0 - 10.0 - (switch (hero) { case __ClosureCtx_7045.Ctx(_, __param, _): __param; }) * 0.5, TType.TEaseIn, 60.0);
    }

    public static function __anon_16486(hero: __ClosureCtx_7041): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.rotation = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dir * 0.6, (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dir * 0.3, TType.TEaseIn, 150.0);
    }

    public static function __anon_16489(): Void {
    }

    public static function __anon_16491(hero: __ClosureCtx_6846_TierItemFoundScoring): Void {
        pr.Game.ME.curLevel.fx.majorItemCharge(((switch (hero) { case __ClosureCtx_6846_TierItemFoundScoring.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6846_TierItemFoundScoring.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (hero) { case __ClosureCtx_6846_TierItemFoundScoring.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_6846_TierItemFoundScoring.Ctx(__param, _): __param; }).yr) * 24.0, (switch (hero) { case __ClosureCtx_6846_TierItemFoundScoring.Ctx(_, __param): __param; }), 0.7);
    }

    public static function __anon_16494(): Void {
    }

    public static function __anon_16496(hero: __ClosureCtx_7041): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, ((switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dir * 25, ((switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dir * 20, TType.TEaseOut, 250.0);
    }

    public static function __anon_16499(hero: __ClosureCtx_7045): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(ih: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.y = cast(ih, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, ((switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).yr) * 24.0 + 9.0 - (switch (hero) { case __ClosureCtx_7045.Ctx(_, __param, _): __param; }) * 0.5, ((switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).yr) * 24.0 - 20.0 - (switch (hero) { case __ClosureCtx_7045.Ctx(_, __param, _): __param; }) * 0.5, TType.TEaseIn, 250.0);
    }

    public static function __anon_16502(hero: __ClosureCtx_7041): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.rotation = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dir * 0.6, (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dir * 0.3, TType.TEaseIn, 250.0);
    }

    public static function __anon_16506(hero: __ClosureCtx_7045): Void {
        (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.majorItemCharge(((switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).yr) * 24.0, (switch (hero) { case __ClosureCtx_7045.Ctx(_, __param, _): __param; }), 0.7), 400, null);
    }

    public static function __anon_16510(): Void {
    }

    public static function __anon_16512(hero: __ClosureCtx_7041): Void {
        (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).cm.__addParallel(function() {
        var var35: Float;
        var var41: Float;
        var var44: Int;
        var pf: Platform;
        var var52: Float;
        var var18: Float = -(switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dir * 0.05;
        var life2: Int = (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).life;
        if (life2 > 0 && !(switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).destroyed) {
            var var22: Int = (var18 > 0.0 ? 1 : -1);
            var var32: Float = 0.5 + ((switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).dx + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).bdx + (var18 < 0.0 ? -var18 : var18)) * 5.0;
            if ((switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).get_pf() == null) {
                var35 = 0.0;
            } else {
                var41 = (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).xr;
                if (var22 == -1) {
                    var44 = (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).get_pf().left;
                } else {
                    pf = (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).get_pf();
                    var44 = pf.left + pf.wid - 1 + 1;
                }
                var52 = var41 - var44;
                var35 = (var52 < 0.0 ? -var52 : var52);
            }
            if (var32 < var35) {
                (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).bump(var18, 0.0, true);
            }
        }
    }, 100, null);
    }

    public static function __anon_16514(hero: __ClosureCtx_7041): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7041.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_7041.Ctx(__param, _): __param; }).xr) * 24.0, TType.TEaseIn, 100.0);
    }

    public static function __anon_16517(hero: __ClosureCtx_7045): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(ih: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_7045.Ctx(_, _, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.y = cast(ih, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (hero) { case __ClosureCtx_7045.Ctx(__param, _, _): __param; }).hei - 16.0 - (switch (hero) { case __ClosureCtx_7045.Ctx(_, __param, _): __param; }) * 0.5, TType.TEaseIn, 100.0);
    }

    public static function __anon_16524(): Void {
    }

    public static function __anon_16525(c: __ClosureCtx_7052): Void {
        pr.Game.ME.curLevel.fx.majorItemShine((switch (c) { case __ClosureCtx_7052.Ctx(_, __param): __param; }).icon.x, (switch (c) { case __ClosureCtx_7052.Ctx(_, __param): __param; }).icon.y, (switch (c) { case __ClosureCtx_7052.Ctx(__param, _): __param; }));
    }

    public static function __anon_16526(): Void {
    }

    public static function __anon_16527(c: __ClosureCtx_7052): Void {
        pr.Game.ME.curLevel.fx.majorItemPick((switch (c) { case __ClosureCtx_7052.Ctx(_, __param): __param; }).icon.x, (switch (c) { case __ClosureCtx_7052.Ctx(_, __param): __param; }).icon.y, (switch (c) { case __ClosureCtx_7052.Ctx(__param, _): __param; }));
    }

    public static function __anon_16528(hero: __ClosureCtx_6846_TierItemFoundScoring): Void {
        (switch (hero) { case __ClosureCtx_6846_TierItemFoundScoring.Ctx(__param, _): __param; }).setHeadMode(tool.HeadMode.Electric((switch (hero) { case __ClosureCtx_6846_TierItemFoundScoring.Ctx(_, __param): __param; }), (switch (hero) { case __ClosureCtx_6846_TierItemFoundScoring.Ctx(_, __param): __param; })), 0.7, null);
    }

    public static function __anon_16530(): Void {
    }

    public static function __anon_16533(): Void {
    }

    public static function __anon_16536(): Void {
    }

    public static function __anon_16538(f: ((String) -> Void)): Void {
        f("anim");
    }

    public static function __anon_16539(): Void {
    }
}
