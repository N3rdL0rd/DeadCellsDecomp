// This file has been completely decompiled.
package pow;

import Power;
import tool.Cooldown.Weapon;
import en.Active;

class TimeDistorsion extends Power {
    public var endSfxLaunched: Bool = false;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var owner2: Entity = this.owner;
        var owner3: Entity = this.owner;
        this.owner._level.fx.timeDistorsionStart((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 192.0, 3591558);
        this.tick();
        var item: tool.InventItem = this.item;
        super.setDurationS(cast(item.getItemData().props.duration, Float));
        Audio.ME.fadeTimeDistortEffect(1.0);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_timedist_start.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public function tick(): Void {
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        cd2._setF(1463812096, cast(itemData.props.tick, Float) * cd3.baseFps, false);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        var d: Float = cast(itemData2.props.tick, Float) + 0.1;
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            e.setAffectS(24, d);
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            if (e.parent != null && Std.is(e.parent, en.Mob)) {
                e.setAffectS(24, d);
            }
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e.parent != null && Std.is(e.parent, en.Mob)) {
                e.setAffectS(24, d);
            }
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
            if (e.parent != null && Std.is(e.parent, en.Mob)) {
                e.setAffectS(24, d);
            }
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        var owner2: Entity = this.owner;
        var owner3: Entity = this.owner;
        this.owner._level.fx.timeDistorsionEnd((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 192.0, 3591558);
        Audio.ME.fadeTimeDistortEffect(0.0);
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            e.removeAllAffects(24);
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e.removeAllAffects(24);
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            e.removeAllAffects(24);
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
            e.removeAllAffects(24);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1463812096)) {
            this.tick();
        }
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.06 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(423624704)) {
            flag = true;
        } else {
            cd2._setF(423624704, value, false);
            flag = false;
        }
        if (!flag) {
            this.owner._level.fx.timeDistorsion(this.owner, 5272137, 4414582);
        }
        if (!this.endSfxLaunched) {
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(241172480);
            var frames: Float = (get3 == null ? 0.0 : get3.frames);
            var remaining: Float = frames / this.cd.baseFps;
            var duration: Float = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_timedist_end.wav", hxd.res.Sound); }) : hxd.res.Sound).getData().get_duration();
            if (duration >= remaining) {
                var audioTmp = this.owner._level.lAudio;
                var loaderTmp = hxd.Res.get_loader();
                audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_timedist_end.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                this.endSfxLaunched = true;
            }
        }
    }
}
