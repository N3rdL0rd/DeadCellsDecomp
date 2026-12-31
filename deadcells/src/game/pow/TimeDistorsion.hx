// This file has been completely decompiled.
package pow;

import Power;
import tool.Cooldown.Weapon;
import en.Active;

class TimeDistorsion extends Power {
    public var endSfxLaunched: Bool = false;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var enumParam: String;
        var owner2: Entity = this.owner;
        var owner3: Entity = this.owner;
        this.owner._level.fx.timeDistorsionStart((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 192.0, 3591558);
        this.tick();
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(enumParam72):
                    enumParam = enumParam72;
                case Active(enumParam73):
                    enumParam = enumParam73;
                case Talisman(enumParam74):
                    enumParam = enumParam74;
                case BagItem(enumParam75):
                    enumParam = enumParam75;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam76):
                    enumParam = enumParam76;
                case PreciousLoot(enumParam77):
                    enumParam = enumParam77;
                case Meta(enumParam78):
                    enumParam = enumParam78;
                case Perk(enumParam79):
                    enumParam = enumParam79;
                case Skin(enumParam80):
                    enumParam = enumParam80;
                case Head(enumParam81):
                    enumParam = enumParam81;
                case Aspect(enumParam82):
                    enumParam = enumParam82;
                case BossRushStatueUnlock(enumParam83):
                    enumParam = enumParam83;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        super.setDurationS(cast(item._itemData.props.duration, Float));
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
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam160):
                        enumParam = enumParam160;
                    case Active(enumParam161):
                        enumParam = enumParam161;
                    case Talisman(enumParam162):
                        enumParam = enumParam162;
                    case BagItem(enumParam163):
                        enumParam = enumParam163;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam164):
                        enumParam = enumParam164;
                    case PreciousLoot(enumParam165):
                        enumParam = enumParam165;
                    case Meta(enumParam166):
                        enumParam = enumParam166;
                    case Perk(enumParam167):
                        enumParam = enumParam167;
                    case Skin(enumParam168):
                        enumParam = enumParam168;
                    case Head(enumParam169):
                        enumParam = enumParam169;
                    case Aspect(enumParam170):
                        enumParam = enumParam170;
                    case BossRushStatueUnlock(enumParam171):
                        enumParam = enumParam171;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        cd2._setF(1463812096, cast(itemData.props.tick, Float) * cd3.baseFps, false);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam172):
                        enumParam = enumParam172;
                    case Active(enumParam173):
                        enumParam = enumParam173;
                    case Talisman(enumParam174):
                        enumParam = enumParam174;
                    case BagItem(enumParam175):
                        enumParam = enumParam175;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam176):
                        enumParam = enumParam176;
                    case PreciousLoot(enumParam177):
                        enumParam = enumParam177;
                    case Meta(enumParam178):
                        enumParam = enumParam178;
                    case Perk(enumParam179):
                        enumParam = enumParam179;
                    case Skin(enumParam180):
                        enumParam = enumParam180;
                    case Head(enumParam181):
                        enumParam = enumParam181;
                    case Aspect(enumParam182):
                        enumParam = enumParam182;
                    case BossRushStatueUnlock(enumParam183):
                        enumParam = enumParam183;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var d: Float = cast(itemData2.props.tick, Float) + 0.1;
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
