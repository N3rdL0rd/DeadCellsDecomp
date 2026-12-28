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
        super.postUpdate();
        this._level.fx.candleFire((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 10.0);
        if (this.hasBeenActivated) {
            var var20: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var var37: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var var40: Int = this.cy + 1;
                if (!(var37.hasColl(cx2, var40) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var67: LevelMap = (this._level == null ? null : this._level.map);
                        var var69: Int = this.cx;
                        var var70: Int = this.cy;
                        var20 = var69 >= 0 && var69 < var67.wid && var70 >= 0 && var70 < var67.hei && var67.collisions[var69 + var70 * var67.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                } else {
                    var20 = true;
                }
            } else {
                var20 = false;
            }
            if (!var20) {
                var spr2: HSprite;
                spr2 = this.spr;
                spr2.posChanged = true;
                var spriteReceiver: h2d.Object<Dynamic> = spr2;
                var rotation2: Float = spr2.rotation;
                spr2 = this.spr;
                var var89: Float = spr2.rotation + 0.1;
                spriteReceiver.rotation = rotation2 + var89;
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (Std.is(e, en.GroundPart) && !this.hasBeenActivated) {
            this.hasBeenActivated = true;
            super.bump(0.1, 0.0, null);
            Boot.ME.slowMo(1.0, 0.3, null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1149239296, 0.5 * this.cd.baseFps, false);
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
        this.hasBeenActivated = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
