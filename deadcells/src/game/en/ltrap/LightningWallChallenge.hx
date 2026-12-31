// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import level.Room;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class LightningWallChallenge extends en.ltrap.LightningWall {
    @:generated public static var __eclids: Array<Int> = [717, 27514, 41441, 38538];

    @:s public var retractable: Bool = false;
    @:s public var useOnChallenge: Bool = true;
    public var alive: Bool = true;
    public var baseAlpha: Float = 0.6;
    public var previewTime: Float = 0.3;
    public var retractableBaseColor: Int = 54015;
    public var retractableBaseSecColor: Int = 16773836;
    public var previewBaseColor: Int = 7473181;
    public var chains: Array<HSprite>;
    public var glowShaders: Array<GlowKey> = ([] : Array<GlowKey>);

    public function new(lvl: pr.Level, x: Int, y: Int, custId: String, retractable: Bool = false, offset: Float = 0.0, useOnChallenge: Bool = true) {
        this.alive = true;
        this.retractable = retractable;
        this.useOnChallenge = useOnChallenge;
        this.onRotSet = function(lastRot: Int) {
        var roomAt: Room;
        var levelMap: LevelMap;
        var roomAt2: Room;
        var levelMap2: LevelMap;
        if (this._level == null) {
            roomAt = null;
        } else {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        if (roomAt != null) {
            if (this._level == null) {
                roomAt2 = null;
            } else {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt2.flags.toInt() & 4 != 0) {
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
        this.radius = 24 * (cast((cast Data.truelle.byId.get("U28_LightningTrapRetractable") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value1, Int) : Int);
        if (retractable) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2.setF("cycle", cast(((cast Data.truelle.byId.get("U28_LightningTrapRetractable") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0 + offset), Float) * cd3.baseFps, false);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var dirX: Int;
        if (this.rot == 1 || this.rot == 3) {
            var value: Float = (this.cx - super.getEndX() / 24.0) * -1.0;
            dirX = (value > 0.0 ? 1 : (value < 0.0 ? -1 : 0));
        } else {
            dirX = 0;
        }
        var dirY: Int;
        if (this.rot == 0 || this.rot == 2) {
            var value2: Float = (this.cy - super.getEndY() / 24.0) * -1.0;
            dirY = (value2 > 0.0 ? 1 : (value2 < 0.0 ? -1 : 0));
        } else {
            dirY = 0;
        }
        var value3: Float = this.cx + (dirX < 0 ? 1 : 0);
        var value4: Float = this.cy + (dirY < 0 ? 1 : 0);
        var value5: Float = super.getEndX() / 24.0;
        var value6: Float = super.getEndY() / 24.0;
        var chainDistance: Float = Math.sqrt((value3 - value5) * (value3 - value5) + (value4 - value6) * (value4 - value6));
        var value7: Float = chainDistance / (Assets.gameElements.getTile("chainBank").width / 24.0);
        var n: Int;
        if (value7 > 0.0) {
            var n2: Int = Std.int(value7 + 0.5);
            n = (n2 < value7 ? n2 + 1 : n2);
        } else {
            if (value7 < 0.0) {
                var n3: Int;
                n3 = Std.int(value7 - 0.5);
                n = (n3 < value7 ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        var chains: Array<HSprite> = ([] : Array<HSprite>);
        if (n > 0) {
            chains[n - 1] = cast null;
        }
        this.chains = chains;
        for (i in 0...this.chains.length) {
            var assetsGameElements: SpriteLib;
            assetsGameElements = Assets.gameElements;
            var rtSpriteRandom: ((Int) -> Int) = null;
            var rtSpriteParent: h2d.Object = null;
            var rtSpriteZero: Int = 0;
            if (rtSpriteZero < 0 || !assetsGameElements.groups.exists("chainBank") || (assetsGameElements.groups.get("chainBank") : LibGroup).frames.length <= rtSpriteZero) {
                throw "Unknown group " + "chainBank";
            }
            var rtSpriteRandom2: ((Int) -> Int);
            rtSpriteRandom2 = (rtSpriteRandom == null ? Std.random : rtSpriteRandom);
            var n4: Null<Int>;
            n4 = rtSpriteRandom2((assetsGameElements.groups.get("chainBank") : LibGroup).frames.length);
            var rtSpriteSmooth: Null<Bool> = null;
            if (n4 == null) {
                n4 = 0;
            }
            var e: HSprite;
            e = new HSprite(assetsGameElements, "chainBank", n4);
            if (rtSpriteParent != null) {
                rtSpriteParent.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSpriteSmooth != null) {
                e.smooth = rtSpriteSmooth;
            }
            var px: Float = (this.cx + (this.rot == 0 || this.rot == 2 ? 1 : 0)) * 24 + Assets.gameElements.getTile("chainBank").width * i * dirX;
            var py: Float = this.cy * 24 + Assets.gameElements.getTile("chainBank").width * i * dirY;
            e.x = px;
            e.y = py;
            e.alpha = this.baseAlpha;
            var loop: AnimManager;
            loop = e.get_anim().play("chainBank", null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = 0.25;
            }
            e.rotation = (this.rot == 0 || this.rot == 2 ? Math.PI / 2.0 : 0.0);
            var glow: GlowKey;
            var colorsData = ([{ inner: 6619114 }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
            glow = new GlowKey(colorsData);
            (cast e.addShader(glow) : GlowKey);
            this._level.scroller.addChildAt(e, Const.DP_FOREGROUND_BG);
            this.chains[i] = e;
            this.glowShaders.push(glow);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("changeChainFrame", 0.1 * this.cd.baseFps, false);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        if (this.cd.has("cyclePreview")) {
            if (!this.cd.hasSetS("previewWallFx", 0.03, false)) {
                var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                nativeArray = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                nativeArray[0] = cast { inner: this.previewBaseColor };
                colorsData = cast hl.types.ArrayObj.alloc(nativeArray);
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
                var previousGlowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; };
                previousGlowData = glow.getGlowData(0);
                var previousGlowDataInner: Int;
                previousGlowDataInner = previousGlowData.inner;
                var red: Float;
                red = (previousGlowDataInner >>> 16 : UInt);
                var mixedRed: Float;
                mixedRed = red + (((16004662 >>> 16 : UInt) : Float) - red) * 0.05;
                var green: Float;
                green = ((previousGlowDataInner >>> 8 & 255) : UInt);
                var mixedGreen: Float;
                mixedGreen = green + (((16004662 >>> 8 & 255 : UInt) : Float) - green) * 0.05;
                var value5: Float;
                value5 = ((previousGlowDataInner & 255) : UInt);
                var value6: Float;
                value6 = value5 + (((16004662 & 255 : UInt) : Float) - value5) * 0.05;
                var nativeArray2: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                nativeArray2 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                nativeArray2[0] = cast { inner: Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) };
                colorsData = cast hl.types.ArrayObj.alloc(nativeArray2);
                glow.setGlowDatas(colorsData);
            }
            for (c in this.chains) {
                c.alpha = this.baseAlpha;
            }
        }
    }

    public override function updateLightning(): Void {
        if (this.cd.has("active") && !this.cd.hasSetF("wallFx", 0.03 * this.cd.baseFps, false) && this.canBeActive()) {
            this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, super.getEndX(), super.getEndY(), 0.0, 0.0, this.cd.has("hitSomething") ? 16776960 : this.lightningMainColor, this.cd.has("hitSomething") ? 16721408 : this.lightningSecColor, true, true);
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap.hasColl(Std.int(super.getEndX() / 24.0), Std.int(super.getEndY() / 24.0))) {
                this._level.fx.lightningWallEnd(super.getEndX(), super.getEndY(), super.getWallAng(), 7169732);
            }
        }
    }

    public override function hitHero(e: en.Hero, from: tool.FPoint): Void {
        if (!this.useOnChallenge) {
            super.hitHero(e, from);
            return;
        }
        var challengeRoom: en.MIChallengeRoom = (cast this._level.entitiesByClass.get(37352) : Array<en.MIChallengeRoom>)[0];
        if (challengeRoom != null) {
            challengeRoom.endChallenge();
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "startCyclePreview") {
            this.cd.setS("cyclePreview", this.previewTime, false);
        }
        if (k == "cycle") {
            var alive: Bool = this.alive;
            this.alive = !alive;
            if (!this.alive) {
                this.cd.setS("startCyclePreview", (cast((cast Data.truelle.byId.get("U28_LightningTrapRetractable") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float) - this.previewTime), false);
                for (c in this.chains) {
                    c.alpha = 0.0;
                }
            } else {
                super.initSfx();
            }
            this.cd.setS("cycle", cast((cast Data.truelle.byId.get("U28_LightningTrapRetractable") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float), false);
            var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            nativeArray[0] = cast { inner: this.retractableBaseColor };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
            for (glow in this.glowShaders) {
                glow.setGlowDatas(colorsData);
            }
        }
        if (k == "changeChainFrame") {
            for (c in this.chains) {
                c.get_anim().setFrame(Std.random(5));
                var cd5: tool.Cooldown;
                cd5 = this.cd;
                var frames: Float;
                frames = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
                var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                fastCheck = cd5.fastCheck;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = cd5.fastCheck.get(cd5.key("changeChainFrame"));
                if (toolCdInst != null && frames < toolCdInst.frames && false) {
                    continue;
                }
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        cd5.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        cd5.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(979369984, frames);
                        cd5.fastCheck.set(cd5.key("changeChainFrame"), cdInst);
                        cd5.cdList.push(cdInst);
                    }
                }
            }
        }
        if (k == "charging") {
            this.cd.setS("active", (cast 99999), false);
        }
    }

    public override function canBeActive(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.alive;
        }
        return false;
    }

    public override function setLenght(): Void {
        this.len = 0;
        var x: Int = this.cx;
        var y: Int = this.cy;
        while (true) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap.hasColl(x, y)) {
                break;
            }
            var rot: Int = this.rot;
            switch (rot) {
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
        var len: Int = this.len;
        this.len = (len < 99999 ? len : 99999);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (chainSprite in this.chains) {
            chainSprite.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.LightningWallChallenge.__eclids;
    }
}
