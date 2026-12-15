// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
class Pendulum extends en.Deco {
    public static var __eclids: Array<Int> = [23585, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.Pendulum);

    public var chains: Array<HSpriteBE>;
    public var cont: h2d.Layers;
    public var sbChain: HSpriteBatch;
    public var idChain: String;
    public var depth: Int;
    public var posX: Float;
    public var posY: Float;
    public var distToCeil: Int;
    public var dAng: Float;
    public var ang: Float;
    public var dChain: Float;
    public var frictAng: Float;
    public var frictWeight: Float;
    public var frictChain: Float;
    public var tingle: Float;
    public var offSetStopTingle: Float;
    public var dVItem: Float;
    public var dItem: Float;
    public var dGlow: Float;
    public var x: Float;
    public var y: Float;
    public var ceilX: Float;
    public var ceilY: Float;
    public var forcedCeilY: Null<Float>;
    public var isTingling: Bool;
    public var weightMult: Float;
    public var offsetY: Int;
    public var heiTileChain: Int;

    public function new(lvl: pr.Level, idChain: String, posX: Float, posY: Float) {
        this.offSetStopTingle = 0.0001;
        super(lvl, 0, 0);
        this.posX = posX;
        this.posY = posY;
        this.idChain = idChain;
        this.weightMult = 1.0;
        this.dAng = 0.0;
        this.ang = 0.0;
        this.hei = 0.0;
        this.isTingling = false;
        this.forcedCeilY = null;
        this.depth = Const.DP_ROOM_FRONT;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.sbChain == null) {
            throw "the chain has no spriteBatch. Please set it before the intGfx super()";
        }
        this.chains = ([] : Array<HSpriteBE>);
        this.cont = new h2d.Layers(null);
        this.ySort();
        this.setPosition(this.posX, this.posY);
    }

    public function ySort(): Void {
        this._level.scroller.addChildAt(this.cont, this.depth);
    }

    public function setPosition(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.initChain();
    }

    public function initChain(offset: Int = 0): Void {
        var var47: Float;
        var c: HSpriteBE;
        var slib2: SpriteLib;
        var sbChain2: HSpriteBatch;
        var idChain2: String;
        var var83: Null<Float>;
        var var32: Null<Float>;
        var hSpriteBE: HSpriteBE;
        var pivot2: SpritePivot;
        this.offsetY = offset;
        this.ceilX = (this.cx + this.xr) * 24.0;
        if (this.forcedCeilY == null) {
            var47 = this._level.map.getCeilY(this.cx, this.cy, null, null) * 24;
        } else {
            var47 = cast(this.forcedCeilY, Float);
        }
        this.ceilY = var47;
        this.distToCeil = Std.int((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.ceilY);
        this.onScreenPadding = this.distToCeil;
        this.x = this.ceilX;
        this.y = this.ceilY + this.distToCeil;
        var cont2: h2d.Layers = this.cont;
        cont2.posChanged = true;
        cont2.x = this.x;
        cont2.posChanged = true;
        cont2.y = this.y;
        this.heiTileChain = this._level.slib.getTile(this.idChain, 0, (null : libs.heaps.slib.TileFlipMode)).height;
        if (this.chains != null) {
            var max: Int = Std.int(this.distToCeil / this.heiTileChain);
            for (i in 0...max) {
                c = this.chains[i];
                if (c == null) {
                    slib2 = this._level.slib;
                    sbChain2 = this.sbChain;
                    idChain2 = this.idChain;
                    var83 = 0.5;
                    var32 = cast 1;
                    if (var32 == null) {
                        var32 = 0.0;
                    }
                    if (var83 == null) {
                        var83 = 0.0;
                    }
                    if (sbChain2.tile.isDisposed() && slib2.pages.length == 1) {
                        sbChain2.tile.setTexture(slib2.pages[0].innerTex);
                    }
                    hSpriteBE = new HSpriteBE(sbChain2, slib2, idChain2, 0);
                    pivot2 = hSpriteBE.pivot;
                    pivot2.centerFactorX = cast(var83, Float);
                    pivot2.centerFactorY = cast(var32, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    hSpriteBE.updateTile();
                    c = hSpriteBE;
                    this.chains.push(c);
                }
                c.x = this.ceilX;
                c.y = this.distToCeil - this.offsetY - i * this.heiTileChain + this.ceilY;
            }
        }
    }

    public function initTingle(dir: Int, fromEntity: Bool): Void {
        var var12: Float;
        var var48: Float;
        if (fromEntity) {
            var12 = 0.02 + Math.random() * 0.02;
        } else {
            var12 = 0.001 + Math.random() * 0.002;
        }
        this.tingle = var12;
        this.tingle *= 1.0 / this.weightMult;
        this.tingle *= Math.min(1.0, 1.0 / (this.distToCeil / 240.0));
        this.dAng += this.tingle * dir;
        this.frictAng = 0.9 + Math.random() * 0.07999999999999996;
        this.frictWeight = 0.01 + Math.random() * 0.01;
        if (fromEntity) {
            var48 = 8.0 + Math.random() * 4.0;
        } else {
            var48 = 2.0 + Math.random() * 2.0;
        }
        this.dChain = var48;
        this.dChain *= super.get_tmod();
        this.frictChain = this.frictAng;
        this.isTingling = true;
    }

    public override function postUpdate(): Void {
        var var5: Float;
        var var17: Bool;
        var var69: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var85: Bool;
        var var90: Int;
        var var113: Float;
        var var123: Float;
        var var137: Float;
        var cd3: tool.Cooldown;
        var var146: Float;
        var var150: Bool;
        var var155: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var174: Bool;
        var var176: Int;
        var n1: Float;
        var var289: Float;
        var c: HSpriteBE;
        var n: HSpriteBE;
        super.postUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            var var43: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var var56: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
            var5 = var43 * var43 + var56 * var56;
        }
        if (var5 < 2.25) {
            var cd2: tool.Cooldown = this.cd;
            var var63: Float = 0.75 * this.cd.baseFps;
            if (cd2.fastCheck.exists(830472192)) {
                var17 = true;
            } else {
                var69 = Math.ffloor(var63 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(830472192);
                if (get2 == null || var69 >= get2.frames || !false) {
                    if (var69 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var69;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(830472192, var69);
                            cd2.fastCheck.set(830472192, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
            var85 = !var17;
        } else {
            var85 = false;
        }
        if (var85) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var90 = this.dir;
            } else {
                var90 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            this.initTingle(var90, true);
        }
        if (!this.isTingling) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                if (e == null) {
                    var113 = 99999.0;
                } else {
                    var123 = this.cx + this.xr - (e.cx + e.xr);
                    var137 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var113 = var123 * var123 + var137 * var137;
                }
                if (var113 < 2.25) {
                    cd3 = this.cd;
                    var146 = 0.75 * this.cd.baseFps;
                    if (cd3.fastCheck.exists(830472192)) {
                        var150 = true;
                    } else {
                        var155 = Math.ffloor(var146 * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(830472192);
                        if (get3 == null || var155 >= get3.frames || !false) {
                            if (var155 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var155;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(830472192, var155);
                                    cd3.fastCheck.set(830472192, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        var150 = false;
                    }
                    var174 = !var150;
                } else {
                    var174 = false;
                }
                if (var174) {
                    if (e == null) {
                        var176 = this.dir;
                    } else {
                        var176 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    this.initTingle(var176, true);
                    break;
                }
            }
        }
        if (!this.isTingling && Std.random(10000) == 0) {
            var var199: Int = Std.random(2) * 2 - 1;
            this.initTingle(var199, false);
        }
        if (!this.isTingling) {
            return;
        }
        this.ang = Math.atan2(this.y - this.ceilY, this.x - this.ceilX);
        this.dAng *= Math.pow(this.frictAng, super.get_tmod());
        this.dAng += Math.cos(this.ang) * this.frictWeight * super.get_tmod();
        if (this.isTingling && this.dAng > -0.001 && this.dAng < 0.001 && this.ang < Math.PI * (0.5 + this.offSetStopTingle) && Math.PI * (0.5 - this.offSetStopTingle) < this.ang) {
            this.ang = Math.PI * 0.5;
            this.dAng = 0.0;
            this.isTingling = false;
        }
        this.ang += this.dAng * super.get_tmod();
        this.x = this.ceilX + Math.cos(this.ang) * this.distToCeil;
        this.y = this.ceilY + Math.sin(this.ang) * this.distToCeil;
        var cont2: h2d.Layers = this.cont;
        cont2.posChanged = true;
        cont2.x = this.x;
        cont2.posChanged = true;
        cont2.y = this.y;
        var cont3: h2d.Layers = this.cont;
        cont3.posChanged = true;
        cont3.rotation = this.ang - Math.PI * 0.5;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            n1 = (i - this.chains.length * 0.5) / this.chains.length;
            var289 = Math.abs(n1);
            n1 = (var289 * 2.0 - 1.0) * -1.0;
            if (i == 0 || i == this.chains.length - 1) {
                n1 = 0.0;
            }
            c = this.chains[i];
            c.x = this.ceilX + Math.cos((Std.int(pr.Game.ME.ftime) + i) / 5.0) * this.dChain * n1;
            c.x -= Math.sin(this.cont.rotation) * (1.0 - (i + 1) / this.chains.length) * this.distToCeil;
            c.y = this.distToCeil * Math.cos(this.cont.rotation) - this.offsetY - i * this.heiTileChain + this.ceilY;
        }
        this.dChain *= Math.pow(this.frictChain, super.get_tmod());
        var chainsLength2: Int = this.chains.length;
        for (i in 0...chainsLength2) {
            c = this.chains[i];
            n = this.chains[i + 1];
            if (n == null) {
                continue;
            }
            c.rotation = Math.atan2(c.y - n.y, c.x - n.x) - 1.57075;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (c in this.chains) {
            c.visible = this.isOnScreen;
        }
        this.cont.set_visible(this.isOnScreen);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.Pendulum.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.Pendulum.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var bytesAlignBuffer18: hl.Bytes;
        super.serialize(__ctx);
        var idChain2: String = this.idChain;
        if (idChain2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(idChain2, null);
            var var24: Int = ofString2.length + 1;
            if (var24 >= 0 && var24 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var24;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var24);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var depth2: Int = this.depth;
        if (depth2 >= 0 && depth2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = depth2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), depth2);
            @:privateAccess out8.pos += 4;
        }
        var posX2: Float = this.posX;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), posX2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, posX2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var posY2: Float = this.posY;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), posY2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, posY2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
        var distToCeil2: Int = this.distToCeil;
        if (distToCeil2 >= 0 && distToCeil2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out11.b);
            var pos7: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos7 + 1;
            b7[pos7] = distToCeil2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out12.b);
            var pos8: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos8 + 1;
            b8[pos8] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), distToCeil2);
            @:privateAccess out13.pos += 4;
        }
        var dAng2: Float = this.dAng;
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
            (@:privateAccess out14.__expand(0));
        }
        if ((@:privateAccess out14.pos) & 3 == 0) {
            (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), dAng2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, dAng2);
            ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out14.pos += 4;
        var ang2: Float = this.ang;
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
            (@:privateAccess out15.__expand(0));
        }
        if ((@:privateAccess out15.pos) & 3 == 0) {
            (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), ang2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, ang2);
            ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out15.pos += 4;
        var dChain2: Float = this.dChain;
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
            (@:privateAccess out16.__expand(0));
        }
        if ((@:privateAccess out16.pos) & 3 == 0) {
            (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), dChain2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, dChain2);
            ((@:privateAccess out16.b)).blit((@:privateAccess out16.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out16.pos += 4;
        var frictAng2: Float = this.frictAng;
        var out17: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
            (@:privateAccess out17.__expand(0));
        }
        if ((@:privateAccess out17.pos) & 3 == 0) {
            (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), frictAng2);
        } else {
            var bytesAlignBuffer6: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer6.setF32(0, frictAng2);
            ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out17.pos += 4;
        var frictWeight2: Float = this.frictWeight;
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
            (@:privateAccess out18.__expand(0));
        }
        if ((@:privateAccess out18.pos) & 3 == 0) {
            (@:privateAccess out18.b).setF32((@:privateAccess out18.pos), frictWeight2);
        } else {
            var bytesAlignBuffer7: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer7.setF32(0, frictWeight2);
            ((@:privateAccess out18.b)).blit((@:privateAccess out18.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out18.pos += 4;
        var frictChain2: Float = this.frictChain;
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
            (@:privateAccess out19.__expand(0));
        }
        if ((@:privateAccess out19.pos) & 3 == 0) {
            (@:privateAccess out19.b).setF32((@:privateAccess out19.pos), frictChain2);
        } else {
            var bytesAlignBuffer8: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer8.setF32(0, frictChain2);
            ((@:privateAccess out19.b)).blit((@:privateAccess out19.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out19.pos += 4;
        var tingle2: Float = this.tingle;
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
            (@:privateAccess out20.__expand(0));
        }
        if ((@:privateAccess out20.pos) & 3 == 0) {
            (@:privateAccess out20.b).setF32((@:privateAccess out20.pos), tingle2);
        } else {
            var bytesAlignBuffer9: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer9.setF32(0, tingle2);
            ((@:privateAccess out20.b)).blit((@:privateAccess out20.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out20.pos += 4;
        var offSetStopTingle2: Float = this.offSetStopTingle;
        var out21: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
            (@:privateAccess out21.__expand(0));
        }
        if ((@:privateAccess out21.pos) & 3 == 0) {
            (@:privateAccess out21.b).setF32((@:privateAccess out21.pos), offSetStopTingle2);
        } else {
            var bytesAlignBuffer10: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer10.setF32(0, offSetStopTingle2);
            ((@:privateAccess out21.b)).blit((@:privateAccess out21.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out21.pos += 4;
        var dVItem2: Float = this.dVItem;
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
            (@:privateAccess out22.__expand(0));
        }
        if ((@:privateAccess out22.pos) & 3 == 0) {
            (@:privateAccess out22.b).setF32((@:privateAccess out22.pos), dVItem2);
        } else {
            var bytesAlignBuffer11: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer11.setF32(0, dVItem2);
            ((@:privateAccess out22.b)).blit((@:privateAccess out22.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out22.pos += 4;
        var dItem2: Float = this.dItem;
        var out23: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
            (@:privateAccess out23.__expand(0));
        }
        if ((@:privateAccess out23.pos) & 3 == 0) {
            (@:privateAccess out23.b).setF32((@:privateAccess out23.pos), dItem2);
        } else {
            var bytesAlignBuffer12: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer12.setF32(0, dItem2);
            ((@:privateAccess out23.b)).blit((@:privateAccess out23.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out23.pos += 4;
        var dGlow2: Float = this.dGlow;
        var out24: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
            (@:privateAccess out24.__expand(0));
        }
        if ((@:privateAccess out24.pos) & 3 == 0) {
            (@:privateAccess out24.b).setF32((@:privateAccess out24.pos), dGlow2);
        } else {
            var bytesAlignBuffer13: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer13.setF32(0, dGlow2);
            ((@:privateAccess out24.b)).blit((@:privateAccess out24.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out24.pos += 4;
        var x2: Float = this.x;
        var out25: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
            (@:privateAccess out25.__expand(0));
        }
        if ((@:privateAccess out25.pos) & 3 == 0) {
            (@:privateAccess out25.b).setF32((@:privateAccess out25.pos), x2);
        } else {
            var bytesAlignBuffer14: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer14.setF32(0, x2);
            ((@:privateAccess out25.b)).blit((@:privateAccess out25.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out25.pos += 4;
        var y2: Float = this.y;
        var out26: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
            (@:privateAccess out26.__expand(0));
        }
        if ((@:privateAccess out26.pos) & 3 == 0) {
            (@:privateAccess out26.b).setF32((@:privateAccess out26.pos), y2);
        } else {
            var bytesAlignBuffer15: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer15.setF32(0, y2);
            ((@:privateAccess out26.b)).blit((@:privateAccess out26.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out26.pos += 4;
        var ceilX2: Float = this.ceilX;
        var out27: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
            (@:privateAccess out27.__expand(0));
        }
        if ((@:privateAccess out27.pos) & 3 == 0) {
            (@:privateAccess out27.b).setF32((@:privateAccess out27.pos), ceilX2);
        } else {
            var bytesAlignBuffer16: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer16.setF32(0, ceilX2);
            ((@:privateAccess out27.b)).blit((@:privateAccess out27.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out27.pos += 4;
        var ceilY2: Float = this.ceilY;
        var out28: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
            (@:privateAccess out28.__expand(0));
        }
        if ((@:privateAccess out28.pos) & 3 == 0) {
            (@:privateAccess out28.b).setF32((@:privateAccess out28.pos), ceilY2);
        } else {
            var bytesAlignBuffer17: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer17.setF32(0, ceilY2);
            ((@:privateAccess out28.b)).blit((@:privateAccess out28.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out28.pos += 4;
        if (this.forcedCeilY == null) {
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out29.b);
            var pos9: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out30.b);
            var pos10: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos10 + 1;
            b10[pos10] = 1;
            var forcedCeilY2: Float = cast(this.forcedCeilY, Float);
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                (@:privateAccess out31.__expand(0));
            }
            if ((@:privateAccess out31.pos) & 3 == 0) {
                (@:privateAccess out31.b).setF32((@:privateAccess out31.pos), forcedCeilY2);
            } else {
                bytesAlignBuffer18 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer18.setF32(0, forcedCeilY2);
                ((@:privateAccess out31.b)).blit((@:privateAccess out31.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out31.pos += 4;
        }
        var var621: Int = (this.isTingling ? 1 : 0);
        var out32: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
            (@:privateAccess out32.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out32.b);
        var pos11: Int = (@:privateAccess out32.pos);
        @:privateAccess out32.pos = pos11 + 1;
        b11[pos11] = var621;
        var weightMult2: Float = this.weightMult;
        var out33: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
            (@:privateAccess out33.__expand(0));
        }
        if ((@:privateAccess out33.pos) & 3 == 0) {
            (@:privateAccess out33.b).setF32((@:privateAccess out33.pos), weightMult2);
        } else {
            var bytesAlignBuffer19: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer19.setF32(0, weightMult2);
            ((@:privateAccess out33.b)).blit((@:privateAccess out33.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out33.pos += 4;
        var offsetY2: Int = this.offsetY;
        if (offsetY2 >= 0 && offsetY2 < 128) {
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out34.b);
            var pos12: Int = (@:privateAccess out34.pos);
            @:privateAccess out34.pos = pos12 + 1;
            b12[pos12] = offsetY2;
        } else {
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out35.b);
            var pos13: Int = (@:privateAccess out35.pos);
            @:privateAccess out35.pos = pos13 + 1;
            b13[pos13] = 128;
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                (@:privateAccess out36.__expand(0));
            }
            (@:privateAccess out36.b).setI32((@:privateAccess out36.pos), offsetY2);
            @:privateAccess out36.pos += 4;
        }
        var heiTileChain2: Int = this.heiTileChain;
        if (heiTileChain2 >= 0 && heiTileChain2 < 128) {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out37.b);
            var pos14: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos14 + 1;
            b14[pos14] = heiTileChain2;
        } else {
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out38.b);
            var pos15: Int = (@:privateAccess out38.pos);
            @:privateAccess out38.pos = pos15 + 1;
            b15[pos15] = 128;
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                (@:privateAccess out39.__expand(0));
            }
            (@:privateAccess out39.b).setI32((@:privateAccess out39.pos), heiTileChain2);
            @:privateAccess out39.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("idChain");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("depth");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("posX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("posY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("distToCeil");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dChain");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("frictAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("frictWeight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("frictChain");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tingle");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("offSetStopTingle");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dVItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dGlow");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("x");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("y");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ceilX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ceilY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("forcedCeilY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("isTingling");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("weightMult");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("offsetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("heiTileChain");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.Pendulum.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.offSetStopTingle = 0.0001;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var35: Int = input2.get(inPos2);
        if (var35 == 128) {
            var35 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var35 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var35 - 1, null);
            __ctx.inPos += var35 - 1;
        }
        this.idChain = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var50: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var52: Int = input3.get(inPos3);
        if (var52 == 128) {
            var52 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.depth = var52;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.posX = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.posY = float2;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var71: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var73: Int = input4.get(inPos4);
        if (var73 == 128) {
            var73 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.distToCeil = var73;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dAng = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dChain = float5;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.frictAng = float6;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.frictWeight = float7;
        var float8: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.frictChain = float8;
        var float9: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tingle = float9;
        var float10: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.offSetStopTingle = float10;
        var float11: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dVItem = float11;
        var float12: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dItem = float12;
        var float13: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dGlow = float13;
        var float14: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.x = float14;
        var float15: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.y = float15;
        var float16: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ceilX = float16;
        var float17: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ceilY = float17;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var157: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        if (input5.get(inPos5) == 0) {
            this.forcedCeilY = null;
        } else {
            var float18: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.forcedCeilY = float18;
        }
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.isTingling = input6.get(inPos6) != 0;
        var float19: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.weightMult = float19;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var181: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var183: Int = input7.get(inPos7);
        if (var183 == 128) {
            var183 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offsetY = var183;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var192: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var194: Int = input8.get(inPos8);
        if (var194 == 128) {
            var194 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.heiTileChain = var194;
    }
}
