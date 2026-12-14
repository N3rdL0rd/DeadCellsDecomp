// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class FlipPF extends en.LevelTrap {
    public static var __eclids: Array<Int> = [62377, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.FlipPF);

    public var xLeft: Int;
    public var xRight: Int;
    public var closed: Bool;

    public function new(level_: pr.Level, cx: Int, cy: Int, width: Int) {
        var var12: LevelMap;
        var var27: LevelMap;
        var var33: LevelMap;
        var var38: LevelMap;
        var var44: LevelMap;
        var var49: LevelMap;
        var var58: LevelMap;
        var var62: LevelMap;
        this.xLeft = cx;
        this.xRight = cx + width - 1;
        var posX: Int = cx + Std.int(width / 2);
        super(level_, posX, cy);
        this.xr = (width % 2 == 0 ? 0.0 : 0.5);
        this.yr = 0.5;
        this.closed = true;
        if (this._level == null) {
            var12 = null;
        } else {
            var12 = this._level.map;
        }
        var12.removeSpot(14, this.xLeft, cy);
        if (this._level == null) {
            var27 = null;
        } else {
            var27 = this._level.map;
        }
        var27.removeSpot(15, this.xRight, cy);
        var spY: Int = cy + 1;
        if (this._level == null) {
            var33 = null;
        } else {
            var33 = this._level.map;
        }
        var33.removeSpot(14, this.xLeft, spY);
        if (this._level == null) {
            var38 = null;
        } else {
            var38 = this._level.map;
        }
        var38.removeSpot(15, this.xRight, spY);
        spY = cy + 2;
        if (this._level == null) {
            var44 = null;
        } else {
            var44 = this._level.map;
        }
        var44.removeSpot(14, this.xLeft, spY);
        if (this._level == null) {
            var49 = null;
        } else {
            var49 = this._level.map;
        }
        var49.removeSpot(15, this.xRight, spY);
        var var56: Int = this.xRight + 1;
        for (x in this.xLeft...var56) {
            if (this._level == null) {
                var58 = null;
            } else {
                var58 = this._level.map;
            }
            var58.addSpot(25, x, cy - 1);
            if (this._level == null) {
                var62 = null;
            } else {
                var62 = this._level.map;
            }
            var62.addSpot(25, x, cy);
        }
        this.setCollisionState(true);
    }

    public function get_width(): Int {
        return this.xRight - this.xLeft + 1;
    }

    public override function init(): Void {
        super.init();
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero != null && hero.heroSignals != null) {
            hero.heroSignals.landSignal.add(this.onHeroLand, null, null, null);
        }
        pr.Game.ME.gameSignals.heroInitDone.add(this.onHeroInitDone, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero != null) {
            hero.heroSignals.landSignal.remove(this.onHeroLand);
        }
        pr.Game.ME.gameSignals.heroInitDone.remove(this.onHeroInitDone);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "unstablePlatformPurple", 0.5, 0.5, null, null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "closePF") {
            this.close();
        } else {
            if (k == "openPF") {
                this.open();
            }
        }
    }

    public function onHeroInitDone(hero: en.Hero): Void {
        hero.heroSignals.landSignal.add(this.onHeroLand, null, null, null);
    }

    public function onHeroLand(height: Float): Void {
        var var28: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var hero: en.Hero = pr.Game.ME.hero;
        if (this.closed && hero != null && hero.cx >= this.xLeft && this.xRight >= hero.cx && hero.cy == this.cy - 1) {
            var cd2: tool.Cooldown = this.cd;
            if (!cd2.fastCheck.exists(794820608)) {
                var28 = Math.ffloor(10.0 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(794820608);
                if (get2 == null || var28 >= get2.frames || !false) {
                    if (var28 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var28;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(794820608, var28);
                            cd2.fastCheck.set(794820608, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
    }

    public function open(): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        this.closed = false;
        this.setCollisionState(false);
        var tw2: Tweenie = this.tw;
        var var5: (Void -> Dynamic) = () -> this.spr.rotation;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Spr: HSprite = this.spr;
        arg0Spr.posChanged = true;
        arg0Spr.rotation = cast(_setV, Float);
    };
        var8 = var7;
        var _tween: Tween = tw2.create_(var6, var8, null, this.spr.rotation + Math.PI, TType.TElasticStart, 900.0);
        var cd2: tool.Cooldown = this.cd;
        var var42: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(937426944);
        if (get2 == null || var42 >= get2.frames || !false) {
            if (var42 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var42;
                } else {
                    cdInst = new tool.Cooldown.CdInst(937426944, var42);
                    cd2.fastCheck.set(937426944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_rotatingPlatform.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function close(): Void {
        this.closed = true;
        this.setCollisionState(true);
    }

    public function setCollisionState(closed: Bool): Void {
        var var7: LevelMap;
        var c: Int;
        var c1: Int;
        var var10: LevelMap;
        var var47: LevelMap;
        var var68: Bool;
        var var70: LevelMap;
        var var78: LevelMap;
        var var90: LevelMap;
        var var102: LevelMap;
        var var15: LevelMap;
        var var135: LevelMap;
        var var147: LevelMap;
        var var159: LevelMap;
        var var167: LevelMap;
        var var175: LevelMap;
        var var185: LevelMap;
        var var195: LevelMap;
        var var205: LevelMap;
        var width: Int = this.get_width();
        for (x in 0...width) {
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            c = var7.collisions[this.xLeft + x + this.cy * var7.wid];
            c1 = (!closed ? c | 4 : c & -5);
            c1 = c1 | 32;
            c1 = c1 & -9;
            c1 = (closed ? c1 | 2 : c1 & -3);
            if (closed) {
                c1 = c1 | 1;
                c = c1;
            } else {
                c1 = c1 & -2;
                c = c1;
            }
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var10.collisions[this.xLeft + x + this.cy * var10.wid] = c;
        }
        if (closed) {
            if (this._level == null) {
                var47 = null;
            } else {
                var47 = this._level.map;
            }
            var var51: Int = this.xLeft - 1;
            var cy2: Int = this.cy;
            if (var51 >= 0 && var51 < var47.wid && cy2 >= 0 && cy2 < var47.hei) {
                var68 = var47.collisions[var51 + cy2 * var47.wid] & 1 != 0;
            } else {
                var68 = true;
            }
            if (!var68) {
                if (this._level == null) {
                    var70 = null;
                } else {
                    var70 = this._level.map;
                }
                var70.addSpot(15, this.xLeft - 1, this.cy);
                if (this._level == null) {
                    var78 = null;
                } else {
                    var78 = this._level.map;
                }
                var78.addSpot(15, this.xLeft - 1, this.cy + 1);
                if (this._level == null) {
                    var90 = null;
                } else {
                    var90 = this._level.map;
                }
                var90.addSpot(15, this.xLeft - 1, this.cy + 2);
            }
            if (this._level == null) {
                var102 = null;
            } else {
                var102 = this._level.map;
            }
            var var106: Int = this.xRight + 1;
            var cy3: Int = this.cy;
            if (!(var106 < 0 || var106 >= var102.wid || cy3 < 0 || cy3 >= var102.hei || var102.collisions[var106 + cy3 * var102.wid] & 1 != 0)) {
                if (this._level == null) {
                    var15 = null;
                } else {
                    var15 = this._level.map;
                }
                var15.addSpot(14, this.xRight + 1, this.cy);
                if (this._level == null) {
                    var135 = null;
                } else {
                    var135 = this._level.map;
                }
                var135.addSpot(14, this.xRight + 1, this.cy + 1);
                if (this._level == null) {
                    var147 = null;
                } else {
                    var147 = this._level.map;
                }
                var147.addSpot(14, this.xRight + 1, this.cy + 2);
            }
        } else {
            if (this._level == null) {
                var159 = null;
            } else {
                var159 = this._level.map;
            }
            var159.removeSpot(14, this.xLeft - 1, this.cy);
            if (this._level == null) {
                var167 = null;
            } else {
                var167 = this._level.map;
            }
            var167.removeSpot(15, this.xRight + 1, this.cy);
            if (this._level == null) {
                var175 = null;
            } else {
                var175 = this._level.map;
            }
            var175.removeSpot(14, this.xLeft - 1, this.cy + 1);
            if (this._level == null) {
                var185 = null;
            } else {
                var185 = this._level.map;
            }
            var185.removeSpot(15, this.xRight + 1, this.cy + 1);
            if (this._level == null) {
                var195 = null;
            } else {
                var195 = this._level.map;
            }
            var195.removeSpot(14, this.xLeft - 1, this.cy + 2);
            if (this._level == null) {
                var205 = null;
            } else {
                var205 = this._level.map;
            }
            var205.removeSpot(15, this.xRight + 1, this.cy + 2);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.FlipPF.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.FlipPF.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var xLeft2: Int = this.xLeft;
        if (xLeft2 >= 0 && xLeft2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = xLeft2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), xLeft2);
            @:privateAccess out4.pos += 4;
        }
        var xRight2: Int = this.xRight;
        if (xRight2 >= 0 && xRight2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = xRight2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), xRight2);
            @:privateAccess out7.pos += 4;
        }
        var var66: Int = (this.closed ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var66;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("xLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("xRight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("closed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.FlipPF.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.xLeft = var10;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var21: Int = input3.get(inPos3);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.xRight = var21;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.closed = input4.get(inPos4) != 0;
    }
}
