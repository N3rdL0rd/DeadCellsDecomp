// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.ZDoorContentClue;
import ui.LightTip;
import libs.data.GetText;
import shader.GlowKey;

class EntranceTeleporter extends en.Interactive {
    public static var __eclids: Array<Int> = [49753, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 43.2;
        super.setAffectS(31, 99999.0);
        var tr: Room = this.getTargetRoom();
        if (tr != null) {
            var dir: Int = ((tr.x >= this.cx ? -1 : 1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "stoneOut", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = { inner: 16773277, outer: (16749312 : Null<Int>) };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.spr.addShader(glowShader) : GlowKey);
        var l: tool.EntityLight = super.createConfLight("EntranceTeleporter");
        l.offY = -5.0;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Retour à l'entrée", null), null, null);
    }

    public function getTargetRoom(): Room {
        var tr: Room;
        if (this._level == null) {
            tr = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            tr = levelMap.getRoomAt(this.cx, this.cy);
        }
        while (tr != null) {
            if (tr.parent == null) {
                break;
            }
            tr = tr.parent;
        }
        return tr;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var tr: Room = this.getTargetRoom();
        if (tr == null) {
            this.failed(by);
            return;
        }
        var m: Marker = tr.getMarker("ZDoor", null, false);
        if (m == null) {
            this.failed(by);
            return;
        }
        var tr2: Room = tr.getZParent();
        var m2: Marker = tr2.getMarker("ZDoor", null, false);
        if (tr2 == null || m2 == null) {
            new cine.EntranceTeleportation(by, this, new tool.CPoint(tr.x + m.cx + (m.width >> 1), tr.y + m.cy + m.height - 1), null, null);
        } else {
            var destMap: LevelMap = tr.zLinks[0].map;
            var linkId: Int = tr.zLinks[0].id;
            new cine.EntranceTeleportation(by, this, new tool.CPoint(tr2.x + m2.cx + (m2.width >> 1), tr2.y + m2.cy + m2.height - 1), destMap, linkId);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.entranceTeleporter((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 31.200000000000003, 16763904);
        }
    }

    public function failed(h: en.Hero): Void {
        var inlineL113: String = GetText.inlineL113(Lang.t, "Ca ne semble pas fonctionner.", null);
        if (h.life > 0 && !h.destroyed) {
            h.say(inlineL113, null, null, null);
            if (h.lastSay != null) {
                var hCd: tool.Cooldown;
                hCd = h.cd;
                var hCd2: tool.Cooldown;
                hCd2 = h.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = h.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                hCd._setF(226492416, frames / h.cd.baseFps * 0.7 * hCd2.baseFps, false);
                h.lastSay.hideBg();
                h.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.EntranceTeleporter.__eclids;
    }
}
