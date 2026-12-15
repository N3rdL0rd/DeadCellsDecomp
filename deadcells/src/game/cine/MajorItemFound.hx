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
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, e, cast 48, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_meta.wav", hxd.res.Sound) : hxd.res.Sound), 4.0, 1.0, 4.0);
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("what", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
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
        var _tween: Tween = tw2.create_(var5, var7, null, (hero.cx + hero.xr) * 24.0 + hero.dir * 35, null, 1200.0);
        _tween.end(function(): Void {

        var var3: String;
        if (null == null) {
            var3 = null;
        } else {
            var3 = Std.string(null);
        }
        (this.cm.signal)(var3);
    
        });
    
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
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.y = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, null, 800.0);
    
        }, 0, null);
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
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {

    
        }, 300, null);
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
        var _tween: Tween = tw2.create_(var5, var7, null, (hero.cx + hero.xr) * 24.0 + hero.dir * 20, TType.TEaseOut, 200.0);
        _tween.end(function(): Void {

        var var3: String;
        if (null == null) {
            var3 = null;
        } else {
            var3 = Std.string(null);
        }
        (this.cm.signal)(var3);
    
        });
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.spr.get_anim().unsuspend();
    }, 0, null);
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
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, 4477883, 0.9);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("carryItem", null, null).stopOnLastFrame();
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
        var _tween: Tween = tw2.create_(var5, var7, (hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cx + hero.xr) * 24.0, null, 300.0);
    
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
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.y = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, hero.get_headY() - 20.0, null, 450.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemShine(this.icon.x, this.icon.y - this.icon.tile.height * 0.5, 2596568);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("secretPortal", null, null);
    }, 0, null);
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
        this.cm.__add(function(): Void {

    
        }, 750, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().suspend();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.3;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(4105418, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemPick(this.icon.x, this.icon.y - this.icon.tile.height * 0.5, 4105418);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.icon.set_visible(false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        hero.setHeadMode(tool.HeadMode.Electric(905458, 2981185), 1.2, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1400, null);
        this.cm.__add(function(): Void {
        hero.applyItemPickEffect(e, item);
    }, 0, null);
        if (onComplete != null) {
            this.cm.__add(function(): Void {
        onComplete(true);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        hero.spr.get_anim().unsuspend();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        e.destroy();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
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























}
