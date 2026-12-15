// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.Platform;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.icon.Icon;





class TierItemFound extends GameCinematic {
    public var icon: Icon;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        var var13: String = "";
        var var12: String = "";
        var c: Int;
        var var45: LevelMap;
        var var198: LevelMap;
        var heroCx: Int;
        var var202: Int;
        var heroYr: Float;
        var var48: LevelMap;
        var groundYr: Float;
        var var52: Bool;
        var var231: LevelMap;
        var var233: Int;
        var var234: Int;
        super();
        hero.cancelVelocities();
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(var11):
                var13 = var11;
                var12 = var11;
            case Active(var66):
                var13 = var66;
                var12 = var66;
            case Talisman(var67):
                var13 = var67;
                var12 = var67;
            case BagItem(var68):
                var13 = var68;
                var12 = var68;
            case __D_Passive:
                var12 = null;
            case Consumable(var70):
                var13 = var70;
                var12 = var70;
            case PreciousLoot(var71):
                var13 = var71;
                var12 = var71;
            case Meta(var72):
                var13 = var72;
                var12 = var72;
            case Perk(var73):
                var13 = var73;
                var12 = var73;
            case Skin(var74):
                var13 = var74;
                var12 = var74;
            case Head(var75):
                var13 = var75;
                var12 = var75;
            case Aspect(var76):
                var13 = var76;
                var12 = var76;
            case BossRushStatueUnlock(var77):
                var13 = var77;
                var12 = var77;
        }
        this.icon = Icon.createItemIcon(var12, null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.x = iconX;
        icon2.posChanged = true;
        icon2.y = iconY - ih * 0.5;
        var itemKind2: tool.InventItemKind = item.kind;
        switch (itemKind2) {
            case Weapon(enumParam399):
                var13 = enumParam399;
            case Active(enumParam400):
                var13 = enumParam400;
            case Talisman(enumParam401):
                var13 = enumParam401;
            case BagItem(enumParam402):
                var13 = enumParam402;
            case __D_Passive:
                var13 = null;
            case Consumable(enumParam403):
                var13 = enumParam403;
            case PreciousLoot(enumParam404):
                var13 = enumParam404;
            case Meta(enumParam405):
                var13 = enumParam405;
            case Perk(enumParam406):
                var13 = enumParam406;
            case Skin(enumParam407):
                var13 = enumParam407;
            case Head(enumParam408):
                var13 = enumParam408;
            case Aspect(enumParam409):
                var13 = enumParam409;
            case BossRushStatueUnlock(enumParam410):
                var13 = enumParam410;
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

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, TType.TEaseIn, 60.0);
    
        }, 0, null);
                this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(ih_cap: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.y = cast(ih_cap, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (hero.cy + hero.yr) * 24.0 - 10.0 - ih * 0.5, TType.TEaseIn, 60.0);
    
        }, 0, null);
                this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.icon.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.rotation = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, hero.dir * 0.6, hero.dir * 0.3, TType.TEaseIn, 150.0);
    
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
                    if (hero._level == null) {
                        var45 = null;
                    } else {
                        var45 = hero._level.map;
                    }
                    if (var45 != null) {
                        if (hero._level == null) {
                            var198 = null;
                        } else {
                            var198 = hero._level.map;
                        }
                        heroCx = hero.cx;
                        var202 = hero.cy + 1;
                        if (heroCx < 0 || heroCx >= var198.wid || var202 < 0 || var202 >= var198.hei || var198.collisions[heroCx + var202 * var198.wid] & 1 != 0) {
                            heroYr = hero.yr;
                            if (hero._level == null) {
                                var48 = null;
                            } else {
                                var48 = hero._level.map;
                            }
                            groundYr = var48.getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr);
                            if (heroYr >= groundYr && hero.dy == 0.0) {
                                var52 = true;
                            } else {
                                if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                    if (hero._level == null) {
                                        var231 = null;
                                    } else {
                                        var231 = hero._level.map;
                                    }
                                    var233 = hero.cx;
                                    var234 = hero.cy;
                                    var52 = var233 >= 0 && var233 < var231.wid && var234 >= 0 && var234 < var231.hei && var231.collisions[var233 + var234 * var231.wid] & 512 != 0;
                                } else {
                                    var52 = false;
                                }
                            }
                        } else {
                            if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                if (hero._level == null) {
                                    var231 = null;
                                } else {
                                    var231 = hero._level.map;
                                }
                                var233 = hero.cx;
                                var234 = hero.cy;
                                var52 = var233 >= 0 && var233 < var231.wid && var234 >= 0 && var234 < var231.hei && var231.collisions[var233 + var234 * var231.wid] & 512 != 0;
                            } else {
                                var52 = false;
                            }
                        }
                    } else {
                        var52 = false;
                    }
                } else {
                    var52 = false;
                }
                if (var52) {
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
        var play2: AnimManager = hero.spr.get_anim().play("rise", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
                this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, (hero.cx + hero.xr) * 24.0 + hero.dir * 20, TType.TEaseOut, 250.0);
    
        }, 0, null);
                this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(ih_cap: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.y = cast(ih_cap, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, (hero.cy + hero.yr) * 24.0 + 9.0 - ih * 0.5, (hero.cy + hero.yr) * 24.0 - 20.0 - ih * 0.5, TType.TEaseIn, 250.0);
    
        }, 0, null);
                this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.icon.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.rotation = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, hero.dir * 0.6, hero.dir * 0.3, TType.TEaseIn, 250.0);
    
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
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_shield_charge.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null), 400, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 250, null);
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
            this.cm.__add(function(): Void {

        this.cm.__addParallel(function() {
        var var35: Float;
        var var41: Float;
        var var44: Int;
        var pf: Platform;
        var var52: Float;
        var var18: Float = -hero.dir * 0.05;
        var life2: Int = hero.life;
        if (life2 > 0 && !hero.destroyed) {
            var var22: Int = (var18 > 0.0 ? 1 : -1);
            var var32: Float = 0.5 + (hero.dx + hero.bdx + (var18 < 0.0 ? -var18 : var18)) * 5.0;
            if (hero.get_pf() == null) {
                var35 = 0.0;
            } else {
                var41 = hero.cx + hero.xr;
                if (var22 == -1) {
                    var44 = hero.get_pf().left;
                } else {
                    pf = hero.get_pf();
                    var44 = pf.left + pf.wid - 1 + 1;
                }
                var52 = var41 - var44;
                var35 = (var52 < 0.0 ? -var52 : var52);
            }
            if (var32 < var35) {
                hero.bump(var18, 0.0, true);
            }
        }
    }, 100, null);
    
        }, 0, null);
            this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.icon.x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (hero.cx + hero.xr) * 24.0, TType.TEaseIn, 200.0);
    
        }, 0, null);
            this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.icon.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(ih_cap: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.y = cast(ih_cap, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (hero.cy + hero.yr) * 24.0 - hero.hei - 16.0 - ih * 0.5, TType.TEaseIn, 200.0);
    
        }, 0, null);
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
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.0, TType.TEaseOut, 250.0);
    }, 0, null);
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("carryItem", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 2.0;
        }
        play2.stopOnLastFrame();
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
        var var5: (Void -> Void) = function(): Void {

        (this.cm.signal)("anim");
    
        };
        hero.spr.get_anim().play("carryItem", null, null).reverse().onEnd(var5);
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
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
        this.icon = null;
        pr.Game.ME.hero.hasGravity = true;
    }



























}
