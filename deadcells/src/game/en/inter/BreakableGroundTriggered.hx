// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import light.Visibility.Wall;

class BreakableGroundTriggered extends en.Interactive {
    public static var __eclids: Array<Int> = [2079, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BreakableGroundTriggered);

    public var cwid: Int;
    public var chei: Int;
    public var root: h2d.Object<Dynamic>;
    public var blocks: Array<HSprite>;
    public var lightSegment: Wall;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int) {
        var var18: Int;
        var lvlMap: LevelMap;
        var wid2: Int;
        var cdat: Int;
        var lvlMap2: LevelMap;
        var collisions2: Array<Int>;
        var wid3: Int;
        var var53: Int;
        super(lvl, x, y);
        this.cwid = w;
        this.chei = h;
        super.set_team(this._level.teamHero);
        super.setPosCase(x, y, 0.0, 0.0);
        super.disableAllPhysics();
        this.onScreenPadding = Std.int(Math.max(w, h) * 24.0);
        var var9: Int = y + h;
        for (cy in y...var9) {
            var18 = x + w;
            for (cx in x...var18) {
                lvlMap = lvl.map;
                wid2 = lvlMap.wid;
                cdat = lvlMap.collisions[cx + cy * lvlMap.wid];
                cdat = cdat | 1 | 128 | 2;
                lvlMap2 = lvl.map;
                collisions2 = lvlMap2.collisions;
                wid3 = lvlMap2.wid;
                collisions2[cx + cy * lvlMap2.wid] = cdat;
            }
        }
        var var50: Int = x + w;
        for (cx1 in x...var50) {
            var53 = y + h + 3;
            for (cy in y + h...var53) {
                lvl.map.addSpot(21, cx1, cy);
            }
        }
    }

    public override function initGfx(): Void {
        var cwid2: Int;
        var upper: Bool;
        var var30: Int;
        var lower: Bool;
        var root3: h2d.Object<Dynamic>;
        var b: HSprite;
        var bPivot: SpritePivot;
        var blocks2: Array<HSprite>;
        var length2: Int;
        var var44: Null<Float>;
        var var45: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var var123: Null<Float>;
        var var125: Null<Float>;
        var e1: HSprite;
        var e1Pivot: SpritePivot;
        super.initGfx();
        this.root = new h2d.Object<Dynamic>(null);
        var var47: Int = this.cwid * this.chei;
        var var6: Array<HSprite> = ([] : Array<HSprite>);
        if (var47 > 0) {
            var6[var47 - 1] = cast null;
        }
        this.blocks = var6;
        this._level.scroller.addChildAt(this.root, Const.DP_FOREGROUND_BG);
        var root2: h2d.Object<Dynamic> = this.root;
        root2.posChanged = true;
        root2.x = this.cx * 24;
        root2.posChanged = true;
        root2.y = this.cy * 24;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        var midY: Int = (this.cy + (this.chei >> 1)) * 24;
        this.lightSegment.setValues(this.cx * 24 + 0.1, midY, (this.cx + this.cwid) * 24 - 0.1, midY);
        var chei2: Int = this.chei;
        for (y in 0...chei2) {
            cwid2 = this.cwid;
            for (x in 0...cwid2) {
                upper = y == 0;
                var30 = this.chei;
                var30 = this.chei - 1;
                lower = y == var30;
                root3 = this.root;
                b = new HSprite(this._level.slib, "dirt", 0, null);
                if (root3 != null) {
                    root3.addChild(b);
                }
                bPivot = b.pivot;
                bPivot.centerFactorX = 0.0;
                bPivot.centerFactorY = 0.0;
                bPivot.usingFactor = true;
                bPivot.isUndefined = false;
                if (null != null) {
                    b.smooth = null;
                }
                b.posChanged = true;
                b.x = x * 24;
                b.posChanged = true;
                b.y = y * 24;
                b.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(b, "MainFrontWalls");
                blocks2 = cast this.blocks;
                var30 = y * this.cwid + x;
                length2 = blocks2.length;
                blocks2[var30] = b;
                if (upper) {
                    var44 = 0.0;
                    var45 = 1.0;
                    if (var45 == null) {
                        var45 = 0.0;
                    }
                    if (var44 == null) {
                        var44 = 0.0;
                    }
                    e = new HSprite(this._level.slib, "ground", 0, null);
                    if (b != null) {
                        b.addChild(e);
                    }
                    ePivot = e.pivot;
                    ePivot.centerFactorX = cast(var44, Float);
                    ePivot.centerFactorY = cast(var45, Float);
                    ePivot.usingFactor = true;
                    ePivot.isUndefined = false;
                    if (null != null) {
                        e.smooth = null;
                    }
                    e.blendMode = h2d.BlendMode.None;
                    this._level.lDisp.applyLayerConf(e, "MainFrontWalls");
                }
                if (lower) {
                    var123 = 0.0;
                    var125 = -1.0;
                    if (var125 == null) {
                        var125 = 0.0;
                    }
                    if (var123 == null) {
                        var123 = 0.0;
                    }
                    e1 = new HSprite(this._level.slib, "ceiling", 0, null);
                    if (b != null) {
                        b.addChild(e1);
                    }
                    e1Pivot = e1.pivot;
                    e1Pivot.centerFactorX = cast(var123, Float);
                    e1Pivot.centerFactorY = cast(var125, Float);
                    e1Pivot.usingFactor = true;
                    e1Pivot.isUndefined = false;
                    if (null != null) {
                        e1.smooth = null;
                    }
                    e1.blendMode = h2d.BlendMode.None;
                    this._level.lDisp.applyLayerConf(e1, "MainFrontWalls");
                }
            }
        }
    }

    public override function onDie(): Void {
        var var31: Int;
        var map2: LevelMap;
        var wid2: Int;
        var cdat: Int;
        var cdat1: Int;
        var map3: LevelMap;
        var collisions2: Array<Int>;
        var wid3: Int;
        var e: en.GroundPart;
        var var60: Int;
        super.onDie();
        this.visible = false;
        var var30: Int = this.cy + this.chei;
        for (cy in this.cy...var30) {
            var31 = this.cx + this.cwid;
            for (cx in this.cx...var31) {
                map2 = this._level.map;
                wid2 = map2.wid;
                cdat = map2.collisions[cx + cy * map2.wid];
                cdat1 = cdat & -2 & -129 & -3;
                cdat = cdat1;
                map3 = this._level.map;
                collisions2 = map3.collisions;
                wid3 = map3.wid;
                collisions2[cx + cy * map3.wid] = cdat1;
                e = new en.GroundPart(this._level, cx, cy, null, false, false);
                e.init();
            }
        }
        var var52: Int = this.cx + this.cwid;
        for (cx1 in this.cx...var52) {
            var60 = this.cy + this.chei + 3;
            for (cy in this.cy + this.chei...var60) {
                this._level.map.removeSpot(21, cx1, cy);
            }
        }
        this._level.fx.breakGroundLight(this.cx, this.cy, this.cwid, this.chei);
        this._level.needReparsePlatforms(null);
        this._level.scroller.lightVisibility.releaseDynamicWall(this.lightSegment);
        this._level.game.hud.minimap.invalidateMinimap();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.root.set_visible(!this.isOutOfGame && this.visible);
    }

    public override function disposeGfx(): Void {
        var root2: h2d.Object<Dynamic> = this.root;
        if (root2 != null && root2.parent != null) {
            root2.parent.removeChild(root2);
        }
        super.disposeGfx();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableGroundTriggered.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BreakableGroundTriggered.__clid;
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
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BreakableGroundTriggered.__clid);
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
