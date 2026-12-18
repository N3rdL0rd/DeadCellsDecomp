// This file has been completely decompiled.
package en.mob;
class CastleFly extends en.mob.Fly {
    public static function preloadGfx(): Void {
        en.mob.Fly.preloadGfx();
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.CastleFly);
    public var master: en.mob.Screamer;

    public function new(lvl: pr.Level, x: Int, y: Int, master: en.mob.Screamer) {
        super(lvl, x, y, Std.int((master.brutalityTier + master.survivalTier + master.tacticTier) / 3.0), Std.int((master.brutalityTier + master.survivalTier + master.tacticTier) / 3.0));
        this.master = master;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, master: en.mob.Screamer): en.mob.CastleFly {
        var e: en.mob.CastleFly = new en.mob.CastleFly(lvl, x, y, master);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [9867, 12691, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function behaviourAi(): Void {
        var var11: Bool;
        var var25: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.master != null) {
            var cd2: tool.Cooldown = this.cd;
            var var21: Float = (1.5 + Math.random() * 0.5) * this.cd.baseFps;
            if (cd2.fastCheck.exists(643825664)) {
                var11 = true;
            } else {
                var25 = Math.ffloor(var21 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(643825664);
                if (get2 != null && var25 < get2.frames && false) {
                } else {
                    if (var25 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var25;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(643825664, var25);
                            cd2.fastCheck.set(643825664, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
        } else {
            var11 = false;
        }
        if (var11) {
            var master2: en.mob.Screamer = this.master;
            this.attach = new tool.FPoint((master2.cx + master2.xr) * 24.0, (master2.cy + master2.yr) * 24.0 - master2.hei * 0.5);
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(645922816);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
        super.behaviourAi();
    }

    public override function fixedUpdate(): Void {
        var var8: Bool;
        if (this.master != null) {
            var master2: en.mob.Screamer = this.master;
            var8 = !(master2.life > 0 && !master2.destroyed);
        } else {
            var8 = false;
        }
        if (var8) {
            this.master = null;
        }
        super.fixedUpdate();
    }

    public override function getCLID(): Int {
        return en.mob.CastleFly.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.master);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("master");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.Screamer"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.CastleFly.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.master = (cast __ctx.getRef(en.mob.Screamer, en.mob.Screamer.__clid) : en.mob.Screamer);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.CastleFly.__eclids;
    }
}
