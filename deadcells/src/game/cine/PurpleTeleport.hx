// This file has been completely decompiled.
package cine;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;

class PurpleTeleport extends GameCinematic {
    public var mask: h2d.Bitmap;
    public var container: TopFx;

    public function new(hero: en.Hero, from: Entity, onComplete: (Void -> Void)) {
        super();
        var hero: en.Hero = pr.Game.ME.hero;
        var totalTime: Float = 4.1;
        this.container = new TopFx(null);
        hero._level.scroller.addChildAt(this.container, Const.DP_FOREGROUND_FX);
        this.mask = new h2d.Bitmap(h2d.Tile.fromColor(16777215, 1, 1, null, null), this.container);
        var maskTile: h2d.Tile = this.mask.tile;
        maskTile.dx = -Std.int(0.5 * maskTile.width);
        maskTile.dy = -Std.int(0.5 * maskTile.height);
        this.mask.alpha = 0.0;
        this.cm.create({
            this.heroWalkUntil(hero, (from.cx + from.xr) * 24.0, hero.dir, (null : (Void -> Void)));
            end;
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.reverse_room_use_1, null, null, null);
            hero.spr.get_anim().play("teleport", null, null).stopOnLastFrame();
            hero.setAffectS(4, totalTime);
            hero.disableRepellingForS(totalTime, true);
            hero.lockControlsS(totalTime);
            hero.cancelVelocities();
            1000;
            pr.Game.ME.curLevel.fx.purpleTeleportLightBeam((hero.cx + hero.xr) * 24.0, 16777215, 60, 0.3, cast 1, 0.3);
            300;
            hero.spr.blendMode = h2d.BlendMode.Add;
            this.tw.createMs(hero.sprAlpha, 0.0, 1000.0);
            1300;
            this.tw.createMs(this.mask.alpha, 0>1.0, 1000);
            1500;
            onComplete();
        });
    }

    public override function onDispose(): Void {
        super.onDispose();
        var mask: h2d.Bitmap = this.mask;
        if (mask != null && mask.parent != null) {
            mask.parent.removeChild(mask);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var mask2: h2d.Bitmap = this.mask;
        mask2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var mask3: h2d.Bitmap = this.mask;
        mask3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var mask4: h2d.Bitmap = this.mask;
        mask4.x = pr.Game.ME.curLevel.viewport.x - this.mask.scaleX * 0.5;
        var mask5: h2d.Bitmap = this.mask;
        mask5.y = pr.Game.ME.curLevel.viewport.y - this.mask.scaleY * 0.5;
    }
}
