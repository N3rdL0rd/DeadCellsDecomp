// This file has been completely decompiled.
package en;

import level.LevelMap;
import tool.Consume;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import shader.ColorMap;
class HeroDeadCorpse extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.HeroDeadCorpse);
    public static var __eclids: Array<Int> = [22705, 38538];

    public var cine: GameCinematic;
    public var speed: Float;
    public var from: en.Hero;
    public var cells: Int;
    public var consumeFx: Consume;

    public function new(c: GameCinematic, from: en.Hero) {
        var e: en.loot.Blueprint;
        var var8: Float;
        var e1: en.loot.GenericCell;
        super(from._level, from.cx, from.cy);
        var fromCells: Int = from.cells;
        this.cells = (fromCells < 30 ? fromCells : 30);
        this.cine = c;
        this.from = from;
        this.xr = from.xr;
        this.yr = from.yr;
        var var34: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var34) {
            this.onDirChange(var34);
        }
        this.dir = var34;
        this.baseWeight = 0.0;
        this.hasGravity = false;
        this.speed = 1.0;
        var i: Int = 0;
        for (k in from.blueprints) {
            e = new en.loot.Blueprint(this._level, this.cx, this.cy, k);
            e.init();
            var8 = -0.35 + 0.7 * i / (from.blueprints.length - 1) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            e.dx = var8;
            var8 = 0.5 + Math.random() * 0.09999999999999998;
            var8 = -var8;
            e.dy = var8;
            i++;
        }
        var cells2: Int = this.cells;
        var n: Int = (cells2 > 5 ? 5 : cells2);
        this.cells -= n;
        for (i in 0...n) {
            e1 = new en.loot.GenericCell(this._level, this.cx, this.cy, false, 0.5 + Math.random() * 0.5, null);
            e1.init();
            e1.dx = -0.4 + 0.8 * i / (n - 1) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            e1.dy = -(0.2 + Math.random() * 0.39999999999999997);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var inf: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; } = this.from.getSkinInfo();
        super.set_easeSpritePos(true);
        var animGroup: String = "lethalHit";
        var spriteLib: SpriteLib = Assets.getHeroLib(inf);
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(animGroup);
        super.initSprite(spriteLib, animGroup, 0.5, 0.5, Const.DP_FOREGROUND, true, null, normalTexture);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = this.from.spr.x;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.y = this.from.spr.y;
        var map: h3d.mat.Texture = Assets.getHeroColorMap(inf);
        if (map != null) {
            (cast this.spr.addShader(new ColorMap(map)) : ColorMap);
        }
        super.setGlowColor(-1118720, -65536, null, null);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function startLethalFall(): Void {
        this.spr.get_anim().play("lethalFall", null, null).loop(null);
        this.hasGravity = true;
        this.frict = 0.99;
        this.gravity *= 0.8;
        this.dx = this.dir * -0.75;
        this.dy = -0.5;
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown;
        var var9: Bool;
        var var29: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var45: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(1585446912)) {
            var r: Float = this.cd._getRatio(1585446912);
            if (r > 0.1) {
                cd2 = this.cd;
                if (cd2.fastCheck.exists(1591738368)) {
                    var9 = true;
                } else {
                    var29 = Math.ffloor(1.0 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1591738368);
                    if (get2 == null || var29 >= get2.frames || !false) {
                        if (var29 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var29;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1591738368, var29);
                                cd2.fastCheck.set(1591738368, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var9 = false;
                }
                var45 = !var9;
            } else {
                var45 = false;
            }
            if (var45) {
                this._level.fx.heroCorpseConsume(this.spr.x, this.spr.y, r, this.dir);
                this._level.fx.heroCorpseConsume(this.spr.x, this.spr.y, r, this.dir);
                this._level.fx.heroCorpseConsume(this.spr.x, this.spr.y, r, this.dir);
                this._level.fx.heroCorpseConsume(this.spr.x, this.spr.y, r, this.dir);
            }
        }
        if (this.consumeFx != null) {
            this.consumeFx.update(super.get_tmod());
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        this._level.viewport.stopTracking();
        this.cine.cm.signal("corpseStabilized");
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.consumeFx != null) {
            this.consumeFx.dispose();
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        this.dx = -this.dx * 0.3;
    }

    public override function fixedUpdate(): Void {
        var var13: Bool;
        var var11: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var68: Bool;
        var n: Int;
        var e: en.loot.GenericCell;
        var var33: LevelMap;
        var var93: LevelMap;
        var cx2: Int;
        var var97: Int;
        var var112: Bool;
        var yr2: Float;
        var var34: LevelMap;
        var var39: Bool;
        var var124: LevelMap;
        var var126: Int;
        var var127: Int;
        var spr2: HSprite;
        var spr3: HSprite;
        var anim: AnimManager;
        var var194: LevelMap;
        var var197: LevelMap;
        var cx3: Int;
        var var202: Int;
        var var219: Bool;
        var yr3: Float;
        var var222: LevelMap;
        var groundYr: Float;
        var var254: Bool;
        var var234: LevelMap;
        var var236: Int;
        var var237: Int;
        var var50: Bool;
        super.fixedUpdate();
        if (this.cine == null && !this.destroyed) {
            super.destroy();
            return;
        }
        if (this.cells > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var9: Float = (0.03 + Math.random() * 0.03) * this.cd.baseFps;
            if (cd2.fastCheck.exists(1593835520)) {
                var13 = true;
            } else {
                var11 = Math.ffloor(var9 * 1000.0);
                var11 /= 1000.0;
                get2 = cd2.fastCheck.get(1593835520);
                if (get2 == null || var11 >= get2.frames || !false) {
                    if (var11 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var11;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1593835520, var11);
                            cd2.fastCheck.set(1593835520, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var68 = !var13;
        } else {
            var68 = false;
        }
        if (var68) {
            var var72: Int = 3 + Std.random(3);
            var cells2: Int = this.cells;
            if (var72 < cells2) {
                n = var72;
            } else {
                n = cells2;
            }
            this.cells -= n;
            var i: Int = 0;
            while (i < n) {
                i++;
                e = new en.loot.GenericCell(this._level, this.cx, this.cy, false, 0.5 + Math.random() * 0.5, null);
                e.init();
                var11 = Math.random();
                var11 *= 0.19999999999999998;
                e.dx = (0.1 + var11) * (Std.random(2) * 2 - 1);
                var11 = Math.random();
                var11 *= 0.39999999999999997;
                e.dy = -(0.2 + var11);
            }
        }
        if (this.spr.groupName == "lethalFall") {
            if (this._level != null) {
                if (this._level == null) {
                    var33 = null;
                } else {
                    var33 = this._level.map;
                }
                if (var33 != null) {
                    if (this._level == null) {
                        var93 = null;
                    } else {
                        var93 = this._level.map;
                    }
                    cx2 = this.cx;
                    var97 = this.cy + 1;
                    if (cx2 >= 0 && cx2 < var93.wid && var97 >= 0 && var97 < var93.hei) {
                        var112 = var93.collisions[cx2 + var97 * var93.wid] & 1 != 0;
                    } else {
                        var112 = true;
                    }
                    if (var112) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var34 = null;
                        } else {
                            var34 = this._level.map;
                        }
                        var11 = var34.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var11 && this.dy == 0.0) {
                            var39 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var124 = null;
                                } else {
                                    var124 = this._level.map;
                                }
                                var126 = this.cx;
                                var127 = this.cy;
                                var39 = var126 >= 0 && var126 < var124.wid && var127 >= 0 && var127 < var124.hei && var124.collisions[var126 + var127 * var124.wid] & 512 != 0;
                            } else {
                                var39 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var124 = null;
                            } else {
                                var124 = this._level.map;
                            }
                            var126 = this.cx;
                            var127 = this.cy;
                            var39 = var126 >= 0 && var126 < var124.wid && var127 >= 0 && var127 < var124.hei && var124.collisions[var126 + var127 * var124.wid] & 512 != 0;
                        } else {
                            var39 = false;
                        }
                    }
                } else {
                    var39 = false;
                }
            } else {
                var39 = false;
            }
            if (var39) {
                this.frict = 0.92;
                this._level.viewport.shakeS(0.0, 1.0, 1.0);
                this.spr.get_anim().play("lethalSlam", null, null);
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.rotation = 0.0;
            } else {
                if (this.hasGravity) {
                    if (this.dir == -1 && this.spr.rotation < 1.2 || this.dir == 1 && this.spr.rotation > -1.2) {
                        spr3 = this.spr;
                        spr3.posChanged = true;
                        spr3.rotation -= 0.05 * this.dir;
                    }
                    if (this.speed > 0.25) {
                        this.speed -= 0.02;
                        anim = this.spr.get_anim();
                        if (!anim.destroyed && anim.stack.length > 0) {
                            anim.stack[anim.stack.length - 1].speed = this.speed;
                        }
                    }
                }
            }
            this._level.fx.tailLine(this, 12976128, 1.0, 1.0, null);
        }
        if (!this.cd.fastCheck.exists(264241152)) {
            if (this._level != null) {
                if (this._level == null) {
                    var194 = null;
                } else {
                    var194 = this._level.map;
                }
                if (var194 != null) {
                    if (this._level == null) {
                        var197 = null;
                    } else {
                        var197 = this._level.map;
                    }
                    cx3 = this.cx;
                    var202 = this.cy + 1;
                    if (cx3 >= 0 && cx3 < var197.wid && var202 >= 0 && var202 < var197.hei) {
                        var219 = var197.collisions[cx3 + var202 * var197.wid] & 1 != 0;
                    } else {
                        var219 = true;
                    }
                    if (var219) {
                        yr3 = this.yr;
                        if (this._level == null) {
                            var222 = null;
                        } else {
                            var222 = this._level.map;
                        }
                        groundYr = var222.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= groundYr && this.dy == 0.0) {
                            var254 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var234 = null;
                                } else {
                                    var234 = this._level.map;
                                }
                                var236 = this.cx;
                                var237 = this.cy;
                                var254 = var236 >= 0 && var236 < var234.wid && var237 >= 0 && var237 < var234.hei && var234.collisions[var236 + var237 * var234.wid] & 512 != 0;
                            } else {
                                var254 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var234 = null;
                            } else {
                                var234 = this._level.map;
                            }
                            var236 = this.cx;
                            var237 = this.cy;
                            var254 = var236 >= 0 && var236 < var234.wid && var237 >= 0 && var237 < var234.hei && var234.collisions[var236 + var237 * var234.wid] & 512 != 0;
                        } else {
                            var254 = false;
                        }
                    }
                } else {
                    var254 = false;
                }
            } else {
                var254 = false;
            }
        } else {
            var254 = false;
        }
        if (var254) {
            var var257: Float = this.dx + this.bdx;
            var50 = (var257 < 0.0 ? -var257 : var257) <= 0.03;
        } else {
            var50 = false;
        }
        if (var50) {
            super.cancelVelocities();
            this.cine.cm.signal("corpseStabilized");
        }
    }

    public function consume(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.destroyed) {
            return;
        }
        this.consumeFx = new Consume(this.spr, true);
        this.consumeFx.consume(tool.ConsumeDir.Left, 12, 0.8, 1.5);
        var cd2: tool.Cooldown = this.cd;
        var var26: Float = Math.ffloor(0.8 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1585446912);
        if (get2 == null || var26 >= get2.frames || !false) {
            if (var26 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var26;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1585446912, var26);
                    cd2.fastCheck.set(1585446912, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.disableAllPhysics();
        super.cancelVelocities();
    }

    public override function getCLID(): Int {
        return en.HeroDeadCorpse.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var speed2: Float = this.speed;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), speed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, speed2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        __ctx.addKnownRef(this.from);
        var cells2: Int = this.cells;
        if (cells2 >= 0 && cells2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = cells2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), cells2);
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("from");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.fieldsNames.push("cells");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.HeroDeadCorpse.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        this.from = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var17: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var19: Int = input2.get(inPos2);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cells = var19;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.HeroDeadCorpse.__eclids;
    }
}
