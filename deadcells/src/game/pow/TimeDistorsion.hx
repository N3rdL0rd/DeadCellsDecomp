// This file has been completely decompiled.
package pow;

import Power;
import tool.Cooldown.Weapon;
import en.Active;

class TimeDistorsion extends Power {
    public var endSfxLaunched: Bool = false;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var var21: String;
        var owner2: Entity = this.owner;
        var owner3: Entity = this.owner;
        this.owner._level.fx.timeDistorsionStart((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 192.0, 3591558);
        this.tick();
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam72):
                    var21 = enumParam72;
                case Active(enumParam73):
                    var21 = enumParam73;
                case Talisman(enumParam74):
                    var21 = enumParam74;
                case BagItem(enumParam75):
                    var21 = enumParam75;
                case __D_Passive:
                    var21 = null;
                case Consumable(enumParam76):
                    var21 = enumParam76;
                case PreciousLoot(enumParam77):
                    var21 = enumParam77;
                case Meta(enumParam78):
                    var21 = enumParam78;
                case Perk(enumParam79):
                    var21 = enumParam79;
                case Skin(enumParam80):
                    var21 = enumParam80;
                case Head(enumParam81):
                    var21 = enumParam81;
                case Aspect(enumParam82):
                    var21 = enumParam82;
                case BossRushStatueUnlock(enumParam83):
                    var21 = enumParam83;
            }
            item2._itemData = dataItem.byId.get(var21);
        }
        super.setDurationS(cast(item2._itemData.props.duration, Float));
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
        var var5: Rows.ItemRow2;
        var var11: String;
        if (this.item == null) {
            var5 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam160):
                        var11 = enumParam160;
                    case Active(enumParam161):
                        var11 = enumParam161;
                    case Talisman(enumParam162):
                        var11 = enumParam162;
                    case BagItem(enumParam163):
                        var11 = enumParam163;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam164):
                        var11 = enumParam164;
                    case PreciousLoot(enumParam165):
                        var11 = enumParam165;
                    case Meta(enumParam166):
                        var11 = enumParam166;
                    case Perk(enumParam167):
                        var11 = enumParam167;
                    case Skin(enumParam168):
                        var11 = enumParam168;
                    case Head(enumParam169):
                        var11 = enumParam169;
                    case Aspect(enumParam170):
                        var11 = enumParam170;
                    case BossRushStatueUnlock(enumParam171):
                        var11 = enumParam171;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var5 = (cast item3._itemData);
        }
        cd2._setF(1463812096, cast(var5.props.tick, Float) * cd3.baseFps, false);
        var var71: Rows.ItemRow2;
        if (this.item == null) {
            var71 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam172):
                        var11 = enumParam172;
                    case Active(enumParam173):
                        var11 = enumParam173;
                    case Talisman(enumParam174):
                        var11 = enumParam174;
                    case BagItem(enumParam175):
                        var11 = enumParam175;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam176):
                        var11 = enumParam176;
                    case PreciousLoot(enumParam177):
                        var11 = enumParam177;
                    case Meta(enumParam178):
                        var11 = enumParam178;
                    case Perk(enumParam179):
                        var11 = enumParam179;
                    case Skin(enumParam180):
                        var11 = enumParam180;
                    case Head(enumParam181):
                        var11 = enumParam181;
                    case Aspect(enumParam182):
                        var11 = enumParam182;
                    case BossRushStatueUnlock(enumParam183):
                        var11 = enumParam183;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var71 = (cast item4._itemData);
        }
        var d: Float = cast(var71.props.tick, Float) + 0.1;
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            e.setAffectS(24, d);
        }
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            if (e1.parent != null && Std.is(e1.parent, en.Mob)) {
                e1.setAffectS(24, d);
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e2.parent != null && Std.is(e2.parent, en.Mob)) {
                e2.setAffectS(24, d);
            }
        }
        for (e3 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
            if (e3.parent != null && Std.is(e3.parent, en.Mob)) {
                e3.setAffectS(24, d);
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
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e1.removeAllAffects(24);
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            e2.removeAllAffects(24);
        }
        for (e3 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
            e3.removeAllAffects(24);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1463812096)) {
            this.tick();
        }
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = 0.06 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(423624704)) {
            var9 = true;
        } else {
            cd2._setF(423624704, var32, false);
            var9 = false;
        }
        if (!var9) {
            this.owner._level.fx.timeDistorsion(this.owner, 5272137, 4414582);
        }
        if (!this.endSfxLaunched) {
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(241172480);
            var var62: Float = (get3 == null ? 0.0 : get3.frames);
            var remaining: Float = var62 / this.cd.baseFps;
            var duration: Float = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_timedist_end.wav", hxd.res.Sound); }) : hxd.res.Sound).getData().get_duration();
            if (duration >= remaining) {
                var audioTmp1 = this.owner._level.lAudio;
                var loaderTmp1 = hxd.Res.get_loader();
                audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_timedist_end.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                this.endSfxLaunched = true;
            }
        }
    }
}
