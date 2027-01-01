// This file has been completely decompiled.
package en.inter.exit;

import cine.ExitLevelWalk;
import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class Billboard extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [44673, 52268, 47977, 38538];

    public var lanternA: HSpriteBE;
    public var lanternB: HSpriteBE;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, orientation: Null<Int>) {
        super(lvl, x, y, destLevel, null, null);
        this.hei = 120.0;
        if (orientation != null) {
            this.dir = cast(orientation, Int);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        super.initSprite(this._level.slib, "exitBillboard", 0.5, cast 1, layer, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this.addLanternFx();
        var light: tool.EntityLight = super.createConfLight("Exit");
        if (this.destColor != null) {
            var destColor2: Int = cast(this.destColor, Int);
            light.invalidateDebug = true;
            light.l.setColor(destColor2);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var gadd: HSpriteBE = assetsFx.hbe_get(lDispSbAddProps, "exitGroundGlow", 0, (this.dir > 0 ? cast 1 : cast 0), 1.0);
            gadd.scaleX = this.dir;
            var px: Int = (this.dir > 0 ? this._level.map.viewportRect.xMax * 24 : this._level.map.viewportRect.xMin * 24);
            gadd.x = px;
            gadd.y = (this.cy + this.yr) * 24.0;
            var destColor3: Int = cast(this.destColor, Int);
            gadd.colorize(destColor3);
            gadd.a = 1.0;
        }
    }

    public function addLanternFx(): Void {
        var assetsFx: SpriteLib = Assets.fx;
        var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
        var hSpriteBE: HSpriteBE = assetsFx.hbe_get(lDispSbAddProps, "lanternFxA", 0, 0.5, 0.5);
        this.lanternA = hSpriteBE;
        this.lanternA.a = 0.5;
        var assetsFx2: SpriteLib = Assets.fx;
        var lDispSbAddProps2: HSpriteBatch = this._level.lDisp.sbAddProps;
        var hSpriteBE2: HSpriteBE = assetsFx2.hbe_get(lDispSbAddProps2, "lanternFxB", 0, 0.5, 0.5);
        this.lanternB = hSpriteBE2;
        this.lanternB.a = 0.5;
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        this.disposeGfx();
        this.initGfx();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.lanternA != null) {
            this.lanternA.remove();
            this.lanternA = null;
        }
        if (this.lanternB != null) {
            this.lanternB.remove();
            this.lanternB = null;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.lanternA != null) {
            this.lanternA.visible = !this.isOutOfGame && this.visible;
        }
        if (this.lanternB != null) {
            this.lanternB.visible = !this.isOutOfGame && this.visible;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.lanternA != null && this.lanternB != null) {
            var px: Float = this.spr.x + 49.0;
            var py: Float = this.spr.y - 72.0;
            var lanternA2: HSpriteBE = this.lanternA;
            lanternA2.x = px;
            lanternA2.y = py;
            var glow = this.lanternA;
            glow.a = 0.25 + Math.cos(pr.Game.ME.ftime * 0.005) * 0.2;
            var lanternB2: HSpriteBE = this.lanternB;
            lanternB2.x = px;
            lanternB2.y = py;
            var halo = this.lanternB;
            halo.a = 0.2 + this.lanternA.a * 0.12 + Math.random() * 0.15;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.lanternA != null) {
            this.lanternA.remove();
            this.lanternA = null;
        }
        if (this.lanternB != null) {
            this.lanternB.remove();
            this.lanternB = null;
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (by.isOnGround()) {
            return super.canBeActivated(by);
        }
        return false;
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        new ExitLevelWalk(this._level.game, hero, this, this.destLevel);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.Billboard.__eclids;
    }
}
