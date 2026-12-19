// This file has been completely decompiled.
package en.inter.door;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class BossDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.BossDoor);
    public static var __eclids: Array<Int> = [30847, 30924, 47977, 38538];

    public var isMain: Bool;
    public var shine: Bool;
    public var bgFx: HSprite;

    public function new(lvl: pr.Level, cx: Int, cy: Int, isMain: Bool) {
        this.bgFx = null;
        this.shine = true;
        super(lvl, cx, cy);
        this.isMain = isMain;
        this.hei = 96.0;
        this.radius = 24.0;
        super.set_closed(true);
        this.autoClose = false;
    }

    public function get_isADlcPLevel(): Bool {
        return this._level.map.infos.dlc == "Purple";
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("prisonBossDoor", "prisonBossDoorSide", "hingeBigDoors", null, null, null);
    }

    public function closeAndLock(onEnd: (Void -> Void)): Void {
        super.closeFast(onEnd);
        if (this.shine) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(146800640, 1.5 * this.cd.baseFps, false);
        }
        this._level.game.hero.resetTpItems();
        this.locked = true;
        if (this.get_isADlcPLevel()) {
            this.bgFx = new HSprite(super.getLevelAtlas("prisonBossDoorSideFx"), "prisonBossDoorSideFx", 0, null);
            var bgFx2: HSprite = this.bgFx;
            bgFx2.posChanged = true;
            bgFx2.x = (this.cx + this.xr) * 24.0;
            bgFx2.posChanged = true;
            bgFx2.y = (this.cy + this.yr) * 24.0;
            var loop2: AnimManager = this.bgFx.get_anim().play("prisonBossDoorSideFx", null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = 0.2;
            }
            var bgFxPivot: SpritePivot = this.bgFx.pivot;
            bgFxPivot.centerFactorX = 0.5;
            bgFxPivot.centerFactorY = 0.865;
            bgFxPivot.usingFactor = true;
            bgFxPivot.isUndefined = false;
            this._level.scroller.addChildAt(this.bgFx, Const.DP_ROOM_MAIN_BACK);
        }
    }

    public function openAndUnlock(dir: Int = 1): Void {
        super.open(dir, null, null);
        this.locked = false;
        if (this.bgFx != null) {
            var bgFx2: HSprite = this.bgFx;
            if (bgFx2 != null && bgFx2.parent != null) {
                bgFx2.parent.removeChild(bgFx2);
            }
            this.bgFx = null;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.bgFx != null) {
            var bgFx2: HSprite = this.bgFx;
            if (bgFx2 != null && bgFx2.parent != null) {
                bgFx2.parent.removeChild(bgFx2);
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed && !this.locked) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.shine) {
            if (this._closed && this.locked && !this.cd._hasSetF(146800640, 1.4 * this.cd.baseFps, false)) {
                this._level.fx.doorShine(this, 3342335, 0.6, 0.8);
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.BossDoor.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.shine = true;
        this.bgFx = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BossDoor.__eclids;
    }
}
