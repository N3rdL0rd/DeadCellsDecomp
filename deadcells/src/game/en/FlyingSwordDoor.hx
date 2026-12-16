// This file has been completely decompiled.
package en;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class FlyingSwordDoor extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.FlyingSwordDoor);
    public static var __eclids: Array<Int> = [40955, 38538];

    public var cachedPosition: Float;
    public var ang: Float;
    public var moveState: Bool;
    public var baseGround: Float;
    public var animDir: Int;
    public var startingPosX: Float;
    public var startingPosY: Float;
    public var shakePower: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, animDirection: Int) {
        this.moveState = false;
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
        var var16: h2d.col.IPoint;
        var var29: (Void -> Float);
        var var31: ((Float) -> Void);
        var var148: (Void -> Float);
        var var150: ((Float) -> Void);
        this.startingPosX = (this.cx + this.xr) * 24.0;
        var var44: Float = this.cy + this.yr;
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var16 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var16.x = -Std.int(spr2.pivot.coordX + realX2);
                var16.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var16.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var16.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var16 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var16.x = -Std.int(spr2.pivot.coordX);
                var16.y = -Std.int(spr2.pivot.coordY);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var16.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var16.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var16.x;
        spr2.rawTile.dy = var16.y;
        this.startingPosY = var44 * 24.0 + spr2.rawTile.height * 0.5;
        this.moveState = true;
        this.cachedPosition = (this.cx + this.xr) * 24.0;
        this.baseGround = (this.cy + this.yr) * 24.0;
        if (this.animDir == -1) {
            var var136: Float = cast(offset, Float);
            offset = -var136;
        }
        var tw2: Tweenie = this.tw;
        var var28: (Void -> Dynamic) = () -> this.cachedPosition;
        if (var28 == null) {
            var29 = null;
        } else {
            var29 = () -> cast(var28(), Float);
        }
        var var30: ((Dynamic) -> Void) = (_setV) -> this.cachedPosition = cast(_setV, Float);
        var31 = var30;
        var _tween: Tween = tw2.create_(var29, var31, null, this.cachedPosition + cast(offset, Float), TType.TLinear, cast 3000);
        var tweenie: Tween = _tween;
        var targetAng: Float = (this.animDir == -1 ? -2.8 : 2.8);
        var tw3: Tweenie = this.tw;
        var var147: (Void -> Dynamic) = () -> this.ang;
        if (var147 == null) {
            var148 = null;
        } else {
            var148 = () -> cast(var147(), Float);
        }
        var var149: ((Dynamic) -> Void) = (_setV) -> this.ang = cast(_setV, Float);
        var150 = var149;
        var _tween1: Tween = tw3.create_(var148, var150, null, targetAng, TType.TLinear, cast 3000);
        _tween.onEnd = () -> this.moveState = false;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public function shake(power: Float, t: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.shakePower = power;
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || !(var21 < get2.frames) || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var21);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.flyingSwordDoorShake(this);
    }

    public override function postUpdate(): Void {
        var var15: Bool;
        var var57: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (this.moveState) {
            super.setPosPixel(this.cachedPosition, this.baseGround + Math.random() * 2.0 * (Std.random(2) * 2 - 1));
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.rotation = this.ang;
            this._level.fx.flyingSwordDoorDust(this.cachedPosition, this.startingPosY, 2);
            this._level.fx.flyingSwordDoorDust(this.startingPosX, this.startingPosY, 1);
            var cd2: tool.Cooldown = this.cd;
            var var50: Float = 3.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(916455424)) {
                var15 = true;
            } else {
                var57 = Math.ffloor(var50 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(916455424);
                if (get2 == null || !(var57 < get2.frames) || !false) {
                    if (var57 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var57;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(916455424, var57);
                            cd2.fastCheck.set(916455424, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var15 = false;
            }
            if (!var15) {
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEvent((cast loader.loadCache("sfx/env/tumulus_rolling_stone.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
            }
        }
        if (this.cd.fastCheck.exists(413138944)) {
            var r: Float = this.cd._getRatio(413138944) * this.shakePower;
            var spr3: HSprite = this.spr;
            var var91: Float = 1.0 + (0.02 + Math.random() * 0.039999999999999994) * r;
            spr3.posChanged = true;
            spr3.scaleX = var91;
            spr3.posChanged = true;
            spr3.scaleY = var91;
        }
    }

    public override function getCLID(): Int {
        return en.FlyingSwordDoor.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.moveState = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FlyingSwordDoor.__eclids;
    }
}
