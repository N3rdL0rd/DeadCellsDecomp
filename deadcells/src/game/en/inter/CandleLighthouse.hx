// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import cine.EnterLighthouse;
import libs.heaps.slib.HSprite;
class CandleLighthouse extends en.Interactive {
    public static var __eclids: Array<Int> = [41079, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.CandleLighthouse);

    public var hasBeenActivated: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.hasBeenActivated = false;
        this.radius = 0.5;
        super(lvl, x, y);
        this.activationPriority = 100.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "candle_lighthouse", 0.5, 0.5, null, null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "fireStart") {
            new EnterLighthouse(pr.Game.ME.hero);
        }
    }

    public override function postUpdate(): Void {
        var var10: LevelMap;
        var var37: LevelMap;
        var cx2: Int;
        var var40: Int;
        var yr2: Float;
        var var14: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var67: LevelMap;
        var var69: Int;
        var var70: Int;
        var spr2: HSprite;
        var rotation2: Float;
        var var89: Float;
        super.postUpdate();
        this._level.fx.candleFire((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 10.0);
        if (this.hasBeenActivated) {
            if (this._level != null) {
                if (this._level == null) {
                    var10 = null;
                } else {
                    var10 = this._level.map;
                }
                if (var10 != null) {
                    if (this._level == null) {
                        var37 = null;
                    } else {
                        var37 = this._level.map;
                    }
                    cx2 = this.cx;
                    var40 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var37.wid || var40 < 0 || var40 >= var37.hei || var37.collisions[cx2 + var40 * var37.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var14 = null;
                        } else {
                            var14 = this._level.map;
                        }
                        groundYr = var14.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var67 = null;
                                } else {
                                    var67 = this._level.map;
                                }
                                var69 = this.cx;
                                var70 = this.cy;
                                var20 = var69 >= 0 && var69 < var67.wid && var70 >= 0 && var70 < var67.hei && var67.collisions[var69 + var70 * var67.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var67 = null;
                            } else {
                                var67 = this._level.map;
                            }
                            var69 = this.cx;
                            var70 = this.cy;
                            var20 = var69 >= 0 && var69 < var67.wid && var70 >= 0 && var70 < var67.hei && var67.collisions[var69 + var70 * var67.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
            if (!var20) {
                spr2 = this.spr;
                spr2.posChanged = true;
                rotation2 = spr2.rotation;
                var89 = this.spr.rotation + 0.1;
                spr2.rotation = rotation2 + var89;
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onTouch(e);
        if (Std.is(e, en.GroundPart) && !this.hasBeenActivated) {
            this.hasBeenActivated = true;
            super.bump(0.1, 0.0, null);
            Boot.ME.slowMo(1.0, 0.3, null, null);
            var cd2: tool.Cooldown = this.cd;
            var var31: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1149239296);
            if (get2 == null || var31 >= get2.frames || !false) {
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
                        cdInst = new tool.Cooldown.CdInst(1149239296, var31);
                        cd2.fastCheck.set(1149239296, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return super.canBeActivated(by);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CandleLighthouse.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.CandleLighthouse.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.hasBeenActivated ? 1 : 0);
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
        schema.fieldsNames.push("hasBeenActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.CandleLighthouse.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasBeenActivated = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.hasBeenActivated = input2.get(inPos2) != 0;
    }
}
