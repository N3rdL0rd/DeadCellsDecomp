// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
class LavaGiant extends en.LevelTrap {
    public static var __eclids: Array<Int> = [9836, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.LavaGiant);

    public var cwid: Int;
    public var chei: Int;
    public var overflowTarget: Int;
    public var overflowCoeff: Float;
    public var surface: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int) {
        super(lvl, x, y);
        this.xr = 0.0;
        this.yr = 0.2;
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.cwid = w;
        this.chei = h;
        this.onScreenPadding = 50;
        this.overflowCoeff = 0.0;
        this.overflowTarget = 1;
        this.isAlwaysUpdated = true;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function setAffectS(x: Int, sec: Float, v: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (ignoreResist == null) {
            false;
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
    }

    public override function initGfx(): Void {
        var var14: LevelMap;
        var var34: LevelMap;
        var var37: LevelMap;
        var var41: Null<Int>;
        var var43: LevelMap;
        var var88: LevelMap;
        var var91: LevelMap;
        var var95: LevelMap;
        var var100: Null<Int>;
        var var102: LevelMap;
        super.initGfx();
        super.initSprite(Assets.gameElements, "lavaBg", cast 0, cast 0, Const.DP_FOREGROUND, null, null, null);
        if (this._level == null) {
            var14 = null;
        } else {
            var14 = this._level.map;
        }
        if (var14 != null) {
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.map;
            }
            if (var34.biome != null) {
                if (this._level == null) {
                    var37 = null;
                } else {
                    var37 = this._level.map;
                }
                if (var37.biome.lavaBg == null) {
                    var41 = 9115141;
                } else {
                    if (this._level == null) {
                        var43 = null;
                    } else {
                        var43 = this._level.map;
                    }
                    var41 = var43.biome.lavaBg;
                }
            } else {
                var41 = 9115141;
            }
        } else {
            var41 = 9115141;
        }
        var sprColor: h3d.Vector = this.spr.color;
        var var47: Null<Float> = 1.0;
        if (var47 == null) {
            var47 = 1.0;
        }
        var var5: Int = Std.int(cast(var47, Float) * 255.0) << 24 | cast(var41, Int);
        sprColor.x = (var5 >> 16 & 255) / 255.0;
        sprColor.y = (var5 >> 8 & 255) / 255.0;
        sprColor.z = (var5 & 255) / 255.0;
        sprColor.w = (var5 >>> 24) / 255.0;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "lavaSurface", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.surface = hSprite;
        this._level.scroller.addChildAt(this.surface, Const.DP_FOREGROUND);
        if (this._level == null) {
            var88 = null;
        } else {
            var88 = this._level.map;
        }
        if (var88 != null) {
            if (this._level == null) {
                var91 = null;
            } else {
                var91 = this._level.map;
            }
            if (var91.biome != null) {
                if (this._level == null) {
                    var95 = null;
                } else {
                    var95 = this._level.map;
                }
                if (var95.biome.lavaBg == null) {
                    var100 = 16567075;
                } else {
                    if (this._level == null) {
                        var102 = null;
                    } else {
                        var102 = this._level.map;
                    }
                    var100 = var102.biome.lavaSurface;
                }
            } else {
                var100 = 16567075;
            }
        } else {
            var100 = 16567075;
        }
        var surfaceColor: h3d.Vector = this.surface.color;
        var var108: Null<Float> = 1.0;
        if (var108 == null) {
            var108 = 1.0;
        }
        var var118: Int = Std.int(cast(var108, Float) * 255.0) << 24 | cast(var100, Int);
        surfaceColor.x = (var118 >> 16 & 255) / 255.0;
        surfaceColor.y = (var118 >> 8 & 255) / 255.0;
        surfaceColor.z = (var118 & 255) / 255.0;
        surfaceColor.w = (var118 >>> 24) / 255.0;
        this.surface.blendMode = h2d.BlendMode.Add;
    }

    public override function init(): Void {
        super.init();
    }

    public override function dispose(): Void {
        super.dispose();
        var surface2: HSprite = this.surface;
        if (surface2 != null && surface2.parent != null) {
            surface2.parent.removeChild(surface2);
        }
    }

    public override function postUpdate(): Void {
        var var17: h2d.col.IPoint;
        var var141: h2d.col.IPoint;
        var var231: Float;
        var var240: Float;
        var var270: h2d.col.IPoint;
        var var30: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var370: Float;
        var var378: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var37: Int = this.cwid * 24;
        var spr3: HSprite = this.spr;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData2: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData2.x, frameData2.y);
            spr3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var17 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var17.x = -Std.int(spr3.pivot.coordX + realX2);
                var17.y = -Std.int(spr3.pivot.coordY + realY2);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var17.x = -Std.int(realWid2 * spr3.pivot.centerFactorX + realX2);
                    var17.y = -Std.int(realHei2 * spr3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr3.rawTile.width;
            var rawTileHeight: Float = spr3.rawTile.height;
            var17 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var17.x = -Std.int(spr3.pivot.coordX);
                var17.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var17.x = -Std.int(rawTileWidth * spr3.pivot.centerFactorX);
                    var17.y = -Std.int(rawTileHeight * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = var17.x;
        spr3.rawTile.dy = var17.y;
        spr2.posChanged = true;
        spr2.scaleX = var37 / spr3.rawTile.width;
        var spr4: HSprite = this.spr;
        var var118: Float = this.chei + this.overflowTarget * this.overflowCoeff;
        var spr5: HSprite = this.spr;
        if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
            var frameData3: FrameData = spr5.frameData;
            spr5.rawTile.setPosition(frameData3.x, frameData3.y);
            spr5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var141 = new h2d.col.IPoint();
            if (!spr5.pivot.isUndefined && !spr5.pivot.usingFactor) {
                var141.x = -Std.int(spr5.pivot.coordX + realX3);
                var141.y = -Std.int(spr5.pivot.coordY + realY3);
            } else {
                if (!spr5.pivot.isUndefined && spr5.pivot.usingFactor) {
                    var141.x = -Std.int(realWid3 * spr5.pivot.centerFactorX + realX3);
                    var141.y = -Std.int(realHei3 * spr5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr5.rawTile.width;
            var rawTileHeight2: Float = spr5.rawTile.height;
            var141 = new h2d.col.IPoint();
            if (!spr5.pivot.isUndefined && !spr5.pivot.usingFactor) {
                var141.x = -Std.int(spr5.pivot.coordX);
                var141.y = -Std.int(spr5.pivot.coordY);
            } else {
                if (!spr5.pivot.isUndefined && spr5.pivot.usingFactor) {
                    var141.x = -Std.int(rawTileWidth2 * spr5.pivot.centerFactorX);
                    var141.y = -Std.int(rawTileHeight2 * spr5.pivot.centerFactorY);
                }
            }
        }
        spr5.rawTile.dx = var141.x;
        spr5.rawTile.dy = var141.y;
        spr4.posChanged = true;
        spr4.scaleY = var118 * 24.0 / spr5.rawTile.height;
        var spr6: HSprite = this.spr;
        spr6.posChanged = true;
        spr6.x = this.cx * 24;
        spr6.posChanged = true;
        spr6.y = (this.cy - this.overflowTarget * this.overflowCoeff) * 24.0;
        var surface2: HSprite = this.surface;
        surface2.posChanged = true;
        if (this.spr != null) {
            var231 = this.spr.x;
        } else {
            var231 = (this.cx + this.xr) * 24.0;
        }
        surface2.x = var231;
        surface2.posChanged = true;
        if (this.spr != null) {
            var240 = this.spr.y;
        } else {
            var240 = (this.cy + this.yr) * 24.0;
        }
        surface2.y = var240;
        var surface3: HSprite = this.surface;
        var var249: Int = this.cwid * 24;
        var surface4: HSprite = this.surface;
        if (!surface4.destroyed && surface4.lib != null && surface4.groupName != null && surface4.frameData != null) {
            var frameData4: FrameData = surface4.frameData;
            surface4.rawTile.setPosition(frameData4.x, frameData4.y);
            surface4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var270 = new h2d.col.IPoint();
            if (!surface4.pivot.isUndefined && !surface4.pivot.usingFactor) {
                var270.x = -Std.int(surface4.pivot.coordX + realX4);
                var270.y = -Std.int(surface4.pivot.coordY + realY4);
            } else {
                if (!surface4.pivot.isUndefined && surface4.pivot.usingFactor) {
                    var270.x = -Std.int(realWid4 * surface4.pivot.centerFactorX + realX4);
                    var270.y = -Std.int(realHei4 * surface4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = surface4.rawTile.width;
            var rawTileHeight3: Float = surface4.rawTile.height;
            var270 = new h2d.col.IPoint();
            if (!surface4.pivot.isUndefined && !surface4.pivot.usingFactor) {
                var270.x = -Std.int(surface4.pivot.coordX);
                var270.y = -Std.int(surface4.pivot.coordY);
            } else {
                if (!surface4.pivot.isUndefined && surface4.pivot.usingFactor) {
                    var270.x = -Std.int(rawTileWidth3 * surface4.pivot.centerFactorX);
                    var270.y = -Std.int(rawTileHeight3 * surface4.pivot.centerFactorY);
                }
            }
        }
        surface4.rawTile.dx = var270.x;
        surface4.rawTile.dy = var270.y;
        surface3.posChanged = true;
        surface3.scaleX = var249 / surface4.rawTile.width;
        var cd2: tool.Cooldown = this.cd;
        var var345: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(968884224)) {
            var30 = true;
        } else {
            var var352: Float = Math.ffloor(var345 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(968884224);
            if (get2 == null || var352 >= get2.frames || !false) {
                if (var352 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var352;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(968884224, var352);
                        cd2.fastCheck.set(968884224, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var30 = false;
        }
        if (!var30) {
            var fx2: Fx = this._level.fx;
            if (this.spr != null) {
                var370 = this.spr.x;
            } else {
                var370 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var378 = this.spr.y;
            } else {
                var378 = (this.cy + this.yr) * 24.0;
            }
            fx2.lavaGiant(var370, var378, this.cwid * 24, this.chei * 24);
        }
    }

    public override function _isOnScreen(): Bool {
        var viewport2: Viewport;
        var var20: Float;
        var var28: Float;
        var onScreenPadding2: Int;
        if (pr.Game.ME.curLevel == this._level) {
            if (this._level.viewport != null) {
                viewport2 = this._level.viewport;
                var20 = (this.cx + this.xr) * 24.0;
                var28 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                onScreenPadding2 = this.onScreenPadding;
                if (!(viewport2.x + (viewport2.wid >> 1) + onScreenPadding2 < var20) && !(var20 + this.cwid * 24 < viewport2.x - (viewport2.wid >> 1) - onScreenPadding2)) {
                    if (!(viewport2.y + (viewport2.hei >> 1) + onScreenPadding2 < var28) && !(var28 + this.chei * 24 < viewport2.y - (viewport2.hei >> 1) - onScreenPadding2)) {
                        return true;
                    }
                    return false;
                }
                return false;
            }
            return false;
        } else {
            return false;
        }
    }

    public override function fixedUpdate(): Void {
        var overflowHei: Float;
        var eCd: tool.Cooldown;
        var var66: Float;
        var var22: Bool;
        var var73: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var a: tool.atk.AttackData;
        super.cancelVelocities();
        super.fixedUpdate();
        if (!this.isOutOfGame) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                if (e != this && e.life > 0 && !e.destroyed && (Std.is(e, en.Hero) || Std.is(e, pow.PolloPower))) {
                    overflowHei = this.overflowTarget * this.overflowCoeff;
                    if (e.cx >= this.cx && e.cx < this.cx + this.cwid && (e.cy + e.yr) * 24.0 >= (this.cy - overflowHei) * 24.0 && (e.cy + e.yr) * 24.0 < (this.cy + this.chei + overflowHei) * 24.0) {
                        eCd = e.cd;
                        var66 = 0.8 * e.cd.baseFps;
                        if (eCd.fastCheck.exists(-1627389952)) {
                            var22 = true;
                        } else {
                            var73 = Math.ffloor(var66 * 1000.0) / 1000.0;
                            get2 = eCd.fastCheck.get(-1627389952);
                            if (get2 == null || var73 >= get2.frames || !false) {
                                if (var73 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        eCd.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        eCd.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var73;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(-1627389952, var73);
                                        eCd.fastCheck.set(-1627389952, cdInst);
                                        eCd.cdList.push(cdInst);
                                    }
                                }
                            }
                            var22 = false;
                        }
                        if (!var22) {
                            a = tool.atk.AttackUtils.createFromMob(this, 8, null);
                            a.dmgType = DamageType.Fire;
                            a.addTag(7);
                            a.addTag(9);
                            tool.atk.AttackUtils.hit(a, e);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.LavaGiant.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.LavaGiant.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var cwid2: Int = this.cwid;
        if (cwid2 >= 0 && cwid2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cwid2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cwid2);
            @:privateAccess out4.pos += 4;
        }
        var chei2: Int = this.chei;
        if (chei2 >= 0 && chei2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = chei2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), chei2);
            @:privateAccess out7.pos += 4;
        }
        var overflowTarget2: Int = this.overflowTarget;
        if (overflowTarget2 >= 0 && overflowTarget2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = overflowTarget2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), overflowTarget2);
            @:privateAccess out10.pos += 4;
        }
        var overflowCoeff2: Float = this.overflowCoeff;
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
            (@:privateAccess out11.__expand(0));
        }
        if ((@:privateAccess out11.pos) & 3 == 0) {
            (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), overflowCoeff2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, overflowCoeff2);
            ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out11.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cwid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("overflowTarget");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("overflowCoeff");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.LavaGiant.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cwid = var11;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var20: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var22: Int = input3.get(inPos3);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chei = var22;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var31: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var33: Int = input4.get(inPos4);
        if (var33 == 128) {
            var33 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.overflowTarget = var33;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.overflowCoeff = float;
    }
}
