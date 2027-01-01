// This file has been completely decompiled.
package en.inter.door;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class BossDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [30847, 30924, 47977, 38538];

    public var isMain: Bool;
    public var shine: Bool = true;
    public var bgFx: HSprite = null;

    public function new(lvl: pr.Level, cx: Int, cy: Int, isMain: Bool) {
        super(lvl, cx, cy);
        this.isMain = isMain;
        this.hei = 96.0;
        this.radius = 24.0;
        super.set_closed(true);
        this.autoClose = false;
    }

    public var isADlcPLevel(get, never): Bool;
    public function get_isADlcPLevel(): Bool {
        return this._level.map.infos.dlcId == Data.DlcKind.Purple;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("prisonBossDoor", "prisonBossDoorSide", "hingeBigDoors", null, null, null);
    }

    public function closeAndLock(onEnd: (Void -> Void)): Void {
        super.closeFast(onEnd);
        if (this.shine) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("shine", 1.5 * this.cd.baseFps, false);
        }
        this._level.game.hero.resetTpItems();
        this.locked = true;
        if (this.isADlcPLevel) {
            this.bgFx = new HSprite(super.getLevelAtlas("prisonBossDoorSideFx"), "prisonBossDoorSideFx");
            var bgFx: HSprite = this.bgFx;
            bgFx.x = this.getFootX();
            bgFx.y = this.getFootY();
            var loop: AnimManager = this.bgFx.anim.play("prisonBossDoorSideFx", null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = 0.2;
            }
            this.bgFx.setCenterRatio(0.5, 0.865);
            this._level.scroller.addChildAt(this.bgFx, Const.DP_ROOM_MAIN_BACK);
        }
    }

    public function openAndUnlock(dir: Int = 1): Void {
        super.open(dir, null, null);
        this.locked = false;
        if (this.bgFx != null) {
            var bgFx: HSprite = this.bgFx;
            if (bgFx != null && bgFx.parent != null) {
                bgFx.parent.removeChild(bgFx);
            }
            this.bgFx = null;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.bgFx != null) {
            var bgFx: HSprite = this.bgFx;
            if (bgFx != null && bgFx.parent != null) {
                bgFx.parent.removeChild(bgFx);
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed && !this.locked) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(Lang.t._("Ouvrir"), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.shine) {
            if (this._closed && this.locked && !this.cd.hasSetF("shine", 1.4 * this.cd.baseFps, false)) {
                this._level.fx.doorShine(this, 3342335, 0.6, 0.8);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BossDoor.__eclids;
    }
}
