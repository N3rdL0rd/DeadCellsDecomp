// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.Platform;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.icon.Icon;

class TierItemFound extends GameCinematic {
    public var icon: Icon;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        var flag: Bool;
        super();
        hero.cancelVelocities();
        var itemKind: tool.InventItemKind = item.kind;
        var enumParam: String;
        var str: String;
        switch (itemKind) {
            case Weapon(var11):
                enumParam = var11;
                str = var11;
            case Active(var66):
                enumParam = var66;
                str = var66;
            case Talisman(var67):
                enumParam = var67;
                str = var67;
            case BagItem(var68):
                enumParam = var68;
                str = var68;
            case __D_Passive:
                str = null;
            case Consumable(var70):
                enumParam = var70;
                str = var70;
            case PreciousLoot(var71):
                enumParam = var71;
                str = var71;
            case Meta(var72):
                enumParam = var72;
                str = var72;
            case Perk(var73):
                enumParam = var73;
                str = var73;
            case Skin(var74):
                enumParam = var74;
                str = var74;
            case Head(var75):
                enumParam = var75;
                str = var75;
            case Aspect(var76):
                enumParam = var76;
                str = var76;
            case BossRushStatueUnlock(var77):
                enumParam = var77;
                str = var77;
        }
        this.icon = Icon.createItemIcon(str, null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        var icon: Icon = this.icon;
        icon.x = iconX;
        icon.y = iconY - ih * 0.5;
        var itemKind2: tool.InventItemKind = item.kind;
        switch (itemKind2) {
            case Weapon(enumParam399):
                enumParam = enumParam399;
            case Active(enumParam400):
                enumParam = enumParam400;
            case Talisman(enumParam401):
                enumParam = enumParam401;
            case BagItem(enumParam402):
                enumParam = enumParam402;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam403):
                enumParam = enumParam403;
            case PreciousLoot(enumParam404):
                enumParam = enumParam404;
            case Meta(enumParam405):
                enumParam = enumParam405;
            case Perk(enumParam406):
                enumParam = enumParam406;
            case Skin(enumParam407):
                enumParam = enumParam407;
            case Head(enumParam408):
                enumParam = enumParam408;
            case Aspect(enumParam409):
                enumParam = enumParam409;
            case BossRushStatueUnlock(enumParam410):
                enumParam = enumParam410;
        }
        var c: Int;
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
        var fromShrine: Bool = Std.is(e, en.inter.UpgradeShrine) || Std.is(e, en.inter.ItemAltar) || Std.is(e, en.inter.RunicShrine);
        if (!fromShrine) {
            e.visible = false;
        }
        if (!Main.ME.options.speedrunMode) {
            this.cm.__beginNewQueue();
            if (fromShrine) {
                this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 0, "walk");
                this.cm.__add(function(): Void {
        hero.hasGravity = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        hero.spr.get_anim().play("throw", null, null);
    }, 0, null);
                this.cm.__add(function() {
        var value2: Float;
        var value3: Float;
        var left: Int;
        var pf: Platform;
        var value4: Float;
        var value5: Float = hero.dir * 0.1;
        if (hero.life > 0 && !hero.destroyed) {
            var n: Int = (value5 > 0.0 ? 1 : -1);
            var value6: Float = 0.5 + (hero.dx + hero.bdx + (value5 < 0.0 ? -value5 : value5)) * 5.0;
            if (hero.get_pf() == null) {
                value2 = 0.0;
            } else {
                value3 = hero.cx + hero.xr;
                if (n == -1) {
                    left = hero.get_pf().left;
                } else {
                    pf = hero.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                value4 = value3 - left;
                value2 = {var rpTmp: Float = value4; rpTmp < 0.0 ? -rpTmp : rpTmp;};
            }
            if (value6 < value2) {
                hero.bump(value5, 0.0, true);
            }
        }
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 100, null);
                this.cm.__add(function(): Void {
        this.destroyItem(fromShrine, e);
    }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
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
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, null, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, TType.TEaseIn, 60.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.y; }, function(ih_cap: Dynamic) {
        var icon: Icon = this.icon;
        icon.y = cast(ih_cap, Float);
    }, null, (hero.cy + hero.yr) * 24.0 - 10.0 - ih * 0.5, TType.TEaseIn, 60.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.rotation; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.rotation = cast(this_, Float);
    }, hero.dir * 0.6, hero.dir * 0.3, TType.TEaseIn, 150.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        }, 250, null);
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
        this.destroyItem(fromShrine, e);
    }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
    }, 0, null);
                if (hero._level != null) {
                    var levelMap: LevelMap;
                    if (hero._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = hero._level.map;
                    }
                    if (levelMap != null) {
                        var levelMap2: LevelMap;
                        if (hero._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = hero._level.map;
                        }
                        var heroCx: Int = hero.cx;
                        var n2: Int = hero.cy + 1;
                        var levelMap3: LevelMap;
                        var cx: Int;
                        var cy: Int;
                        if (levelMap2.hasColl(heroCx, n2) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                            flag = true;
                        } else {
                            if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                if (hero._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = hero._level.map;
                                }
                                cx = hero.cx;
                                cy = hero.cy;
                                flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null);
    }, 0, null);
                    this.cm.__add(function(): Void {
        }, 0, "walk");
                }
                this.cm.__add(function(): Void {
        hero.hasGravity = false;
    }, 0, null);
                this.cm.__add(function() {
        var play: AnimManager = hero.spr.get_anim().play("rise", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
                this.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, (hero.cx + hero.xr) * 24.0 + hero.dir * 20, TType.TEaseOut, 250.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.y; }, function(ih_cap: Dynamic) {
        var icon: Icon = this.icon;
        icon.y = cast(ih_cap, Float);
    }, (hero.cy + hero.yr) * 24.0 + 9.0 - ih * 0.5, (hero.cy + hero.yr) * 24.0 - 20.0 - ih * 0.5, TType.TEaseIn, 250.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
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
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, c, 0.7); }, 400, null);
        }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_shield_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null); }, 400, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 250, null);
            }
            this.cm.__add(function() {
        var value2: Float;
        var value3: Float;
        var left: Int;
        var pf: Platform;
        var value4: Float;
        var value5: Float = hero.dir * 0.1;
        if (hero.life > 0 && !hero.destroyed) {
            var n: Int = (value5 > 0.0 ? 1 : -1);
            var value6: Float = 0.5 + (hero.dx + hero.bdx + (value5 < 0.0 ? -value5 : value5)) * 5.0;
            if (hero.get_pf() == null) {
                value2 = 0.0;
            } else {
                value3 = hero.cx + hero.xr;
                if (n == -1) {
                    left = hero.get_pf().left;
                } else {
                    pf = hero.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                value4 = value3 - left;
                value2 = {var rpTmp: Float = value4; rpTmp < 0.0 ? -rpTmp : rpTmp;};
            }
            if (value6 < value2) {
                hero.bump(value5, 0.0, true);
            }
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(function() {
        var value4: Float;
        var pf: Platform;
        var flag: Float;
        var n: Float = -hero.dir * 0.05;
        var life: Int = hero.life;
        if (life > 0 && !hero.destroyed) {
            var n3: Int = (n > 0.0 ? 1 : -1);
            var value3: Float = 0.5 + (hero.dx + hero.bdx + (n < 0.0 ? -n : n)) * 5.0;
            var value7: Float;
            if (hero.get_pf() == null) {
                value7 = 0.0;
            } else {
                value4 = hero.cx + hero.xr;
                var left2: Int;
                if (n3 == -1) {
                    left2 = hero.get_pf().left;
                } else {
                    pf = hero.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                flag = value4 - left2;
                value7 = {var rpTmp: Float = flag; rpTmp < 0.0 ? -rpTmp : rpTmp;};
            }
            if (value3 < value7) {
                hero.bump(n, 0.0, true);
            }
        }
    }, 100, null);
        }, 0, null);
            this.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, null, (hero.cx + hero.xr) * 24.0, TType.TEaseIn, 200.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.y; }, function(ih_cap: Dynamic) {
        var icon: Icon = this.icon;
        icon.y = cast(ih_cap, Float);
    }, null, (hero.cy + hero.yr) * 24.0 - hero.hei - 16.0 - ih * 0.5, TType.TEaseIn, 200.0);
        }, 0, null);
            this.cm.__add(function() {
        var fn: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.icon.rotation; }, function(_setV: Dynamic) {
        var arg0Icon: Icon = this.icon;
        arg0Icon.rotation = cast(_setV, Float);
        }, null, 0.0, TType.TEaseOut, 250.0);
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = hero.spr.get_anim().play("carryItem", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 2.0;
        }
        play.stopOnLastFrame();
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 350, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemShine(this.icon.x, this.icon.y, c);
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 300, null);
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
        }, 250, null);
            this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.hideBars(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 250, null);
            this.cm.__add(function(): Void {
        hero.applyItemPickEffect(e, item);
    }, 0, null);
            if (onComplete != null) {
                this.cm.__add(function(): Void {
        onComplete(true);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        }, 150, null);
            this.cm.__add(() -> {
        var rpSignal = this.cm.signal;
            var value = function(): Void { rpSignal("anim"); };
        hero.spr.get_anim().play("carryItem", null, null).reverse().onEnd(value);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "anim");
            this.cm.__add(function(): Void {
        hero.setAffectS(5, 0.3);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        } else {
            this.destroyItem(fromShrine, e);
            pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
            hero.setHeadMode(tool.HeadMode.Electric(c, c), 0.7, null);
            this.icon.set_visible(false);
            super.hideBars(null);
            HUD.ME.show(null);
            hero.applyItemPickEffect(e, item);
            if (onComplete != null) {
                onComplete(true);
            }
            hero.setAffectS(5, 0.3);
            this.destroyed = true;
        }
    }

    public function destroyItem(fromShrine: Bool, e: Entity): Void {
        if (fromShrine) {
            if (Std.is(e, en.inter.UpgradeShrine)) {
                (cast e : en.inter.UpgradeShrine).breakIt();
            } else {
                if (Std.is(e, en.inter.RunicShrine)) {
                    (cast e : en.inter.RunicShrine).breakIt();
                } else {
                    if (Std.is(e, en.inter.ItemAltar)) {
                        (cast e : en.inter.ItemAltar).disable(true);
                    }
                }
            }
        } else {
            e.destroy();
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
        this.icon = null;
        pr.Game.ME.hero.hasGravity = true;
    }
}
