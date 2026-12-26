// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class Fogger extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Fogger {
        var e: en.mob.Fogger = new en.mob.Fogger(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [44092, 32068, 38538];
    public var da: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.da = 0.0;
        super(lvl, x, y, "Fogger", dmgTier, lifeTier);
        this.hei = 50.400000000000006;
        this.radius = 19.200000000000003;
        super.setAffectResist(48, 1.0);
        this.onScreenPadding = 550;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Fogger);

    public override function init(): Void {
        super.init();
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        var loop: Event = audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_fogger_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, 1.0, null);
        loop.holdWhile(this.isAlive, true, 0.25, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/fogger.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/fogger_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function behaviourAi(): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var range:Float = cast(this._infos.props.range, Float) * 24.0;
        var viewport:Viewport = this._level.viewport;
        var x:Float = (this.cx + this.xr) * 24.0;
        var y:Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var pad:Int = Std.int(range * 2.0);
        var inView:Bool;
        var dx:Float = x - viewport.x;
        if ((dx < 0.0 ? -dx : dx) <= ((viewport.wid >> 1) + pad : Float)) {
            var dy:Float = y - viewport.y;
            inView = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + pad : Float);
        } else {
            inView = false;
        }
        if (inView) {
            var smokeEmitInterval:Float = 0.2;
            var allowSmoke:Bool = true;
            if (allowSmoke && !this.cd._hasSetF(417333248, smokeEmitInterval * this.cd.baseFps, false)) {
                var fx2:Fx = this._level.fx;
                var smokeX:Float = (this.cx + this.xr) * 24.0;
                var smokeY:Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                fx2.foggerSmoke(smokeX, smokeY, cast(this._infos.props.range, Float) * 24.0, (this._level.map.id == "PrisonDepths" ? 4091509 : 5074065));
            }
        }
        var spr2:HSprite = this.spr;
        var sprScaleX:Float = this.spr.scaleX;
        spr2.posChanged = true;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        this.da = this.da + (0.0 - this.spr.rotation) * 0.1 * super.get_tmod();
        var curDa:Float = this.da;
        if ((curDa < 0.0 ? -curDa : curDa) >= 0.5) {
            var da2:Float = this.da;
            this.da = (da2 > 0 ? 1 : (da2 < 0 ? -1 : 0)) * 0.5;
        }
        var spr3:HSprite = this.spr;
        var rot:Float = this.spr.rotation + this.da * super.get_tmod();
        spr3.posChanged = true;
        spr3.rotation = (rot < -1.57 ? -1.57 : (rot > 1.57 ? 1.57 : rot));
        this.da *= Math.pow(0.9, super.get_tmod());
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.isUnconscious()) {
            if (this.affects[23].length <= 0) {
                if (!this.cd._hasSetF(2099249152, 0.1 * this.cd.baseFps, false)) {
                    this._level.fx.emitShield((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 5074065);
                }
                if (!this.cd._hasSetF(1463812096, 0.2 * this.cd.baseFps, false)) {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var propsRange: Null<Float>;
                    propsRange = this._infos.props.range;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var d2: Float;
                    d2 = cast(propsRange, Float) * cast(this._infos.props.range, Float);
                    for (e in this._team.members) {
                        if (e == this) {
                            continue;
                        }
                        var var39: Bool;
                        if (!super.isOpponent(e)) {
                            var var138: Float;
                            if (e == null) {
                                var138 = 99999.0;
                            } else {
                                var var145: Float;
                                var145 = this.cx + this.xr - (e.cx + e.xr);
                                var var158: Float;
                                var158 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                var138 = var145 * var145 + var158 * var158;
                            }
                            var39 = var138 >= d2;
                        } else {
                            var39 = true;
                        }
                        if (!var39 && Std.is(e, en.Mob)) {
                            var e1: en.Mob;
                            e1 = (cast e : en.Mob);
                            if (e1._infos == null) {
                                e1._infos = Data.mob.byId.get(e1.type);
                            }
                            if (!cast(e1._infos.props.cannotBeShield, Bool) && !e1.cd.fastCheck.exists(322961408)) {
                                e1.setAffectS(48, 0.3);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Fogger.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Fogger.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var da2: Float = this.da;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), da2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, da2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("da");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Fogger.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.da = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.da = float;
    }
}
