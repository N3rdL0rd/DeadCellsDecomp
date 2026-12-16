// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
class PulleyAttachPoint extends en.inter.PressurePlate {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.PulleyAttachPoint);
    public static var __eclids: Array<Int> = [48567, 35861, 47977, 38538];

    public var linkedTrap: en.ltrap.Pulley;

    public function new(lvl: pr.Level, x: Int, y: Int, trap: en.ltrap.Pulley) {
        super(lvl, x, y);
        this.linkedTrap = trap;
        var lvlMap: LevelMap = lvl.map;
        var cdat: Int = lvlMap.collisions[this.cx + this.cy * lvlMap.wid];
        cdat = cdat & -2;
        cdat = cdat & -129;
        cdat = cdat & -9;
        cdat = cdat & -3;
        var lvlMap2: LevelMap = lvl.map;
        lvlMap2.collisions[x - 1 + y * lvlMap2.wid] = cdat;
        var lvlMap3: LevelMap = lvl.map;
        lvlMap3.collisions[x + 1 + y * lvlMap3.wid] = cdat;
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.fx.playAnimOld("pulleyDestroy", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 80.0, 1, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.linkedTrap = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function trigger(by: Entity): Void {
        if (Std.is(by, en.Homunculus)) {
            return;
        }
        super.trigger(by);
        this.linkedTrap.trigger(this.cx, this.cy, Std.is(by, en.Hero));
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.trigger(a.source);
        this.execute(a.source);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/lighthouse_rope_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function execute(by: Entity): Void {
        var heroCd: tool.Cooldown;
        var var31: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.linkedTrap != null) {
            if (Std.is(by, en.Hero)) {
                heroCd = this._level.game.hero.cd;
                var31 = Math.ffloor(0.5 * this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
                get2 = heroCd.fastCheck.get(1231028224);
                if (get2 == null || !(var31 < get2.frames) || !false) {
                    if (var31 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            heroCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            heroCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var31;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1231028224, var31);
                            heroCd.fastCheck.set(1231028224, cdInst);
                            heroCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            this.linkedTrap.trigger_execute(Std.is(by, en.Hero), this.cx, this.cy);
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function getCLID(): Int {
        return en.inter.PulleyAttachPoint.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.linkedTrap);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("linkedTrap");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.ltrap.Pulley"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.PulleyAttachPoint.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.linkedTrap = (cast __ctx.getRef(en.ltrap.Pulley, en.ltrap.Pulley.__clid) : en.ltrap.Pulley);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.PulleyAttachPoint.__eclids;
    }
}
