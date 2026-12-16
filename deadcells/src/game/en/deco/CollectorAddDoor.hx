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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.CollectorAddDoor);

    public var hsFront: HSprite;
    public var hsDarkDoor: HSprite;
    public var isOpen: Bool;
    public var offY: Float;

    public function new(l: pr.Level, cx: Int, cy: Int) {
        super(l, cx, cy);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, Const.DP_ROOM_WALLS, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var48: Null<Int> = 0;
        var var50: Null<Float> = 0.5;
        var var52: Null<Float> = cast 1;
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var50 == null) {
            var50 = 0.0;
        }
        if (var48 == null) {
            var48 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "smallDoorMetaGradient", var48, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var50, Float);
        pivot2.centerFactorY = cast(var52, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.hsDarkDoor = hSprite;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDarkDoor, this.curLayer);
        var var75: Null<Int> = 0;
        var var77: Null<Float> = 0.5;
        var var32: Null<Float> = cast 1;
        if (var32 == null) {
            var32 = 0.0;
        }
        if (var77 == null) {
            var77 = 0.0;
        }
        if (var75 == null) {
            var75 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "smallDoorMetaFront", var75, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var77, Float);
        pivot3.centerFactorY = cast(var32, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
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
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        this.isOpen = true;
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.offY;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.offY = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(tw2, var7, var9, null, 75.0, 500.0);
        _tween.onEnd = () -> {
        var cdInst: tool.Cooldown.CdInst;
        cb();
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(796917760);
        if (get2 == null || !(var19 < get2.frames) || !false) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    cdInst = new tool.Cooldown.CdInst(796917760, var19);
                    cd2.fastCheck.set(796917760, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_collector_door_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function close(): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.offY;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.offY = cast(_setV, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 500.0);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_collector_door_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onFocus(): Void {
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var15: Float;
        var var29: Float;
        var var38: Float;
        super.postUpdate();
        var hsFront2: HSprite = this.hsFront;
        hsFront2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        hsFront2.x = var4;
        hsFront2.posChanged = true;
        if (this.spr != null) {
            var15 = this.spr.y;
        } else {
            var15 = (this.cy + this.yr) * 24.0;
        }
        hsFront2.y = var15;
        var hsFront3: HSprite = this.hsFront;
        hsFront3.posChanged = true;
        hsFront3.scaleX = this.dir;
        var hsDarkDoor2: HSprite = this.hsDarkDoor;
        hsDarkDoor2.posChanged = true;
        if (this.spr != null) {
            var29 = this.spr.x;
        } else {
            var29 = (this.cx + this.xr) * 24.0;
        }
        hsDarkDoor2.x = var29;
        hsDarkDoor2.posChanged = true;
        if (this.spr != null) {
            var38 = this.spr.y;
        } else {
            var38 = (this.cy + this.yr) * 24.0;
        }
        hsDarkDoor2.y = var38 + this.offY;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CollectorAddDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.CollectorAddDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isOpen ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.CollectorAddDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isOpen = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
