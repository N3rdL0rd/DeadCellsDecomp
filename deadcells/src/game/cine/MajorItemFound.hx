// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class MajorItemFound extends GameCinematic {
    public var icon: Icon;
    public var iconYr: Float;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        this.iconYr = 1.0;
        super();
        this.icon = Icon.createItemIcon(item.getKindId(), null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
        var icon: Icon = this.icon;
        icon.x = iconX;
        icon.y = iconY - ih * 0.5;
        e.visible = false;
        e.disableAllPhysics();
        this.cm.create({
            this.heroWalkUntilEntity(hero, e, cast 48, 2.0, null);
            end("walk");
            Audio.ME.playJingle(hxd.Res.sfx.inter.pick_meta, 4.0, 1.0, 4.0);
            hero.spr.get_anim().play("what", null, null).setSpeed(0.5).stopOnLastFrame();
            200;
            this.tw.createMs(this.icon.x, (hero.cx + hero.xr) * 24.0 + hero.dir * 35, 1200.0).end(this.cm.signal.bind((null : Dynamic)));
            this.tw.createMs(this.icon.y, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, 800.0);
            this.cd.setS("shake", 99999.0);
            end;
            300;
            this.tw.createMs(this.icon.x, (hero.cx + hero.xr) * 24.0 + hero.dir * 20, TType.TEaseOut, 200.0).end(this.cm.signal.bind((null : Dynamic)));
            end;
            hero.spr.get_anim().unsuspend();
            this.cd.unset("shake");
            pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, 4477883, 0.9);
            hero.spr.get_anim().play("carryItem", null, null).stopOnLastFrame();
            this.tw.createMs(this.icon.x, (hero.cx + hero.xr) * 24.0 + hero.dir * 20>(hero.cx + hero.xr) * 24.0, 300.0);
            this.tw.createMs(this.icon.y, hero.get_headY() - 20.0, 450.0);
            600;
            pr.Game.ME.curLevel.fx.majorItemShine(this.icon.x, this.icon.y - this.icon.tile.height * 0.5, 2596568);
            1000;
            hero.spr.get_anim().play("secretPortal", null, null);
            this.cd.setF("shake", 99999.0 * this.cd.baseFps, true, null);
            750;
            hero.spr.get_anim().suspend();
            pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
            100;
            pr.Game.ME.curLevel.fx.flashMask(4105418, 0.5, 0.3);
            pr.Game.ME.curLevel.fx.majorItemPick(this.icon.x, this.icon.y - this.icon.tile.height * 0.5, 4105418);
            this.icon.set_visible(false);
            200;
            hero.setHeadMode(tool.HeadMode.Electric(905458, 2981185), 1.2, null);
            1400;
            hero.applyItemPickEffect(e, item);
            if (onComplete != null) {
                onComplete(true);
            }
            hero.spr.get_anim().unsuspend();
            hero.spr.get_anim().stopWithStateAnims();
            400;
            200;
            e.destroy();
            this.destroyed = true;
        });
    }

    public override function update(): Void {
        super.update();
        if (this.cd.has("shake")) {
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
