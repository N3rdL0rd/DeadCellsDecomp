// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_6751;
import libs.Cooldown.CdInst;
class MajorItemFound extends GameCinematic {
    public var icon: Icon;
    public var iconYr: Float;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        var var12: String = "";
        this.iconYr = 1.0;
        super();
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(enumParam223):
                var12 = enumParam223;
            case Active(enumParam224):
                var12 = enumParam224;
            case Talisman(enumParam225):
                var12 = enumParam225;
            case BagItem(enumParam226):
                var12 = enumParam226;
            case __D_Passive:
                var12 = null;
            case Consumable(enumParam227):
                var12 = enumParam227;
            case PreciousLoot(enumParam228):
                var12 = enumParam228;
            case Meta(enumParam229):
                var12 = enumParam229;
            case Perk(enumParam230):
                var12 = enumParam230;
            case Skin(enumParam231):
                var12 = enumParam231;
            case Head(enumParam232):
                var12 = enumParam232;
            case Aspect(enumParam233):
                var12 = enumParam233;
            case BossRushStatueUnlock(enumParam234):
                var12 = enumParam234;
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
        e.visible = false;
        e.disableAllPhysics();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntilEntity(hero, e, cast 48, 2.0, null), 0, null);
        this.cm.__add(__anon_14596, 0, "walk");
        this.cm.__add(() -> Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_meta.wav", hxd.res.Sound) : hxd.res.Sound), 4.0, 1.0, 4.0), 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("what", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(__anon_14599, 200, null);
        this.cm.__add((__anon_14600).bind(__ClosureCtx_6751.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_14604).bind(__ClosureCtx_6751.Ctx(hero, this)), 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(192937984);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(192937984, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(192937984, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(192937984);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${192937984}): cooldown ${192937984} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_14608, 0, "");
        this.cm.__add(__anon_14609, 300, null);
        this.cm.__add((__anon_14610).bind(__ClosureCtx_6751.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_14614, 0, "");
        this.cm.__add(() -> hero.spr.get_anim().unsuspend(), 0, null);
        this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (var8 in arg0Cd.cdList) {
            if (var8.k == 192937984) {
                arg0Cd.cdList.remove(var8);
                var8.frames = 0.0;
                var8.cb = null;
                arg0Cd.fastCheck.remove(var8.k);
                break;
            }
        }
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, 4477883, 0.9), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("carryItem", null, null).stopOnLastFrame(), 0, null);
        this.cm.__add((__anon_14619).bind(__ClosureCtx_6751.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_14622).bind(__ClosureCtx_6751.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_14625, 600, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.majorItemShine(this.icon.x, this.icon.y - this.icon.tile.height * 0.5, 2596568), 0, null);
        this.cm.__add(__anon_14627, 1000, null);
        this.cm.__add(() -> hero.spr.get_anim().play("secretPortal", null, null), 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(192937984);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(192937984, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(192937984, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(192937984);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${192937984}): cooldown ${192937984} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_14630, 750, null);
        this.cm.__add(() -> hero.spr.get_anim().suspend(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0), 0, null);
        this.cm.__add(__anon_14633, 100, null);
        this.cm.__add(__anon_14634, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.majorItemPick(this.icon.x, this.icon.y - this.icon.tile.height * 0.5, 4105418), 0, null);
        this.cm.__add(() -> this.icon.set_visible(false), 0, null);
        this.cm.__add(__anon_14637, 200, null);
        this.cm.__add(() -> hero.setHeadMode(tool.HeadMode.Electric(905458, 2981185), 1.2, null), 0, null);
        this.cm.__add(__anon_14639, 1400, null);
        this.cm.__add(() -> hero.applyItemPickEffect(e, item), 0, null);
        if (onComplete != null) {
            this.cm.__add(() -> onComplete(true), 0, null);
        }
        this.cm.__add(() -> hero.spr.get_anim().unsuspend(), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(__anon_14644, 400, null);
        this.cm.__add(__anon_14645, 200, null);
        this.cm.__add(() -> e.destroy(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function update(): Void {
        super.update();
        if (this.cd.fastCheck.exists(192937984)) {
            var icon2: Icon = this.icon;
            var var7: Float = 0.5 + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            var iconYr2: Float = this.iconYr;
            var var9: Float = Math.random() * 0.1;
            var9 *= Std.random(2) * 2 - 1;
            icon2.setCenterRatio(var7, iconYr2 + var9);
        } else {
            this.icon.setCenterRatio(0.5, this.iconYr);
        }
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

    public static function __anon_14596(): Void {
    }

    public static function __anon_14599(): Void {
    }

    public static function __anon_14600(hero: __ClosureCtx_6751): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).dir * 35, null, 1200.0);
        _tween.end((__anon_14603).bind((switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).cm.signal));
    }

    public static function __anon_14603(f: ((String) -> Void)): Void {
        var var3: String;
        if (null == null) {
            var3 = null;
        } else {
            var3 = Std.string(null);
        }
        f(var3);
    }

    public static function __anon_14604(hero: __ClosureCtx_6751): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.y = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).hei * 0.5, null, 800.0);
    }

    public static function __anon_14608(): Void {
    }

    public static function __anon_14609(): Void {
    }

    public static function __anon_14610(hero: __ClosureCtx_6751): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).dir * 20, TType.TEaseOut, 200.0);
        _tween.end((__anon_14613).bind((switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).cm.signal));
    }

    public static function __anon_14613(f: ((String) -> Void)): Void {
        var var3: String;
        if (null == null) {
            var3 = null;
        } else {
            var3 = Std.string(null);
        }
        f(var3);
    }

    public static function __anon_14614(): Void {
    }

    public static function __anon_14619(hero: __ClosureCtx_6751): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, ((switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).dir * 20, ((switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).xr) * 24.0, null, 300.0);
    }

    public static function __anon_14622(hero: __ClosureCtx_6751): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = (switch (hero) { case __ClosureCtx_6751.Ctx(_, __param): __param; }).icon;
        icon2.posChanged = true;
        icon2.y = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (switch (hero) { case __ClosureCtx_6751.Ctx(__param, _): __param; }).get_headY() - 20.0, null, 450.0);
    }

    public static function __anon_14625(): Void {
    }

    public static function __anon_14627(): Void {
    }

    public static function __anon_14630(): Void {
    }

    public static function __anon_14633(): Void {
    }

    public static function __anon_14634(): Void {
        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.3;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(4105418, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_14637(): Void {
    }

    public static function __anon_14639(): Void {
    }

    public static function __anon_14644(): Void {
    }

    public static function __anon_14645(): Void {
    }
}
