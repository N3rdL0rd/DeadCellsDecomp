// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class BreakableOneWay extends en.Interactive {
    public static var __eclids: Array<Int> = [22099, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BreakableOneWay);

    public var cwid: Int;
    public var chei: Int;
    public var cornerSprite: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, jumpThroughIt: Bool) {
        var var19: Int;
        var lvlMap: LevelMap;
        var wid2: Int;
        var cdat: Int;
        var lvlMap2: LevelMap;
        var collisions2: Array<Int>;
        var wid3: Int;
        super(lvl, x, y);
        this.cwid = w;
        this.chei = h;
        super.set_team(this._level.teamHero);
        super.setPosCase(x, y, 0.5, cast 1);
        super.disableAllPhysics();
        this.onScreenPadding = Std.int(Math.max(w, h) * 24.0);
        var var10: Int = y + h;
        for (cy in y...var10) {
            var19 = x + w;
            for (cx in x...var19) {
                lvlMap = lvl.map;
                wid2 = lvlMap.wid;
                cdat = lvlMap.collisions[cx + cy * lvlMap.wid];
                cdat = cdat | 1;
                cdat = cdat | 128;
                cdat = cdat | 2;
                cdat = (jumpThroughIt ? cdat | 8 : cdat & -9);
                cdat = cdat & -5;
                lvlMap2 = lvl.map;
                collisions2 = lvlMap2.collisions;
                wid3 = lvlMap2.wid;
                collisions2[cx + cy * lvlMap2.wid] = cdat;
            }
        }
    }

    public override function isInQuadTree(): Bool {
        return true;
    }

    public override function initGfx(): Void {
        var shader_: NormalMap;
        var shader_Scale__: h3d.Vector;
        var shader_1: NormalMap;
        var shader_1Scale__: h3d.Vector;
        super.initGfx();
        if (this._level.map.id == "Shipwreck") {
            this.chooseSprite(this.cx, this.cy);
            this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_BACK);
            this._level.scroller.under(this.spr);
            this._level.lDisp.applyLayerConf(this.spr, "MainProps");
            var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = this._level.lDisp.level.lDisp.getLayerConf("MainProps");
            if (cfg != null && cfg.lightType != 0) {
                shader_ = new NormalMap(this._level.lDisp.level.norm);
                (cast this.spr.addShader(shader_) : NormalMap);
                shader_Scale__ = shader_.scale__;
                shader_Scale__.x = (this.spr.scaleX < 0.0 ? -1.0 : 1.0);
                shader_Scale__.y = 1.0;
                shader_Scale__.z = 1.0;
                shader_Scale__.w = 1.0;
            }
            if (this.cornerSprite != null) {
                this._level.scroller.addChildAt(this.cornerSprite, Const.DP_ROOM_BACK);
                this._level.scroller.under(this.cornerSprite);
                this._level.lDisp.applyLayerConf(this.cornerSprite, "MainProps");
                cfg = this._level.lDisp.level.lDisp.getLayerConf("MainProps");
                if (cfg != null && cfg.lightType != 0) {
                    shader_1 = new NormalMap(this._level.lDisp.level.norm);
                    (cast this.cornerSprite.addShader(shader_1) : NormalMap);
                    shader_1Scale__ = shader_1.scale__;
                    shader_1Scale__.x = (this.cornerSprite.scaleX < 0.0 ? -1.0 : 1.0);
                    shader_1Scale__.y = 1.0;
                    shader_1Scale__.z = 1.0;
                    shader_1Scale__.w = 1.0;
                }
            }
        }
    }

    public function chooseSprite(cx: Int, cy: Int): Void {
        var var81: Bool;
        var var17: Bool;
        var var19: Bool;
        var var22: Bool;
        var map5: LevelMap;
        var var216: LibGroup;
        var map2: LevelMap = this._level.map;
        if (cx - 1 < 0 || cx - 1 >= map2.wid || cy < 0 || cy >= map2.hei || map2.collisions[cx - 1 + cy * map2.wid] & 225 == 1) {
            var map3: LevelMap = this._level.map;
            var var62: Int = cx - 1;
            if (var62 >= 0 && var62 < map3.wid && cy >= 0 && cy < map3.hei) {
                if (map3.collisions[var62 + cy * map3.wid] & 8 != 0) {
                    if (var62 >= 0 && var62 < map3.wid && cy + 1 >= 0 && cy + 1 < map3.hei) {
                        var81 = map3.collisions[var62 + (cy + 1) * map3.wid] & 1 != 0;
                    } else {
                        var81 = true;
                    }
                    if (var81) {
                        var17 = var62 >= 0 && var62 < map3.wid && cy - 1 >= 0 && cy - 1 < map3.hei && map3.collisions[var62 + (cy - 1) * map3.wid] & 512 != 0;
                    } else {
                        var17 = true;
                    }
                } else {
                    var17 = false;
                }
            } else {
                var17 = false;
            }
            var leftCorner: Bool = !var17;
        } else {
            var leftCorner1: Bool = false;
        }
        var map6: LevelMap = this._level.map;
        var var101: Int = cx + 1;
        if (var101 < 0 || var101 >= map6.wid || cy < 0 || cy >= map6.hei || map6.collisions[var101 + cy * map6.wid] & 225 == 1) {
            var map4: LevelMap = this._level.map;
            var var110: Int = cx + 1;
            if (cx + 1 >= 0 && cx + 1 < map4.wid && cy >= 0 && cy < map4.hei) {
                if (map4.collisions[var110 + cy * map4.wid] & 8 != 0) {
                    if (var110 < 0 || var110 >= map4.wid || cy + 1 < 0 || cy + 1 >= map4.hei || map4.collisions[var110 + (cy + 1) * map4.wid] & 1 != 0) {
                        var19 = var110 >= 0 && var110 < map4.wid && cy - 1 >= 0 && cy - 1 < map4.hei && map4.collisions[var110 + (cy - 1) * map4.wid] & 512 != 0;
                    } else {
                        var19 = true;
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
            var rightCorner: Bool = !var19;
        } else {
            var rightCorner1: Bool = false;
        }
        var isLadder: Bool = this._level.map.collisions[cx + (cy + 1) * this._level.map.wid] & 16 != 0;
        var t: String = "breakableWoodenPlatform";
        if (isLadder) {
            t = "ladderPlatform";
        } else {
            var map7: LevelMap = this._level.map;
            if (cx - 1 >= 0 && cx - 1 < map7.wid && cy >= 0 && cy < map7.hei) {
                var22 = map7.collisions[cx - 1 + cy * map7.wid] & 1 != 0;
            } else {
                var22 = true;
            }
            if (!var22) {
                t = t + "_left";
            } else {
                map5 = this._level.map;
                if (!(cx + 1 < 0 || cx + 1 >= map5.wid || cy < 0 || cy >= map5.hei || map5.collisions[cx + 1 + cy * map5.wid] & 1 != 0)) {
                    t = t + "_right";
                }
            }
        }
        var slib2: SpriteLib = this._level.slib;
        var slib3: SpriteLib = this._level.slib;
        if (t == null || 0 < 0 || !slib3.groups.exists(t) || (slib3.groups.get(t) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + t;
        }
        if (t == null) {
            var216 = slib3.currentGroup;
        } else {
            var216 = slib3.groups.get(t);
        }
        var var34: Null<Int> = (null == null ? Std.random : null)(var216.frames.length);
        var var36: Null<Float> = 0.5;
        var var37: Null<Float> = 1.0;
        if (var37 == null) {
            var37 = 0.0;
        }
        if (var36 == null) {
            var36 = 0.0;
        }
        if (var34 == null) {
            var34 = 0;
        }
        var hSprite: HSprite = new HSprite(slib2, t, var34, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var36, Float);
        pivot2.centerFactorY = cast(var37, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.spr = hSprite;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = (cx + 0.5) * 24.0;
        spr2.posChanged = true;
        spr2.y = (cy + 1.0) * 24.0;
    }

    public override function minimapTracking(): Void {
        var var7: User;
        var var11: Room;
        var var12: LevelMap;
        var var26: Room;
        var var28: LevelMap;
        super.minimapTracking();
        HUD.ME.minimap.stopTracking(this);
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.game.user;
        }
        if (var7.itemMeta.hasPermanentItem("BreakableGroundKey")) {
            if (this._level == null) {
                var11 = null;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                var11 = var12.getRoomAt(this.cx, this.cy);
            }
            if (var11 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    if (this._level == null) {
                        var28 = null;
                    } else {
                        var28 = this._level.map;
                    }
                    var26 = var28.getRoomAt(this.cx, this.cy);
                }
                if (var26.rType == "BreakableGroundGate") {
                    HUD.ME.minimap.track(this, 13421772, "minimapBreakableGround", null, null, null, null, null);
                }
            }
        }
    }

    public override function onDie(): Void {
        var var26: Int;
        var map2: LevelMap;
        var wid2: Int;
        var cdat: Int;
        var map3: LevelMap;
        var collisions2: Array<Int>;
        var wid3: Int;
        var var54: Int;
        super.onDie();
        this.visible = false;
        var nx: Int = 2;
        var ny: Int = 1;
        var var25: Int = this.cy + this.chei;
        for (cy in this.cy...var25) {
            var26 = this.cx + this.cwid;
            for (cx in this.cx...var26) {
                map2 = this._level.map;
                wid2 = map2.wid;
                cdat = map2.collisions[cx + cy * map2.wid];
                cdat = cdat & -2 & -129 & -3 & -9 | 4;
                map3 = this._level.map;
                collisions2 = map3.collisions;
                wid3 = map3.wid;
                collisions2[cx + cy * map3.wid] = cdat;
            }
        }
        var var46: Int = this.cx + this.cwid;
        for (cx1 in this.cx...var46) {
            var54 = this.cy + this.chei + 3;
            for (cy in this.cy + this.chei...var54) {
                this._level.map.removeSpot(21, cx1, cy);
            }
        }
        this._level.fx.breakWoodGround(this.cx, this.cy, this.cwid, this.chei);
        this._level.needReparsePlatforms(null);
        this._level.game.hud.minimap.invalidateMinimap();
    }

    public override function disposeGfx(): Void {
        if (this.cornerSprite != null) {
            var cornerSprite2: HSprite = this.cornerSprite;
            if (cornerSprite2 != null && cornerSprite2.parent != null) {
                cornerSprite2.parent.removeChild(cornerSprite2);
            }
        }
        super.disposeGfx();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.cornerSprite != null) {
            this.cornerSprite.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableOneWay.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BreakableOneWay.__clid;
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cwid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BreakableOneWay.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cwid = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var18: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var20: Int = input3.get(inPos3);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chei = var20;
    }
}
