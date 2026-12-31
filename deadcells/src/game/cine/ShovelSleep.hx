// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ShovelSleep extends GameCinematic {
    public function new(hero: en.Hero, campFire: en.inter.ShovelCampFire) {
        super();
        this.cm.create({
            hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_1", null), null, null, null);
            end;
            hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_2", null), null, null, null);
            end;
            hero.closeSay();
            hero.dx = 0.0;
            this.walkUntil(hero, (campFire.cx - 4) * 24, -1, 0.1, true, function() {
                var dir: Int;
                if (campFire == null) {
                    dir = hero.dir;
                } else {
                    var heroCellX: Float = hero.cx + hero.xr;
                    dir = ((campFire.cx + campFire.xr) * 24.0 < heroCellX * 24.0 ? -1 : 1);
                }
                var dir2: Int = (dir >= 0 ? 1 : -1);
                if (hero.onDirChange != null && hero.dir != dir2) {
                    hero.onDirChange(dir2);
                }
                @:bypassAccessor hero.dir = dir2;
                this.cm.signal("continue");
            });
            end("continue");
            hero.spr.get_anim().play("sit", null, null).stopOnLastFrame().onEnd(() -> this.cm.signal("next"));
            end("next");
            500;
            hero._level.scroller.croppingStep = 10.0;
            hero._level.scroller.croppingWidthFactor = 1.5;
            hero.spr.get_anim().play("sitSleep", null, null).setSpeed(0.4).stopOnLastFrame();
            hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
            pr.Game.ME.hud.hide(null);
            hero.closeSay();
            500;
            hero._level.scroller.croppingRatio = 0.2;
            this.tw.createMs(hero._level.scroller.croppingRatio, 0.2>1.0, TType.TEaseOut, 3500.0);
            3500;
            campFire.fire.remove();
            campFire.fireSfx.stop();
            campFire.spr.set(null, "SKR_ash");
            campFire.spr.setCenterRatio(0.75, 1.0);
            tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "KingScepter", campFire.cx + 2, campFire.cy);
            hero.spr.get_anim().stopWithStateAnims();
            hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            900;
            this.tw.createMs(hero._level.scroller.croppingRatio, 0.0, 2000);
            2200;
            hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_3", null), null, null, null);
            hero.dir = 1;
            end;
            hero.closeSay();
            pr.Game.ME.hud.show(null);
            this.destroyed = true;
        });
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }
}
