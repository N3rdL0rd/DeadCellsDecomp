// This file has been completely decompiled.
package cine;

import level.Platform;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.icon.Icon;

class TierItemFoundScoring extends GameCinematic {
    public var icon: Icon;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        var enumParam: String;
        var str: String;
        var c: Int;
        super();
        hero.cancelVelocities();
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(var11):
                enumParam = var11;
                str = var11;
            case Active(var46):
                enumParam = var46;
                str = var46;
            case Talisman(var47):
                enumParam = var47;
                str = var47;
            case BagItem(var48):
                enumParam = var48;
                str = var48;
            case __D_Passive:
                str = null;
            case Consumable(var50):
                enumParam = var50;
                str = var50;
            case PreciousLoot(var51):
                enumParam = var51;
                str = var51;
            case Meta(value):
                enumParam = value;
                str = value;
            case Perk(var53):
                enumParam = var53;
                str = var53;
            case Skin(var54):
                enumParam = var54;
                str = var54;
            case Head(var55):
                enumParam = var55;
                str = var55;
            case Aspect(var56):
                enumParam = var56;
                str = var56;
            case BossRushStatueUnlock(var57):
                enumParam = var57;
                str = var57;
        }
        this.icon = Icon.createItemIcon(str, null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
        var icon: Icon = this.icon;
        icon.x = iconX;
        icon.y = iconY - ih * 0.5;
        var itemKind2: tool.InventItemKind = item.kind;
        switch (itemKind2) {
            case Weapon(enumParam285):
                enumParam = enumParam285;
            case Active(enumParam286):
                enumParam = enumParam286;
            case Talisman(enumParam287):
                enumParam = enumParam287;
            case BagItem(enumParam288):
                enumParam = enumParam288;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam289):
                enumParam = enumParam289;
            case PreciousLoot(enumParam290):
                enumParam = enumParam290;
            case Meta(enumParam291):
                enumParam = enumParam291;
            case Perk(enumParam292):
                enumParam = enumParam292;
            case Skin(enumParam293):
                enumParam = enumParam293;
            case Head(enumParam294):
                enumParam = enumParam294;
            case Aspect(enumParam295):
                enumParam = enumParam295;
            case BossRushStatueUnlock(enumParam296):
                enumParam = enumParam296;
        }
        if (enumParam == null) {
            c = 4477883;
        } else {
            c = switch (enumParam) {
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
            this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "walk");
            this.cm.__add(function() {
        var play: AnimManager = hero.spr.get_anim().play("throw", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 2.0;
        }
    }, 0, null);
            this.cm.__add(function() {
        var value2: Float;
        var left: Int;
        var value3: Float = hero.dir * 0.1;
        if (hero.life > 0 && !hero.destroyed) {
            var n: Int = (value3 > 0.0 ? 1 : -1);
            var value4: Float = 0.5 + (hero.dx + hero.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
            if (hero.get_pf() == null) {
                value2 = 0.0;
            } else {
                var value5: Float = hero.cx + hero.xr;
                if (n == -1) {
                    left = hero.get_pf().left;
                } else {
                    var pf: Platform = hero.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value6: Float = value5 - left;
                value2 = (value6 < 0.0 ? -value6 : value6);
            }
            if (value4 < value2) {
                hero.bump(value3, 0.0, true);
            }
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> (cast (e) : en.inter.UpgradeShrine).breakIt(), 100, null);
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 100, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.5, 0.5, 0.1);
    }, 0, null);
            this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, null, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, TType.TEaseIn, 60.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.y; }, function(ih_cap: Dynamic) {
        var icon: Icon = this.icon;
        icon.y = cast(ih_cap, Float);
    }, null, (hero.cy + hero.yr) * 24.0 - 10.0 - ih * 0.5, TType.TEaseIn, 60.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.rotation; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.rotation = cast(this_, Float);
    }, hero.dir * 0.6, hero.dir * 0.3, TType.TEaseIn, 150.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 125, null);
            this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/inter/pick_power.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, c, 0.7);
        }, 0, null);
        } else {
            this.cm.__add(function(): Void {
        e.destroy();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "walk");
            this.cm.__add(function() {
        var play: AnimManager = hero.spr.get_anim().play("rise", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, (hero.cx + hero.xr) * 24.0 + hero.dir * 20, TType.TEaseOut, 250.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.y; }, function(ih_cap: Dynamic) {
        var icon: Icon = this.icon;
        icon.y = cast(ih_cap, Float);
    }, (hero.cy + hero.yr) * 24.0 + 9.0 - ih * 0.5, (hero.cy + hero.yr) * 24.0 - 20.0 - ih * 0.5, TType.TEaseIn, 250.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.rotation; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.rotation = cast(this_, Float);
    }, hero.dir * 0.6, hero.dir * 0.3, TType.TEaseIn, 250.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, c, 0.7), 400, null);
        }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
            pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_shield_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        }, 400, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 100, null);
        }
        this.cm.__add(function() {
        var value2: Float;
        var left: Int;
        var value3: Float = hero.dir * 0.1;
        if (hero.life > 0 && !hero.destroyed) {
            var n: Int = (value3 > 0.0 ? 1 : -1);
            var value4: Float = 0.5 + (hero.dx + hero.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
            if (hero.get_pf() == null) {
                value2 = 0.0;
            } else {
                var value5: Float = hero.cx + hero.xr;
                if (n == -1) {
                    left = hero.get_pf().left;
                } else {
                    var pf: Platform = hero.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value6: Float = value5 - left;
                value2 = (value6 < 0.0 ? -value6 : value6);
            }
            if (value4 < value2) {
                hero.bump(value3, 0.0, true);
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function() {
        var value7: Float;
        var left2: Int;
        var n: Float = -hero.dir * 0.05;
        var life: Int = hero.life;
        if (life > 0 && !hero.destroyed) {
            var n2: Int = (n > 0.0 ? 1 : -1);
            var value5: Float = 0.5 + (hero.dx + hero.bdx + (n < 0.0 ? -n : n)) * 5.0;
            if (hero.get_pf() == null) {
                value7 = 0.0;
            } else {
                var value6: Float = hero.cx + hero.xr;
                if (n2 == -1) {
                    left2 = hero.get_pf().left;
                } else {
                    var pf: Platform = hero.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                var value: Float = value6 - left2;
                value7 = (value < 0.0 ? -value : value);
            }
            if (value5 < value7) {
                hero.bump(n, 0.0, true);
            }
        }
    }, 100, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, null, (hero.cx + hero.xr) * 24.0, TType.TEaseIn, 100.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.y; }, function(ih_cap: Dynamic) {
        var icon: Icon = this.icon;
        icon.y = cast(ih_cap, Float);
    }, null, (hero.cy + hero.yr) * 24.0 - hero.hei - 16.0 - ih * 0.5, TType.TEaseIn, 100.0);
        }, 0, null);
        this.cm.__add(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.icon.rotation; }, function(_setV: Dynamic) {
        var arg0Icon: Icon = this.icon;
        arg0Icon.rotation = cast(_setV, Float);
        }, null, 0.0, TType.TEaseOut, 100.0);
    }, 0, null);
        this.cm.__add(function() {
        var play: AnimManager = hero.spr.get_anim().play("carryItem", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 4.0;
        }
        play.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 150, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemShine(this.icon.x, this.icon.y, c);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 100, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemPick(this.icon.x, this.icon.y, c);
        }, 0, null);
        this.cm.__add(function(): Void {
        hero.setHeadMode(tool.HeadMode.Electric(c, c), 0.7, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        this.icon.set_visible(false);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 50, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hideBars(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 50, null);
        this.cm.__add(function(): Void {
        hero.applyItemPickEffect(e, item);
    }, 0, null);
        if (onComplete != null) {
            this.cm.__add(function(): Void {
        onComplete(true);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        }, 25, null);
        this.cm.__add(() -> {
        var play: AnimManager = hero.spr.get_anim().play("carryItem", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 2.0;
        }
        var bind: (Void -> Void) = this.cm.signal.bind("anim");
        play.reverse().onEnd(bind);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
        this.icon = null;
    }
}
