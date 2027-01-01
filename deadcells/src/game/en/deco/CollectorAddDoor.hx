// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;

class CollectorAddDoor extends en.Deco {
    public static var __eclids: Array<Int> = [33199, 56110, 38538];

    public var hsFront: HSprite;
    public var hsDarkDoor: HSprite;
    @:s public var isOpen: Bool;
    public var offY: Float;

    public function new(l: pr.Level, cx: Int, cy: Int) {
        super(l, cx, cy);
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, Const.DP_ROOM_WALLS, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var hSprite: HSprite = Assets.common.h_get("smallDoorMetaGradient", 0, 0.5, 1, __dcNs, __dcNp);
        this.hsDarkDoor = hSprite;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDarkDoor, this.curLayer);
        var hSprite2: HSprite = this._level.slib.h_get("smallDoorMetaFront", 0, 0.5, 1, __dcNs, __dcNp);
        this.hsFront = hSprite2;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var l: tool.EntityLight = super.createConfLight("RunicZDoor");
        this.offY = 0.0;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "close") {
            this.close();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.hsFront != null) {
            this.hsFront.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDarkDoor != null) {
            this.hsDarkDoor.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
    }

    public function open(cb: (Void -> Void)): Void {
        this.isOpen = true;
        this.tw.createMs(this.offY, 75.0, 500.0).onEnd = () -> {
        cb();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("close", this.cd.baseFps, false);
        return;
    };
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_collector_door_open, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function close(): Void {

        this.tw.createMs(this.offY, 0.0, 500.0);
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_collector_door_close, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onFocus(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hsFront2: HSprite = this.hsFront;
        hsFront2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        hsFront2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var hsFront3: HSprite = this.hsFront;
        hsFront3.scaleX = this.dir;
        var hsDarkDoor: HSprite = this.hsDarkDoor;
        hsDarkDoor.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        hsDarkDoor.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + this.offY;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CollectorAddDoor.__eclids;
    }
}
