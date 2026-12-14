// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class ScoringLimit extends en.Interactive {
    public static var __eclids: Array<Int> = [63100, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ScoringLimit);

    public var cWid: Int;
    public var cHei: Int;
    public var arSpr: Array<HSprite>;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        var var10: LevelMap;
        var var20: Int;
        var cy2: Int;
        super(lvl, x, y);
        this.radius = 12.0;
        this.cHei = 1;
        this.cWid = 1;
        while (true) {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var20 = this.cx + this.cWid;
            cy2 = this.cy;
            if (var20 < 0 || var20 >= var10.wid || cy2 < 0 || cy2 >= var10.hei || var10.collisions[var20 + cy2 * var10.wid] & 1 != 0) {
                break;
            }
            this.cWid++;
        }
        this.hei = 24.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.arSpr = ([] : Array<HSprite>);
        var i: Int = 0;
        var cWid2: Int = this.cWid;
        while (i < cWid2) {
            i++;
            var sp: HSprite = new HSprite(Assets.common, "startDailyRun", 0, null);
            if (null != null) {
                null.addChild(sp);
            }
            var spPivot: SpritePivot = sp.pivot;
            spPivot.centerFactorX = 0.0;
            spPivot.centerFactorY = 0.0;
            spPivot.usingFactor = true;
            spPivot.isUndefined = false;
            if (null != null) {
                sp.smooth = null;
            }
            sp.blendMode = h2d.BlendMode.Add;
            this._level.scroller.addChildAt(sp, this.curLayer);
            this.arSpr.push(sp);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.arSpr) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function postUpdate(): Void {
        var var8: HSprite;
        var var11: Float;
        var ftime2: Float;
        var var15: Float;
        var var31: Float;
        super.postUpdate();
        var arSprLength: Int = this.arSpr.length;
        for (i in 0...arSprLength) {
            var8 = this.arSpr[i];
            var11 = (this.cx + i) * 24;
            ftime2 = pr.Game.ME.ftime;
            var15 = this.cy * 24;
            var31 = Math.cos((Std.int(ftime2) + i * 10) / 20.0);
            var8.posChanged = true;
            var8.x = var11;
            var8.posChanged = true;
            var8.y = var15 + var31 * 5.0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ScoringLimit.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ScoringLimit.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var cWid2: Int = this.cWid;
        if (cWid2 >= 0 && cWid2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cWid2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cWid2);
            @:privateAccess out4.pos += 4;
        }
        var cHei2: Int = this.cHei;
        if (cHei2 >= 0 && cHei2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = cHei2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), cHei2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cWid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ScoringLimit.__clid);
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
        this.cWid = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var18: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var20: Int = input3.get(inPos3);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cHei = var20;
    }
}
