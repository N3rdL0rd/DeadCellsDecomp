// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class Stalactite extends en.Bullet {
    public static var __eclids: Array<Int> = [23388, 1428, 38538];
    @:s public var speed: Float;
    @:s public var groundY: Float;

    public function new(from: Entity, atk: tool.atk.AttackData) {
        super(from, atk, Math.PI * 0.5, 0.8, null);
        this.pierceCount += 999;
        this.radius = 6.0;
        this.maxDist = 864.0;
        this.ignoreWalls = true;
        super.set_easeSpritePos(true);
        this.isAlwaysUpdated = true;
        var var12: LevelMap = (this._level == null ? null : this._level.map);
        this.groundY = (var12.getGroundY(this.cx, this.cy) + 1) * 24;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var rtLib:SpriteLib = null;
        var rtRandom = Std.random;
        var lib2: SpriteLib = spr2.lib;
        var rtFrame = 0;
        if (rtFrame < 0 || !lib2.groups.exists("stalactite") || (lib2.groups.get("stalactite") : LibGroup).frames.length <= rtFrame) {
            throw "Unknown group " + "stalactite";
        }
        var var60: Int = (rtRandom == null ? Std.random : rtRandom)((lib2.groups.get("stalactite") : LibGroup).frames.length);
                spr2.set(rtLib, "stalactite", var60);
        var var34: Null<Float> = 0.5;
        if (var34 == null) {
            var34 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(9237234, 1.2 * cast(var34, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var tw2: Tweenie = this.tw;






        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.sprAlpha; }, function(_setV: Dynamic): Void { this.set_sprAlpha(cast(_setV, Float)); }, cast 0, 1.0, 250.0);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 8, 23:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.rotation = 0.0;
        if (!this.cd._hasSetF(1648361472, 0.03 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.3, 0.3);
        }
        var q: Float = ((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.oy) * 2.0 / (this.groundY - this.oy);
        if (q < 1.0) {
            this._level.fx.warnGiantStalactite(q, this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.oy, ((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) + 1) * 24, 15229200);
        }
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Stalactite.__eclids;
    }

}
