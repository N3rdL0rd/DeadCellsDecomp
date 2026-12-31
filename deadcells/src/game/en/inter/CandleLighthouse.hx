// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import cine.EnterLighthouse;
import libs.heaps.slib.HSprite;

class CandleLighthouse extends en.Interactive {
    public static var __eclids: Array<Int> = [41079, 47977, 38538];

    @:s public var hasBeenActivated: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.radius = 0.5;
        super(lvl, x, y);
        this.activationPriority = 100.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "candle_lighthouse", 0.5, 0.5, null, null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "fireStart") {
            new EnterLighthouse(pr.Game.ME.hero);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.candleFire((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 10.0);
        if (this.hasBeenActivated) {
            var flag: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                if (!(levelMap.hasColl(cx2, belowCy) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (!flag) {
                var spr: HSprite;
                spr = this.spr;
                spr.posChanged = true;
                var spriteReceiver: h2d.Object = spr;
                var rotation: Float = spr.rotation;
                spr = this.spr;
                var value: Float = spr.rotation + 0.1;
                @:bypassAccessor spriteReceiver.rotation = rotation + value;
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (Std.is(e, en.GroundPart) && !this.hasBeenActivated) {
            this.hasBeenActivated = true;
            super.bump(0.1, 0.0, null);
            Boot.ME.slowMo(1.0, 0.3, null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("fireStart", 0.5 * this.cd.baseFps, false);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return super.canBeActivated(by);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CandleLighthouse.__eclids;
    }
}
