// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class UnstableGround extends en.LevelTrap {
    public static var __eclids: Array<Int> = [20588, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.UnstableGround);

    public var beforeOpenS: Float;
    public var openedDurationS: Float;
    public var ready: Bool;
    public var width: Int;
    public var unstable: Bool;
    public var sprOffsetY: Float;

    public function new(lvl: pr.Level, cx: Int, cy: Int, cw: Int) {
        super(lvl, cx, cy);
        this.width = cw;
        super.disableAllPhysics();
        super.setPosCase(cx, cy, 0.5, 1.0);
        this.beforeOpenS = 3.0;
        this.openedDurationS = 1.0;
        this.ready = true;
        this.unstable = false;
    }

    public override function initGfx(): Void {
        var leftEdge: Bool;
        var rightEdge: Bool;
        var tname: String;
        var var34: Null<Float>;
        var var36: Null<Float>;
        var spr2: h2d.Object<Dynamic>;
        var spr: HSprite;
        var sprPivot: SpritePivot;
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        var width2: Int = this.width;
        for (i in 0...width2) {
            leftEdge = i == 0;
            rightEdge = i == this.width - 1;
            tname = "unstablePlatformAlt";
            if (leftEdge && rightEdge) {
                tname = tname + "Solo";
            } else {
                if (leftEdge) {
                    tname = tname + "_L";
                } else {
                    if (rightEdge) {
                        tname = tname + "_R";
                    }
                }
            }
            var34 = 0.5;
            var36 = 0.0;
            spr2 = this.spr;
            if (var36 == null) {
                var36 = 0.0;
            }
            if (var34 == null) {
                var34 = 0.0;
            }
            spr = new HSprite(Assets.gameElements, tname, 0, null);
            if (spr2 != null) {
                spr2.addChild(spr);
            }
            sprPivot = spr.pivot;
            sprPivot.centerFactorX = cast(var34, Float);
            sprPivot.centerFactorY = cast(var36, Float);
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
            if (null != null) {
                spr.smooth = null;
            }
            spr.posChanged = true;
            spr.x = i * 24;
        }
        this.sprOffsetY = 0.0;
    }

    public function openGfx(): Void {
        this._level.fx.breakGround(this.cx, this.cy, this.width, 1);
        this.visible = false;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/crystal_trap_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function closeGfx(): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var var40: (Void -> Float);
        var var42: ((Float) -> Void);
        this.sprOffsetY = (8 + Std.random(17)) * (Std.random(2) * 2 - 1);
        var tw2: Tweenie = this.tw;
        var var8: (Void -> Dynamic) = () -> this.sprOffsetY;
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
        var11 = var10;
        var _tween: Tween = tw2.create_(var9, var11, null, 0.0, TType.TElasticEnd, 300.0);
        var tw3: Tweenie = this.tw;
        var var39: (Void -> Dynamic) = () -> this.spr.alpha;
        if (var39 == null) {
            var40 = null;
        } else {
            var40 = () -> cast(var39(), Float);
        }
        var var41: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
        var42 = var41;
        _tween = Tweenie.inlineL357(tw3, var40, var42, cast 0, 1.0, 200.0);
        this.visible = true;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/crystal_trap_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public override function init(): Void {
        super.init();
        this.setCollisionState(true);
    }

    public function setCollisionState(closed: Bool): Void {
        var cx: Int;
        var var8: LevelMap;
        var c: Int;
        var var11: LevelMap;
        var collisions2: Array<Int>;
        var var38: Int;
        var leftEdge: Bool;
        var rightEdge: Bool;
        var var48: LevelMap;
        var var55: LevelMap;
        var var62: LevelMap;
        var var71: LevelMap;
        var var80: LevelMap;
        var var87: LevelMap;
        var var96: LevelMap;
        var var107: LevelMap;
        var var115: LevelMap;
        var var126: LevelMap;
        var var137: LevelMap;
        var var146: LevelMap;
        var var157: LevelMap;
        var var168: LevelMap;
        var var177: LevelMap;
        var var188: LevelMap;
        var var199: LevelMap;
        var var208: LevelMap;
        var width2: Int = this.width;
        for (i in 0...width2) {
            cx = this.cx + i;
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            c = var8.collisions[cx + this.cy * var8.wid];
            c = c | 4;
            c = c | 32;
            c = c | 8;
            c = (closed ? c | 2 : c & -3);
            c = (closed ? c | 1 : c & -2);
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            collisions2 = var11.collisions;
            var38 = cx + this.cy * var11.wid;
            collisions2[var38] = c;
            leftEdge = i == 0;
            rightEdge = i == this.width - 1;
            if (!leftEdge && !rightEdge) {
                continue;
            }
            if (leftEdge) {
                if (this._level == null) {
                    var48 = null;
                } else {
                    var48 = this._level.map;
                }
                var48.addSpot(15, cx - 1, this.cy);
                if (closed) {
                    if (this._level == null) {
                        var55 = null;
                    } else {
                        var55 = this._level.map;
                    }
                    var55.removeSpot(21, cx - 1, this.cy);
                } else {
                    if (this._level == null) {
                        var62 = null;
                    } else {
                        var62 = this._level.map;
                    }
                    var62.addSpot(21, cx - 1, this.cy);
                }
            }
            if (rightEdge) {
                if (this._level == null) {
                    var71 = null;
                } else {
                    var71 = this._level.map;
                }
                var71.addSpot(14, cx + 1, this.cy);
                if (closed) {
                    if (this._level == null) {
                        var80 = null;
                    } else {
                        var80 = this._level.map;
                    }
                    var80.removeSpot(21, cx + 1, this.cy);
                } else {
                    if (this._level == null) {
                        var87 = null;
                    } else {
                        var87 = this._level.map;
                    }
                    var87.addSpot(21, cx + 1, this.cy);
                }
            }
            if (leftEdge) {
                if (this._level == null) {
                    var96 = null;
                } else {
                    var96 = this._level.map;
                }
                var96.addSpot(15, cx - 1, this.cy + 1);
                if (closed) {
                    if (this._level == null) {
                        var107 = null;
                    } else {
                        var107 = this._level.map;
                    }
                    var107.removeSpot(21, cx - 1, this.cy + 1);
                } else {
                    if (this._level == null) {
                        var115 = null;
                    } else {
                        var115 = this._level.map;
                    }
                    var115.addSpot(21, cx - 1, this.cy + 1);
                }
            }
            if (rightEdge) {
                if (this._level == null) {
                    var126 = null;
                } else {
                    var126 = this._level.map;
                }
                var126.addSpot(14, cx + 1, this.cy + 1);
                if (closed) {
                    if (this._level == null) {
                        var137 = null;
                    } else {
                        var137 = this._level.map;
                    }
                    var137.removeSpot(21, cx + 1, this.cy + 1);
                } else {
                    if (this._level == null) {
                        var146 = null;
                    } else {
                        var146 = this._level.map;
                    }
                    var146.addSpot(21, cx + 1, this.cy + 1);
                }
            }
            if (leftEdge) {
                if (this._level == null) {
                    var157 = null;
                } else {
                    var157 = this._level.map;
                }
                var157.addSpot(15, cx - 1, this.cy + 2);
                if (closed) {
                    if (this._level == null) {
                        var168 = null;
                    } else {
                        var168 = this._level.map;
                    }
                    var168.removeSpot(21, cx - 1, this.cy + 2);
                } else {
                    if (this._level == null) {
                        var177 = null;
                    } else {
                        var177 = this._level.map;
                    }
                    var177.addSpot(21, cx - 1, this.cy + 2);
                }
            }
            if (rightEdge) {
                if (this._level == null) {
                    var188 = null;
                } else {
                    var188 = this._level.map;
                }
                var188.addSpot(14, cx + 1, this.cy + 2);
                if (closed) {
                    if (this._level == null) {
                        var199 = null;
                    } else {
                        var199 = this._level.map;
                    }
                    var199.removeSpot(21, cx + 1, this.cy + 2);
                } else {
                    if (this._level == null) {
                        var208 = null;
                    } else {
                        var208 = this._level.map;
                    }
                    var208.addSpot(21, cx + 1, this.cy + 2);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, subIndex);
        if (k == "pfOpen") {
            this.openGfx();
            this.setCollisionState(false);
            var cd2: tool.Cooldown = this.cd;
            var var21: Float = Math.ffloor(this.openedDurationS * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(933232640);
            if (get2 == null || var21 >= get2.frames || !false) {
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
                        cdInst = new tool.Cooldown.CdInst(933232640, var21);
                        cd2.fastCheck.set(933232640, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (k == "pfClose") {
            this.close();
        }
    }

    public function open(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.ready) {
            return;
        }
        this.ready = false;
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(this.beforeOpenS * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(935329792);
        if (get2 == null || var19 >= get2.frames || !false) {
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
                    cdInst = new tool.Cooldown.CdInst(935329792, var19);
                    cd2.fastCheck.set(935329792, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function close(): Void {
        if (this.ready) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(935329792);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.closeGfx();
        this.setCollisionState(true);
        this.ready = true;
    }

    public override function postUpdate(): Void {
        var var24: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= 24.0 + this.sprOffsetY;
        if (this.cd.fastCheck.exists(935329792)) {
            var beforeOpenS2: Float = this.beforeOpenS;
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(935329792);
            if (get2 == null) {
                var24 = 0.0;
            } else {
                var24 = get2.frames;
            }
            var q: Float = (beforeOpenS2 - var24 / this.cd.baseFps) / this.beforeOpenS;
            var spr3: HSprite = this.spr;
            var var41: Float = spr3.y + Std.random(Std.int(q * 3.0) + 1) * (Std.random(2) * 2 - 1);
            spr3.posChanged = true;
            spr3.y = var41;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.ready && this.unstable && pr.Game.ME.hero.cx >= this.cx && pr.Game.ME.hero.cx < this.cx + this.width && pr.Game.ME.hero.yr >= 0.6) {
            this.open();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.UnstableGround.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.UnstableGround.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var beforeOpenS2: Float = this.beforeOpenS;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), beforeOpenS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, beforeOpenS2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var openedDurationS2: Float = this.openedDurationS;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), openedDurationS2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, openedDurationS2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var59: Int = (this.ready ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out4.b);
        var pos2: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos2 + 1;
        b2[pos2] = var59;
        var width2: Int = this.width;
        if (width2 >= 0 && width2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out5.b);
            var pos3: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos3 + 1;
            b3[pos3] = width2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out6.b);
            var pos4: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos4 + 1;
            b4[pos4] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), width2);
            @:privateAccess out7.pos += 4;
        }
        var var99: Int = (this.unstable ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out8.b);
        var pos5: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos5 + 1;
        b5[pos5] = var99;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("beforeOpenS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("openedDurationS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ready");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("width");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("unstable");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.UnstableGround.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.beforeOpenS = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.openedDurationS = float2;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.ready = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var25: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var27: Int = input3.get(inPos3);
        if (var27 == 128) {
            var27 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.width = var27;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.unstable = input4.get(inPos4) != 0;
    }
}
