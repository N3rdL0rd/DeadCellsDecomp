// This file has been completely decompiled.
package en.inter;

import cine.ClassicDiscreetDoor;
import cine.UseZDoor;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;
class TrainingDoor extends en.Interactive {
    public static var __eclids: Array<Int> = [18328, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TrainingDoor);

    public var hsFront: HSprite;
    public var hsDoor: HSprite;
    public var hsDarkDoor: HSprite;
    public var isOpen: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 96.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, layer, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var64: Null<Int> = 0;
        var var66: Null<Float> = cast 1;
        var var68: Null<Float> = cast 1;
        if (var68 == null) {
            var68 = 0.0;
        }
        if (var66 == null) {
            var66 = 0.0;
        }
        if (var64 == null) {
            var64 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "smallDoorMetaNoCell", var64, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var66, Float);
        pivot2.centerFactorY = cast(var68, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.hsDoor = hSprite;
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsDoor.addShader(new NormalMap(this.hsDoor.lib.getNormalMapFromSprite(this.hsDoor))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        var var101: Null<Int> = 0;
        var var103: Null<Float> = cast 1;
        var var41: Null<Float> = cast 1;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var103 == null) {
            var103 = 0.0;
        }
        if (var101 == null) {
            var101 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "smallDoorMetaGradient", var101, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var103, Float);
        pivot3.centerFactorY = cast(var41, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.hsDarkDoor = hSprite2;
        this.hsDarkDoor.set_visible(false);
        var hsDarkDoor2: HSprite = this.hsDarkDoor;
        hsDarkDoor2.posChanged = true;
        hsDarkDoor2.x = -1.0;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this.hsDoor.addChild(this.hsDarkDoor);
        var var134: Null<Int> = 0;
        var var136: Null<Float> = 0.5;
        var var48: Null<Float> = cast 1;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var136 == null) {
            var136 = 0.0;
        }
        if (var134 == null) {
            var134 = 0;
        }
        var hSprite3: HSprite = new HSprite(this._level.slib, "smallDoorMetaFront", var134, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var136, Float);
        pivot4.centerFactorY = cast(var48, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.hsFront = hSprite3;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        if (this.isOpen) {
            this.hsDarkDoor.set_visible(true);
            var hsDoor2: HSprite = this.hsDoor;
            hsDoor2.posChanged = true;
            hsDoor2.scaleX = 0.25;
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
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        this.disposeGfx();
        this.initGfx();
    }

    public override function onOutOfGameChange(): Void {
        if (this.hsFront != null) {
            this.hsFront.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDoor != null) {
            this.hsDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDarkDoor != null) {
            this.hsDarkDoor.set_visible(this.isOpen && !this.isOutOfGame && this.visible);
        }
    }

    public override function onFocus(): Void {
        var var12: User;
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        if (this._level == null) {
            var12 = null;
        } else {
            var12 = this._level.game.user;
        }
        if (var12.itemMeta.hasPermanentItem("TrainingUnlock") && !this.isOpen) {
            this.open();
        }
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (this.isOpen) {
            Audio.ME.stopMusic(cast 1);
            (new UseZDoor(by, this, __anon_24779)).onDisposeCb = function() {
        var var5: LaunchMode;
        Main.ME.writeSave();
        var var14: Main = Main.ME;
        if (this._level.game.isTraining()) {
            var5 = LaunchMode.LoadSave;
        } else {
            var5 = LaunchMode.NewTrainingGame(this._level.game.data.cgData != null);
        }
        var14.launchGame(var5, null, null);
    };
        } else {
            new ClassicDiscreetDoor(by, this, null);
        }
    }

    public function open(): Void {
        var var22: (Void -> Float);
        var var24: ((Float) -> Void);
        this.isOpen = true;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_iron2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.hsDarkDoor.set_visible(true);
        var tw2: Tweenie = this.tw;
        var var21: (Void -> Dynamic) = () -> this.hsDoor.scaleX;
        if (var21 == null) {
            var22 = null;
        } else {
            var22 = () -> cast(var21(), Float);
        }
        var var23: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.posChanged = true;
        arg0HsDoor.scaleX = cast(_setV, Float);
    };
        var24 = var23;
        var _tween: Tween = tw2.create_(var22, var24, null, 0.2, TType.TEaseIn, 400.0);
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
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.posChanged = true;
        arg0HsDoor.scaleX = cast(_setV, Float);
        };
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.3, TType.TEaseOut, 1700.0);
    });
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var27: Float;
        var var41: Float;
        var var52: Float;
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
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
            var27 = this.spr.y;
        } else {
            var27 = (this.cy + this.yr) * 24.0;
        }
        hsFront2.y = var27;
        var hsFront3: HSprite = this.hsFront;
        hsFront3.posChanged = true;
        hsFront3.scaleX = this.dir;
        var hsDoor2: HSprite = this.hsDoor;
        hsDoor2.posChanged = true;
        if (this.spr != null) {
            var41 = this.spr.x;
        } else {
            var41 = (this.cx + this.xr) * 24.0;
        }
        hsDoor2.x = var41 + 27.0;
        hsDoor2.posChanged = true;
        if (this.spr != null) {
            var52 = this.spr.y;
        } else {
            var52 = (this.cy + this.yr) * 24.0;
        }
        hsDoor2.y = var52;
        var cd2: tool.Cooldown = this.cd;
        var var60: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(918552576)) {
            var11 = true;
        } else {
            var var65: Float = Math.ffloor(var60 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(918552576);
            if (get2 == null || var65 >= get2.frames || !false) {
                if (var65 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var65;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(918552576, var65);
                        cd2.fastCheck.set(918552576, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            this._level.fx.challengeDoorBrasero((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 6650264);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16744448, "minimapExitVisited", null, null, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.TrainingDoor.__clid;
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
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.TrainingDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isOpen = input2.get(inPos2) != 0;
    }

    public static function __anon_24779(): Void {
    }
}
