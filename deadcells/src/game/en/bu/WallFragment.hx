// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class WallFragment extends en.Bullet {
    public static var __eclids: Array<Int> = [25325, 1428, 38538];

    @:s public var color: Int;
    public var dr: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        this.color = c;
        this.radius = 6.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
        var rtLib:SpriteLib = null;
        var rtRandom = Std.random;
        var lib: SpriteLib = spr.lib;
        var rtFrame = 0;
        if (rtFrame < 0 || !lib.groups.exists("rockStomper") || (lib.groups.get("rockStomper") : LibGroup).frames.length <= rtFrame) {
            throw "Unknown group " + "rockStomper";
        }
        var n: Int = (rtRandom == null ? Std.random : rtRandom)((lib.groups.get("rockStomper") : LibGroup).frames.length);
                spr.set(rtLib, "rockStomper", n);
        this.bulletRotation = Math.random() * 6.28;
        var value: Float = Math.random() * 0.30000000000000004;
        this.sprScaleX = this.sprScaleY = 1.2 + value;
        this.dr = (0.03 + Math.random() * 0.04000000000000001) * (Std.random(2) * 2 - 1);
    }

    public override function vanish(): Void {
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(2092957696, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.wallFragmentTail((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        }
        this.bulletRotation += this.dr * super.get_tmod();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.WallFragment.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.wallFragmentExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 15.0, this.color);
    }
}
