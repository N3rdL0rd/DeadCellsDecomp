// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import level.LevelAudio.Event;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class HLDAltar extends en.Deco {
    public static var __eclids: Array<Int> = [36249, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.HLDAltar);

    public var playSound: Bool;
    public var transitionTime: Float;
    public var offTime: Float;
    public var onTime: Float;
    public var glow: HSprite;
    public var force: Float;
    public var volume: Float;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.force = 1.0;
        super(lvl, x, y);
    }

    public override function initGfx(): Void {
        var normalMapTexture: h3d.mat.Texture;
        super.initGfx();
        var friendAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
        super.initSprite(friendAtlas, "hyperLightDrifterRoom", 0.5, 1.0, Const.DP_ROOM_BACK, null, null, null);
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps", 0.5);
        var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = this._level.lDisp.getLayerConf("MainBackProps");
        if (cfg != null && cfg.lightType != 0) {
            var friendAtlas1: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
            if (friendAtlas1 != null) {
                normalMapTexture = friendAtlas1.getNormalMapFromSprite(this.spr);
                if (normalMapTexture != null) {
                    this.spr.addOrUpdateNormalMapTexture(normalMapTexture);
                }
            }
        }
        var var39: Null<Int> = 0;
        var var40: Null<Float> = 0.5;
        var var42: Null<Float> = 1.0;
        var spr2: h2d.Object<Dynamic> = this.spr;
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var40 == null) {
            var40 = 0.0;
        }
        if (var39 == null) {
            var39 = 0;
        }
        var hSprite: HSprite = new HSprite(friendAtlas, "hyperLightDrifterRoomLight", var39, null);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var40, Float);
        pivot2.centerFactorY = cast(var42, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_BACK_FX);
        this.glow.blendMode = h2d.BlendMode.Add;
        this.glow.alpha = 0.0;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var _tween: Tween;
        var cdInst: tool.Cooldown.CdInst;
        var tw3: Tweenie;
        var var52: (Void -> Dynamic);
        var var53: (Void -> Float);
        var var54: ((Dynamic) -> Void);
        var var55: ((Float) -> Void);
        var cd3: tool.Cooldown;
        var var75: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var tw4: Tweenie;
        var var97: (Void -> Dynamic);
        var var98: (Void -> Float);
        var var99: ((Dynamic) -> Void);
        var var100: ((Float) -> Void);
        super.onCooldownEnd(k, subIndex);
        if (k == "startOffToOn") {
            var tw2: Tweenie = this.tw;
            var var8: (Void -> Dynamic) = () -> this.glow.alpha;
            if (var8 == null) {
                var9 = null;
            } else {
                var9 = () -> cast(var8(), Float);
            }
            var var10: ((Dynamic) -> Void) = (_setV) -> this.glow.alpha = cast(_setV, Float);
            var11 = var10;
            _tween = tw2.create_(var9, var11, null, this.force, TType.TEaseIn, this.transitionTime * 1000.0);
            var cd2: tool.Cooldown = this.cd;
            var var37: Float = Math.ffloor((this.transitionTime + this.onTime) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1151336448);
            if (get2 == null || !(var37 < get2.frames) || !false) {
                if (var37 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var37;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1151336448, var37);
                        cd2.fastCheck.set(1151336448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (k == "startOnToOff") {
                tw3 = this.tw;
                var52 = () -> this.glow.alpha;
                if (var52 == null) {
                    var53 = null;
                } else {
                    var53 = () -> cast(var52(), Float);
                }
                var54 = (_setV) -> this.glow.alpha = cast(_setV, Float);
                var55 = var54;
                _tween = tw3.create_(var53, var55, null, 0.0, TType.TEaseIn, this.transitionTime * 1000.0);
                cd3 = this.cd;
                var75 = Math.ffloor((this.transitionTime + this.offTime) * this.cd.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(#if deadcells_windows 847249408 #else 845152256 #end);
                if (get3 == null || !(var75 < get3.frames) || !false) {
                    if (var75 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var75;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(#if deadcells_windows 847249408 #else 845152256 #end, var75);
                            cd3.fastCheck.set(#if deadcells_windows 847249408 #else 845152256 #end, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
            } else {
                if (k == "fadePulse") {
                    tw4 = this.tw;
                    var97 = () -> this.force;
                    if (var97 == null) {
                        var98 = null;
                    } else {
                        var98 = () -> cast(var97(), Float);
                    }
                    var99 = (_setV) -> this.force = cast(_setV, Float);
                    var100 = var99;
                    _tween = tw4.create_(var98, var100, null, 0.0, TType.TEaseIn, cast 15000);
                    this.playSound = false;
                }
            }
        }
    }

    public function startPulse(transitionTime: Float, offTime: Float, onTime: Float, snd: hxd.res.Sound, fadeTime: Float, volume: Null<Float>): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var9: Null<Float>;
        this.transitionTime = transitionTime;
        this.offTime = offTime;
        this.onTime = onTime;
        this.volume = cast(volume, Float);
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor(1.0 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(#if deadcells_windows 847249408 #else 845152256 #end);
        if (get2 == null || !(var31 < get2.frames) || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(#if deadcells_windows 847249408 #else 845152256 #end, var31);
                    cd2.fastCheck.set(#if deadcells_windows 847249408 #else 845152256 #end, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.playSound = true;
        if (snd != null) {
            var lAudio2: LevelAudio = this._level.lAudio;
            if (volume == null) {
                var9 = 1.0;
            } else {
                var9 = this.volume;
            }
            var loop: Event = lAudio2.playEventOn(snd, this, var9, 1.0, null);
            loop.holdWhile(() -> this.playSound, true, fadeTime, null);
        }
    }

    public override function fixedUpdate(): Void {
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        glow2.x = (this.cx + this.xr) * 24.0;
        glow2.posChanged = true;
        glow2.y = (this.cy + this.yr) * 24.0;
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.HLDAltar.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.HLDAltar.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.playSound ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var transitionTime2: Float = this.transitionTime;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), transitionTime2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, transitionTime2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var offTime2: Float = this.offTime;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), offTime2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, offTime2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var onTime2: Float = this.onTime;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), onTime2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, onTime2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("playSound");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("transitionTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("offTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("onTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.HLDAltar.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.force = 1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.playSound = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.transitionTime = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.offTime = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.onTime = float3;
    }
}
