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
        var enumParam: String;
        this.iconYr = 1.0;
        super();
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(enumParam223):
                enumParam = enumParam223;
            case Active(enumParam224):
                enumParam = enumParam224;
            case Talisman(enumParam225):
                enumParam = enumParam225;
            case BagItem(enumParam226):
                enumParam = enumParam226;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam227):
                enumParam = enumParam227;
            case PreciousLoot(enumParam228):
                enumParam = enumParam228;
            case Meta(enumParam229):
                enumParam = enumParam229;
            case Perk(enumParam230):
                enumParam = enumParam230;
            case Skin(enumParam231):
                enumParam = enumParam231;
            case Head(enumParam232):
                enumParam = enumParam232;
            case Aspect(enumParam233):
                enumParam = enumParam233;
            case BossRushStatueUnlock(enumParam234):
                enumParam = enumParam234;
        }
        this.icon = Icon.createItemIcon(enumParam, null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
        var icon: Icon = this.icon;
        icon.x = iconX;
        icon.y = iconY - ih * 0.5;
        e.visible = false;
        e.disableAllPhysics();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, e, cast 48, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "walk");
        this.cm.__add(function(): Void {
        var audioTmp = Audio.ME;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playJingle((cast loaderTmp.loadCache("sfx/inter/pick_meta.wav", hxd.res.Sound) : hxd.res.Sound), 4.0, 1.0, 4.0);
    }, 0, null);
        this.cm.__add(function() {
        var play: AnimManager = hero.spr.get_anim().play("what", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        play.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, null, (hero.cx + hero.xr) * 24.0 + hero.dir * 35, null, 1200.0);
        _tween.end(this.cm.signal.bind((null : Dynamic)));
        }, 0, null);
        this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.y; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.y = cast(this_, Float);
    }, null, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, null, 800.0);
        }, 0, null);
        this.cm.__add(function() {
        var getCdObject: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var frames: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var getCdObject2: CdInst = arg0Cd._getCdObject(192937984);
        if (getCdObject2 != null && frames < getCdObject2.frames && false) {
        } else {
            if (frames <= 0.0) {
                if (getCdObject2 != null) {
                    arg0Cd.cdList.remove(getCdObject2);
                    getCdObject2.frames = 0.0;
                    getCdObject2.cb = null;
                    arg0Cd.fastCheck.remove(getCdObject2.k);
                }
            } else {
                arg0Cd.fastCheck.set(192937984, true);
                if (getCdObject2 != null) {
                    getCdObject2.frames = frames;
                } else {
                    arg0Cd.cdList.push(new CdInst(192937984, frames));
                }
            }
            if (null != null) {
                if (frames <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    getCdObject = arg0Cd._getCdObject(192937984);
                    if (getCdObject == null) {
                        throw 'cannot bind onComplete(${192937984}): cooldown ${192937984} isn\'t running';
                    }
                    getCdObject.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        }, 300, null);
        this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, null, (hero.cx + hero.xr) * 24.0 + hero.dir * 20, TType.TEaseOut, 200.0);
        _tween.end(this.cm.signal.bind((null : Dynamic)));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.spr.get_anim().unsuspend();
    }, 0, null);
        this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (getCdObject2 in arg0Cd.cdList) {
            if (getCdObject2.k == 192937984) {
                arg0Cd.cdList.remove(getCdObject2);
                getCdObject2.frames = 0.0;
                getCdObject2.cb = null;
                arg0Cd.fastCheck.remove(getCdObject2.k);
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
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.x; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.x = cast(this_, Float);
    }, (hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cx + hero.xr) * 24.0, null, 300.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.icon.y; }, function(this_: Dynamic) {
        var icon: Icon = this.icon;
        icon.y = cast(this_, Float);
    }, null, hero.get_headY() - 20.0, null, 450.0);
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
        var getCdObject: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd._setCd(192937984, 99999.0 * this.cd.baseFps, false, null);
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
        var value: Null<Float> = 0.5;
        var value2: Null<Float> = 0.3;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(4105418, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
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
            this.icon.setCenterRatio(0.5 + Math.random() * 0.1 * (Std.random(2) * 2 - 1), this.iconYr + Math.random() * 0.1 * (Std.random(2) * 2 - 1));
        } else {
            this.icon.setCenterRatio(0.5, this.iconYr);
        }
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
