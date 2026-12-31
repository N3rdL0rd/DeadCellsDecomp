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

class BatVolleyBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [10715, 1428, 38538];

    @:s public var hasHit: Bool = false;
    public var itemInf: Rows.ItemRow2;
    public var theta: Float = 0.0;
    public var amplitude: Float;
    public var waveFrequency: Float;
    @:s public var bigBrains: Bool;
    @:s public var hitWallCount: Int = 0;
    public var alphaTween: Tween;

    public function new(from: en.Hero, atk: tool.atk.AttackData, ang: Float, spd: Float, dir: Int, bigBrains: Bool = false) {
        super(from, atk, ang, spd, null);
        this.itemInf = Data.item.byId.get("BatVolley");
        this.radius = 24.0;
        this.frict = 1.0;
        var var41: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var41) {
            this.onDirChange(var41);
        }
        @:bypassAccessor this.dir = var41;
        super.initOrigin(from.get_shootX(), from.get_shootY());
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1035993088, cast(this.itemInf.props.duration, Float) * this.cd.baseFps, false);
        this.isAlwaysUpdated = true;
        this.bigBrains = bigBrains;
        this.hitSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_zmb_dmg.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.hitFrequency = 1.0;
        this.colLayer = 32;
    }

    public override function init(): Void {
        this.itemInf = Data.item.byId.get("BatVolley");
        this.amplitude = cast(this.itemInf.props.height, Float);
        this.waveFrequency = cast(this.itemInf.props.size, Float);
        super.init();
        if (this.atk == null) {
            this.destroy();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr2.set(assetsGameElements, "batVolley");
        this.spr.get_anim().registerStateAnim("batVolley", 0, 0.7, function(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    });
        this.sprScaleX = this.sprScaleY = 1.0;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.spr.alpha; }, function(_setV: Dynamic): Void { this.spr.alpha = cast(_setV, Float); }, cast 0, 1.0, (0.15 + 0.1 * (null == null ? Math.random() : (null : () -> Dynamic)())) * 1000.0);
        this.alphaTween = _tween;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        this.atk.setTag(2, this.hasHit);
        super.onTouchValidTarget(e);
        var var7: Null<Float> = 1.0;
        if (var7 == null) {
            var7 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(8388608, 1.2 * cast(var7, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        this.hasHit = true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.dy = -1.0 * Math.sin(this.theta * this.waveFrequency) * this.amplitude;
        this.theta += super.get_tmod();
    }

    public override function destroy(): Void {
        super.destroy();
        this.alphaTween.endWithoutCallbacks();
    }

    public override function setSpriteTransform(): Void {
    }

    public override function blockOnCollision(): Void {
        super.blockOnCollision();
        Splatter.singleHeavy(this);
    }

    public override function onStep(): Void {
        var self = this;
        var map: LevelMap = this._level == null ? null : this._level.map;
        var x: Float = this.spr == null ? (this.cx + this.xr) * 24.0 : this.spr.x;
        var nextX: Int = Std.int((x + this.dir * 15) / 24.0);
        var hasCollOnNextSpot: Bool = map.hasColl(nextX, this.cy);
        if (hasCollOnNextSpot && !this.destroyed) {
            if (this.bigBrains) {
                var newDir: Int = self.dir * -1 >= 0 ? 1 : -1;
                if (self.onDirChange != null && self.dir != newDir) {
                    self.onDirChange(newDir);
                }
                @:bypassAccessor self.dir = newDir;
                self.dx *= -1.0;
                self.hitWallCount++;
            } else {
                this.blockOnCollision();
            }
        }
        super.onStep();
    }

    public override function onPierce(): Void {
        this.tail = en.BulletTail.Line(16711680, 0.7, null);
    }

    public override function getTailColor(): Int {
        return 16711680;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "kill") {
            this.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BatVolleyBullet.__eclids;
    }

    public override dynamic function onBlock(byEntity: Bool): Void {
    }

    public override dynamic function onCountered(): Void {
        this.blockOnCollision();
    }
}
