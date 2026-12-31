// This file has been completely decompiled.
package en;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class FlyingSwordDoor extends Entity {
    @:generated public static var __eclids: Array<Int> = [40955, 38538];

    public var cachedPosition: Float;
    public var ang: Float;
    public var moveState: Bool = false;
    public var baseGround: Float;
    public var animDir: Int;
    public var startingPosX: Float;
    public var startingPosY: Float;
    public var shakePower: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, animDirection: Int) {
        super(lvl, x, y);
        super.set_targetable(false);
        super.disableAllPhysics();
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.setAffectS(73, 99999.0);
        this.animDir = animDirection;
        var offset: Int = 78;
        super.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - offset);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var sprName: String = "flyingSwordpierre";
        if (Main.ME == null || Main.ME.options.noBlood != false) {
            sprName = sprName + "_noblood";
        }
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.Lore), sprName, 0.5, 0.5, Const.DP_ROOM_WALLS_FX, null, null, null);
        super.setGlowColor(cast(this._level.map.infos.props.propsInnerGlow, Int), this._level.map.infos.props.propsOuterGlow, null, null);
    }

    public function openDoor(offset: Null<Float> = 148.8): Void {
        this.startingPosX = (this.cx + this.xr) * 24.0;
        var value: Float = (this.cy + this.yr) * 24.0;
        var spr: HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            var frameData: FrameData = spr.frameData;
            spr.rawTile.setPosition(frameData.x, frameData.y);
            spr.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot: libs.heaps.slib.SpritePivot = spr.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(spr.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr.pivot.coordY + realY2);
            } else {
                var pivot2: libs.heaps.slib.SpritePivot = spr.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid * spr.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * spr.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr.rawTile.width;
            var rawTileHeight: Float = spr.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = spr.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(spr.pivot.coordX);
                iPoint.y = -Std.int(spr.pivot.coordY);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot = spr.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * spr.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr.pivot.centerFactorY);
                }
            }
        }
        spr.rawTile.dx = iPoint.x;
        spr.rawTile.dy = iPoint.y;
        this.startingPosY = value + spr.rawTile.height * 0.5;
        this.moveState = true;
        this.cachedPosition = (this.cx + this.xr) * 24.0;
        this.baseGround = (this.cy + this.yr) * 24.0;
        if (this.animDir == -1) {
            var offset2: Float = cast(offset, Float);
            offset = -offset2;
        }
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.cachedPosition; }, function(_setV: Dynamic): Void { this.cachedPosition = cast(_setV, Float); }, null, this.cachedPosition + cast(offset, Float), TType.TLinear, cast 3000);
        var tweenie: Tween = _tween;
        var targetAng: Float = (this.animDir == -1 ? -2.8 : 2.8);
        var tw3: Tweenie = this.tw;
        var _tween1: Tween = tw3.create_(function(): Dynamic { return this.ang; }, function(_setV: Dynamic): Void { this.ang = cast(_setV, Float); }, null, targetAng, TType.TLinear, cast 3000);
        _tween.onEnd = () -> { this.moveState = false; return; };
    }

    public override function preUpdate(): Void {
        super.preUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public function shake(power: Float, t: Float): Void {
        this.shakePower = power;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, t * this.cd.baseFps, false);
        this._level.fx.flyingSwordDoorShake(this);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.moveState) {
            super.setPosPixel(this.cachedPosition, this.baseGround + Math.random() * 2.0 * (Std.random(2) * 2 - 1));
            var spr2: HSprite = this.spr;
            spr2.rotation = this.ang;
            this._level.fx.flyingSwordDoorDust(this.cachedPosition, this.startingPosY, 2);
            this._level.fx.flyingSwordDoorDust(this.startingPosX, this.startingPosY, 1);
            if (!this.cd._hasSetF(916455424, 3.0 * this.cd.baseFps, false)) {
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEvent((cast loader.loadCache("sfx/env/tumulus_rolling_stone.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
            }
        }
        if (this.cd.fastCheck.exists(413138944)) {
            var r: Float = this.cd._getRatio(413138944) * this.shakePower;
            var spr3: HSprite = this.spr;
            var scaleX: Float = 1.0 + (0.02 + Math.random() * 0.039999999999999994) * r;
            spr3.scaleX = scaleX;
            spr3.scaleY = scaleX;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FlyingSwordDoor.__eclids;
    }
}
