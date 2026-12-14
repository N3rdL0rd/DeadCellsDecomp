// This file has been completely decompiled.
package en.inter.zdoor;

import cine.ClassicDiscreetDoor;
import cine.UseRunicZDoor;
import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;

class RunicZDoor extends en.inter.ZDoor {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.zdoor.RunicZDoor);
    public static var __eclids: Array<Int> = [1594, 3929, 47977, 38538];

    public var hsFront: HSprite;
    public var hsDoor: HSprite;
    public var hsDarkDoor: HSprite;
    public var hsIndicator: HSprite;
    public var isArrival: Bool;
    public var isOpen: Bool;
    public var neededRunes: Int;
    public var isSealed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isArrival: Bool, neededRunes: Int) {
        var var13: User;
        super(lvl, x, y, destMap, linkId);
        this.isArrival = isArrival;
        this.isOpen = isArrival;
        this.neededRunes = neededRunes;
        if (this._level == null) {
            var13 = null;
        } else {
            var13 = this._level.game.user;
        }
        this.isSealed = var13.br_numActivated() < neededRunes;
        this.xr = 0.5;
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
    }

    public override function initGfx(): Void {
        var var26: Int;
        super.initGfx();
        var arrow2: HSprite = this.arrow;
        if (arrow2 != null && arrow2.parent != null) {
            arrow2.parent.removeChild(arrow2);
        }
        this.arrow = null;
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, this.backLayer, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var11: Int = this.neededRunes;
        if (var11 > 0) {
            var assetsCommon: SpriteLib = Assets.common;
            var11 = this.neededRunes - 1;
            var assetsCommon2: SpriteLib = Assets.common;
            if (0 < 0 || !assetsCommon2.groups.exists("smallDoorMeta") || (assetsCommon2.groups.get("smallDoorMeta") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "smallDoorMeta";
            }
            var var25: Int = (assetsCommon2.groups.get("smallDoorMeta") : LibGroup).frames.length - 1;
            if (var11 < 0) {
                var26 = 0;
            } else {
                if (var25 < var11) {
                    var26 = var25;
                } else {
                    var26 = var11;
                }
            }
            var var80: Null<Int> = var26;
            var var82: Null<Float> = cast 1;
            var var84: Null<Float> = cast 1;
            if (var84 == null) {
                var84 = 0.0;
            }
            if (var82 == null) {
                var82 = 0.0;
            }
            if (var80 == null) {
                var80 = 0;
            }
            var hSprite: HSprite = new HSprite(assetsCommon, "smallDoorMeta", var80, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var82, Float);
            pivot2.centerFactorY = cast(var84, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.hsDoor = hSprite;
        } else {
            var var97: Null<Int> = 0;
            var var99: Null<Float> = cast 1;
            var var101: Null<Float> = cast 1;
            if (var101 == null) {
                var101 = 0.0;
            }
            if (var99 == null) {
                var99 = 0.0;
            }
            if (var97 == null) {
                var97 = 0;
            }
            var hSprite2: HSprite = new HSprite(Assets.common, "smallDoorMetaNoCell", var97, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var99, Float);
            pivot3.centerFactorY = cast(var101, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            this.hsDoor = hSprite2;
        }
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsDoor.addShader(new NormalMap(this.hsDoor.lib.getNormalMapFromSprite(this.hsDoor))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        var var140: Null<Int> = 0;
        var var142: Null<Float> = cast 1;
        var var144: Null<Float> = cast 1;
        if (var144 == null) {
            var144 = 0.0;
        }
        if (var142 == null) {
            var142 = 0.0;
        }
        if (var140 == null) {
            var140 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "smallDoorMetaGradient", var140, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var142, Float);
        pivot4.centerFactorY = cast(var144, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.hsDarkDoor = hSprite3;
        this.hsDarkDoor.set_visible(false);
        var hsDarkDoor2: HSprite = this.hsDarkDoor;
        hsDarkDoor2.posChanged = true;
        hsDarkDoor2.x = -1.0;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this.hsDoor.addChild(this.hsDarkDoor);
        var var178: Null<Int> = 0;
        var var180: Null<Float> = 0.5;
        var var42: Null<Float> = cast 1;
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var180 == null) {
            var180 = 0.0;
        }
        if (var178 == null) {
            var178 = 0;
        }
        var hSprite4: HSprite = new HSprite(this._level.slib, "smallDoorMetaFront", var178, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var180, Float);
        pivot5.centerFactorY = cast(var42, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.hsFront = hSprite4;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var var219: Null<Int> = 0;
        var var221: Null<Float> = 0.5;
        var var47: Null<Float> = 0.5;
        if (var47 == null) {
            var47 = 0.0;
        }
        if (var221 == null) {
            var221 = 0.0;
        }
        if (var219 == null) {
            var219 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.common, "smallDoorMetaRuneOn", var219, null);
        if (null != null) {
            null.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var221, Float);
        pivot6.centerFactorY = cast(var47, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
        }
        this.hsIndicator = hSprite5;
        this._level.scroller.addChildAt(this.hsIndicator, this.curLayer);
        this.hsIndicator.blendMode = h2d.BlendMode.Add;
        this.hsIndicator.set_visible(!this.isSealed);
        if (!this.isSealed) {
            var l: tool.EntityLight = super.createConfLight("RunicZDoor");
            l.offY = -28.0;
        }
        if (this.isOpen) {
            this.hsDarkDoor.set_visible(true);
            var hsDoor2: HSprite = this.hsDoor;
            hsDoor2.posChanged = true;
            hsDoor2.scaleX = 0.25 * (this.isArrival ? -1 : 1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.hsDoor != null) {
            var hsDoor2: HSprite = this.hsDoor;
            if (hsDoor2 != null && hsDoor2.parent != null) {
                hsDoor2.parent.removeChild(hsDoor2);
            }
            this.hsDoor = null;
        }
        if (this.hsDarkDoor != null) {
            var hsDarkDoor2: HSprite = this.hsDarkDoor;
            if (hsDarkDoor2 != null && hsDarkDoor2.parent != null) {
                hsDarkDoor2.parent.removeChild(hsDarkDoor2);
            }
            this.hsDarkDoor = null;
        }
        if (this.hsFront != null) {
            var hsFront2: HSprite = this.hsFront;
            if (hsFront2 != null && hsFront2.parent != null) {
                hsFront2.parent.removeChild(hsFront2);
            }
            this.hsFront = null;
        }
        if (this.hsIndicator != null) {
            var hsIndicator2: HSprite = this.hsIndicator;
            if (hsIndicator2 != null && hsIndicator2.parent != null) {
                hsIndicator2.parent.removeChild(hsIndicator2);
            }
            this.hsIndicator = null;
        }
    }

    public override function getClueIconId(forMap: Bool): String {
        if (!forMap) {
            return null;
        }
        return super.getClueIconId(forMap);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.hsFront != null) {
            this.hsFront.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDoor != null) {
            this.hsDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDarkDoor != null) {
            this.hsDarkDoor.set_visible(this.isOpen && !this.isOutOfGame && this.visible);
        }
        if (this.hsIndicator != null) {
            this.hsIndicator.set_visible(!this.isSealed && !this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        if (!this.isSealed) {
            super.minimapTracking();
        }
    }

    public override function enter(h: en.Hero): Void {
        if (this.isSealed) {
            new ClassicDiscreetDoor(h, this, function() {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        if (var3.br_hasAny()) {
            if (this.neededRunes > 1) {
                this.popError(GetText.inlineL113(Lang.t, "::n:: cellules de boss requises", { _n: this.neededRunes }), null);
            } else {
                this.popError(GetText.inlineL113(Lang.t, "1 cellule de boss requise", null), null);
            }
        }
    });
        } else {
            new UseRunicZDoor(h, this, () -> cine.LevelTransition.gotoSub(this.destMap, this.linkId));
        }
    }

    public function open(): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        this.isOpen = true;
        this.hsDarkDoor.set_visible(true);
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.hsDoor.scaleX;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.posChanged = true;
        arg0HsDoor.scaleX = cast(_setV, Float);
    };
        var9 = var8;
        var _tween: Tween = tw2.create_(var7, var9, null, 0.08 * (this.isArrival ? -1 : 1), TType.TLinear, 100.0);
        _tween.end(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.hsDoor.scaleX;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var tw2: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.posChanged = true;
        arg0HsDoor.scaleX = cast(_setV, Float);
        };
        var6 = tw2;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.25 * (this.isArrival ? -1 : 1), TType.TEaseOut, 1050.0);
    });
    }

    public override function onFocus(): Void {
        var var5: User;
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        if (this.isSealed) {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.game.user;
            }
            if (!var5.br_hasAny()) {
                e.setDelayS(0.5);
            }
        }
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var21: Float;
        var var41: Float;
        var var50: Float;
        var var64: Float;
        var var78: Float;
        super.postUpdate();
        var hsIndicator2: HSprite = this.hsIndicator;
        hsIndicator2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        hsIndicator2.x = var4 - 1.0;
        hsIndicator2.posChanged = true;
        if (this.spr != null) {
            var21 = this.spr.y;
        } else {
            var21 = (this.cy + this.yr) * 24.0;
        }
        hsIndicator2.y = var21 - 85.0;
        var var33: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.hsIndicator.alpha = 0.8 + var33;
        var hsFront2: HSprite = this.hsFront;
        hsFront2.posChanged = true;
        if (this.spr != null) {
            var41 = this.spr.x;
        } else {
            var41 = (this.cx + this.xr) * 24.0;
        }
        hsFront2.x = var41;
        hsFront2.posChanged = true;
        if (this.spr != null) {
            var50 = this.spr.y;
        } else {
            var50 = (this.cy + this.yr) * 24.0;
        }
        hsFront2.y = var50;
        var hsFront3: HSprite = this.hsFront;
        hsFront3.posChanged = true;
        hsFront3.scaleX = this.dir;
        var hsDoor2: HSprite = this.hsDoor;
        hsDoor2.posChanged = true;
        if (this.spr != null) {
            var64 = this.spr.x;
        } else {
            var64 = (this.cx + this.xr) * 24.0;
        }
        hsDoor2.x = var64 + 27 * (this.isArrival ? -1 : 1);
        hsDoor2.posChanged = true;
        if (this.spr != null) {
            var78 = this.spr.y;
        } else {
            var78 = (this.cy + this.yr) * 24.0;
        }
        hsDoor2.y = var78;
    }

    public override function getCLID(): Int {
        return en.inter.zdoor.RunicZDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isArrival ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var15: Int = (this.isOpen ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var15;
        var neededRunes2: Int = this.neededRunes;
        if (neededRunes2 >= 0 && neededRunes2 < 128) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = neededRunes2;
        } else {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out5.b);
            var pos5: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos5 + 1;
            b5[pos5] = 128;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), neededRunes2);
            @:privateAccess out6.pos += 4;
        }
        var var55: Int = (this.isSealed ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out7.b);
        var pos6: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos6 + 1;
        b6[pos6] = var55;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isArrival");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("neededRunes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isSealed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.zdoor.RunicZDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isArrival = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.isOpen = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var20: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var22: Int = input4.get(inPos4);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.neededRunes = var22;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.isSealed = input5.get(inPos5) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.RunicZDoor.__eclids;
    }
}
