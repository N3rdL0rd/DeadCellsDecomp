// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import level.Room;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
class LightningWallChallenge extends en.ltrap.LightningWall {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.LightningWallChallenge);
    public static var __eclids: Array<Int> = [717, 27514, 41441, 38538];

    public var retractable: Bool;
    public var useOnChallenge: Bool;
    public var alive: Bool;
    public var baseAlpha: Float;
    public var previewTime: Float;
    public var retractableBaseColor: Int;
    public var retractableBaseSecColor: Int;
    public var previewBaseColor: Int;
    public var chains: Array<HSprite>;
    public var glowShaders: Array<GlowKey>;

    public function new(lvl: pr.Level, x: Int, y: Int, custId: String, retractable: Bool = false, offset: Float = 0.0, useOnChallenge: Bool = true) {
        this.glowShaders = ([] : Array<GlowKey>);
        this.previewBaseColor = 7473181;
        this.retractableBaseSecColor = 16773836;
        this.retractableBaseColor = 54015;
        this.previewTime = 0.3;
        this.baseAlpha = 0.6;
        this.alive = true;
        this.useOnChallenge = true;
        this.retractable = false;
        this.alive = true;
        this.retractable = retractable;
        this.useOnChallenge = useOnChallenge;
        this.onRotSet = function(lastRot: Int) {
        var var3: Room;
        var var5: LevelMap;
        var var12: Room;
        var var14: LevelMap;
        if (this._level == null) {
            var3 = null;
        } else {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var3 = var5.getRoomAt(this.cx, this.cy);
        }
        if (var3 != null) {
            if (this._level == null) {
                var12 = null;
            } else {
                if (this._level == null) {
                    var14 = null;
                } else {
                    var14 = this._level.map;
                }
                var12 = var14.getRoomAt(this.cx, this.cy);
            }
            if (var12.flags.value & 4 != 0) {
                switch (lastRot) {
                    case 1:
                        this.rot = 3;
                    case 3:
                        this.rot = 1;
                }
            }
        }
    };
        super(lvl, x, y, custId);
        this.radius = 24 * (cast((cast Data.truelle.byId.get("U28_LightningTrapRetractable") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value1, Int) : Int);
        if (retractable) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(788529152, cast(((cast Data.truelle.byId.get("U28_LightningTrapRetractable") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0 + offset), Float) * this.cd.baseFps, false);
        }
    }

    public override function initGfx(): Void {
        var dirX: Int;
        var dirY: Int;
        var var120: Int;
        var var124: Int;
        var assetsGameElements: SpriteLib;
        var var40: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get3: LibGroup;
        var frames2: Array<Dynamic>;
        var var33: Int;
        var var41: Null<Int>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var var161: Int;
        var tile: h2d.Tile;
        var width2: Int;
        var var175: Float;
        var var178: Int;
        var tile2: h2d.Tile;
        var width3: Int;
        var var191: Float;
        var loop2: AnimManager;
        var var219: Float;
        var var222: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var glow: GlowKey;
        super.initGfx();
        if (this.rot != 1 && this.rot != 3) {
            dirX = 0;
        } else {
            var var73: Float = (this.cx - super.getEndX() / 24.0) * -1.0;
            dirX = (var73 > 0.0 ? 1 : (var73 < 0.0 ? -1 : 0));
        }
        if (this.rot != 0 && this.rot != 2) {
            dirY = 0;
        } else {
            var var88: Float = (this.cy - super.getEndY() / 24.0) * -1.0;
            dirY = (var88 > 0.0 ? 1 : (var88 < 0.0 ? -1 : 0));
        }
        var var95: Float = this.cx + (dirX < 0 ? 1 : 0);
        var var100: Float = this.cy + (dirY < 0 ? 1 : 0);
        var var102: Float = super.getEndX() / 24.0;
        var var104: Float = super.getEndY() / 24.0;
        var chainDistance: Float = Math.sqrt((var95 - var102) * (var95 - var102) + (var100 - var104) * (var100 - var104));
        var var113: Float = chainDistance / (Assets.gameElements.getTile("chainBank", 0, (null : libs.heaps.slib.TileFlipMode)).width / 24.0);
        if (var113 > 0.0) {
            var var117: Int = Std.int(var113 + 0.5);
            var120 = (var117 < var113 ? var117 + 1 : var117);
        } else {
            if (var113 < 0.0) {
                var124 = Std.int(var113 - 0.5);
                var120 = (var124 < var113 ? var124 + 1 : var124);
            } else {
                var120 = 0;
            }
        }
        var var24: Array<HSprite> = ([] : Array<HSprite>);
        if (var120 > 0) {
            var24[var120 - 1] = cast null;
        }
        this.chains = var24;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            assetsGameElements = Assets.gameElements;
            if (0 < 0 || !assetsGameElements.groups.exists("chainBank") || (assetsGameElements.groups.get("chainBank") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "chainBank";
            }
            var40 = (null == null ? Std.random : null);
            groups2 = assetsGameElements.groups;
            get3 = assetsGameElements.groups.get("chainBank");
            frames2 = get3.frames;
            var33 = get3.frames.length;
            var33 = var40(get3.frames.length);
            var41 = var33;
            if (var41 == null) {
                var41 = 0;
            }
            e = new HSprite(assetsGameElements, "chainBank", var41, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var161 = this.cx + (this.rot != 0 && this.rot != 2 ? 0 : 1);
            tile = Assets.gameElements.getTile("chainBank", 0, (null : libs.heaps.slib.TileFlipMode));
            width2 = tile.width;
            var175 = var161 * 24 + tile.width * i * dirX;
            var178 = this.cy * 24;
            tile2 = Assets.gameElements.getTile("chainBank", 0, (null : libs.heaps.slib.TileFlipMode));
            width3 = tile2.width;
            var191 = var178 + tile2.width * i * dirY;
            e.posChanged = true;
            e.x = var175;
            e.posChanged = true;
            e.y = var191;
            e.alpha = this.baseAlpha;
            loop2 = e.get_anim().play("chainBank", null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = 0.25;
            }
            e.posChanged = true;
            if (this.rot != 0 && this.rot != 2) {
                var219 = 0.0;
            } else {
                var219 = Math.PI / 2.0;
            }
            e.rotation = var219;
            var222 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var222[0] = cast { inner: 6619114 };
            colorsData = cast hl.types.ArrayObj.alloc(var222);
            glow = new GlowKey(colorsData);
            (cast e.addShader(glow) : GlowKey);
            this._level.scroller.addChildAt(e, Const.DP_FOREGROUND_BG);
            this.chains[i] = e;
            this.glowShaders.push(glow);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(979369984, 0.1 * this.cd.baseFps, false);
    }

    public override function fixedUpdate(): Void {
        var var16: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var previousGlowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; };
        var previousGlowDataInner: Int;
        var var79: Float;
        var var87: Float;
        var var92: Float;
        var var100: Float;
        var var103: Float;
        var var109: Float;
        var var112: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var var129: Int;
        var var132: Float;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(983564288)) {
            if (!this.cd._hasSetF(985661440, 0.03 * this.cd.baseFps, false)) {
                var16 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var16[0] = cast { inner: this.previewBaseColor };
                colorsData = cast hl.types.ArrayObj.alloc(var16);
                for (glow in this.glowShaders) {
                    glow.setGlowDatas(colorsData);
                }
                for (c in this.chains) {
                    c.alpha = 0.1;
                }
            }
        }
        if (this.retractable && this.alive) {
            for (glow in this.glowShaders) {
                previousGlowData = glow.getGlowData(0);
                previousGlowDataInner = previousGlowData.inner;
                var79 = previousGlowDataInner >>> 16;
                var87 = var79 + ((16004662 >>> 16) - var79) * 0.05;
                var92 = previousGlowDataInner >>> 8 & 255;
                var100 = var92 + ((16004662 >>> 8 & 255) - var92) * 0.05;
                var103 = previousGlowDataInner & 255;
                var109 = var103 + ((16004662 & 255) - var103) * 0.05;
                var112 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var129 = Std.int((var87 > 0.0 ? var87 + 0.5 : (var87 < 0.0 ? var87 - 0.5 : 0.0))) << 16 | Std.int((var100 > 0.0 ? var100 + 0.5 : (var100 < 0.0 ? var100 - 0.5 : 0.0))) << 8;
                var132 = (var109 > 0.0 ? var109 + 0.5 : (var109 < 0.0 ? var109 - 0.5 : 0.0));
                var112[0] = cast { inner: var129 | Std.int(var132) };
                colorsData = cast hl.types.ArrayObj.alloc(var112);
                glow.setGlowDatas(colorsData);
            }
            for (c in this.chains) {
                c.alpha = this.baseAlpha;
            }
        }
    }

    public override function updateLightning(): Void {
        var var79: Int;
        var var83: Int;
        var var25: LevelMap;
        if (this.cd.fastCheck.exists(721420288) && !this.cd._hasSetF(954204160, 0.03 * this.cd.baseFps, false) && this.canBeActive()) {
            var fx2: Fx = this._level.fx;
            var var60: Float = this.cx + this.xr;
            var var72: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var endX: Float = super.getEndX();
            var endY: Float = super.getEndY();
            if (this.cd.fastCheck.exists(952107008)) {
                var79 = 16776960;
            } else {
                var79 = this.lightningMainColor;
            }
            if (this.cd.fastCheck.exists(952107008)) {
                var83 = 16721408;
            } else {
                var83 = this.lightningSecColor;
            }
            fx2.lightningWall(var60 * 24.0, var72, endX, endY, 0.0, 0.0, var79, var83, true, true);
            if (this._level == null) {
                var25 = null;
            } else {
                var25 = this._level.map;
            }
            var var91: Int = Std.int(super.getEndX() / 24.0);
            var var95: Int = Std.int(super.getEndY() / 24.0);
            if (var91 < 0 || var91 >= var25.wid || var95 < 0 || var95 >= var25.hei || var25.collisions[var91 + var95 * var25.wid] & 1 != 0) {
                this._level.fx.lightningWallEnd(super.getEndX(), super.getEndY(), super.getWallAng(), 7169732);
            }
        }
    }

    public override function hitHero(e: en.Hero, from: tool.FPoint): Void {
        if (!this.useOnChallenge) {
            super.hitHero(e, from);
            return;
        }
        var challengeRoom: en.MIChallengeRoom = (cast pr.Level.inlineL41(this._level.entitiesByClass, 37352) : Array<en.MIChallengeRoom>)[0];
        if (challengeRoom != null) {
            challengeRoom.endChallenge();
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cd3: tool.Cooldown;
        var cd5: tool.Cooldown;
        var var154: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, subIndex);
        if (k == "startCyclePreview") {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(983564288, this.previewTime * this.cd.baseFps, false);
        }
        if (k == "cycle") {
            var alive2: Bool = this.alive;
            this.alive = !alive2;
            if (!this.alive) {
                cd3 = this.cd;
                cd3._setF(989855744, (cast((cast Data.truelle.byId.get("U28_LightningTrapRetractable") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float) - this.previewTime) * this.cd.baseFps, false);
                for (c in this.chains) {
                    c.alpha = 0.0;
                }
            } else {
                super.initSfx();
            }
            var cd4: tool.Cooldown = this.cd;
            cd4._setF(788529152, cast((cast Data.truelle.byId.get("U28_LightningTrapRetractable") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float) * this.cd.baseFps, false);
            var var128: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var128[0] = cast { inner: this.retractableBaseColor };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var128);
            for (glow in this.glowShaders) {
                glow.setGlowDatas(colorsData);
            }
        }
        if (k == "changeChainFrame") {
            for (c in this.chains) {
                c.get_anim().setFrame(Std.random(5));
                cd5 = this.cd;
                var154 = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
                fastCheck2 = cd5.fastCheck;
                get5 = cd5.fastCheck.get(979369984);
                if (get5 != null && var154 < get5.frames && false) {
                    continue;
                }
                if (var154 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd5.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd5.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var154;
                    } else {
                        cdInst4 = new tool.Cooldown.CdInst(979369984, var154);
                        cd5.fastCheck.set(979369984, cdInst4);
                        cd5.cdList.push(cdInst4);
                    }
                }
            }
        }
        if (k == "charging") {
            var cd6: tool.Cooldown = this.cd;
            cd6._setF(721420288, (cast 99999) * this.cd.baseFps, false);
        }
    }

    public override function canBeActive(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.alive;
        }
        return false;
    }

    public override function setLenght(): Void {
        var var5: LevelMap;
        this.len = 0;
        var x: Int = this.cx;
        var y: Int = this.cy;
        while (true) {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            if (x < 0 || x >= var5.wid || y < 0 || y >= var5.hei || var5.collisions[x + y * var5.wid] & 1 != 0) {
                break;
            }
            var rot2: Int = this.rot;
            switch (rot2) {
                case 0:
                    y--;
                case 1:
                    x++;
                case 2:
                    y++;
                case 3:
                    x--;
            }
            this.len++;
        }
        var len2: Int = this.len;
        this.len = (len2 < 99999 ? len2 : 99999);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (chainSprite in this.chains) {
            chainSprite.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function getCLID(): Int {
        return en.ltrap.LightningWallChallenge.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.retractable ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.useOnChallenge ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("retractable");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("useOnChallenge");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.LightningWallChallenge.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.retractable = false;
        this.useOnChallenge = true;
        this.alive = true;
        this.baseAlpha = 0.6;
        this.previewTime = 0.3;
        this.retractableBaseColor = 54015;
        this.retractableBaseSecColor = 16773836;
        this.previewBaseColor = 7473181;
        this.glowShaders = ([] : Array<GlowKey>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.retractable = __ctx.input.get(__ctx.inPos++) != 0;
        this.useOnChallenge = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.LightningWallChallenge.__eclids;
    }
}
