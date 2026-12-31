// This file has been completely decompiled.
package pow;

import Power;
import tool.Cooldown.Weapon;
import en.Active;

class CellBonus extends Power {
    @:s public var col: Int = 2094517;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var h: en.Hero = (cast this.owner : en.Hero);
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData2: Rows.ItemRow2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam163):
                        enumParam = enumParam163;
                    case Active(enumParam164):
                        enumParam = enumParam164;
                    case Talisman(enumParam165):
                        enumParam = enumParam165;
                    case BagItem(enumParam166):
                        enumParam = enumParam166;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam167):
                        enumParam = enumParam167;
                    case PreciousLoot(enumParam168):
                        enumParam = enumParam168;
                    case Meta(enumParam169):
                        enumParam = enumParam169;
                    case Perk(enumParam170):
                        enumParam = enumParam170;
                    case Skin(enumParam171):
                        enumParam = enumParam171;
                    case Head(enumParam172):
                        enumParam = enumParam172;
                    case Aspect(enumParam173):
                        enumParam = enumParam173;
                    case BossRushStatueUnlock(enumParam174):
                        enumParam = enumParam174;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        h.setAffectS(39, cast(itemData.props.duration, Float));
        this.owner._level.fx.pickUpUpgrade(h, this.col, null);
        h.setHeadMode(tool.HeadMode.Electric(this.col, this.col), 0.5, null);
        var value: Null<Float> = 0.2;
        if (value == null) {
            value = 0.35;
        }
        this.owner._level.fx.customMask(this.col, cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
        FlashLight.create(this.owner._level, (h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.col, 192.0, cast 2, cast 2, null);
        this.owner._level.fx.heroHeadPopFinal(h, this.col, null, null);
        this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        this.owner._level.fx.dispShockWave((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 10.0, null, null);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_cell_bonus.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam175):
                        enumParam = enumParam175;
                    case Active(enumParam176):
                        enumParam = enumParam176;
                    case Talisman(enumParam177):
                        enumParam = enumParam177;
                    case BagItem(enumParam178):
                        enumParam = enumParam178;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam179):
                        enumParam = enumParam179;
                    case PreciousLoot(enumParam180):
                        enumParam = enumParam180;
                    case Meta(enumParam181):
                        enumParam = enumParam181;
                    case Perk(enumParam182):
                        enumParam = enumParam182;
                    case Skin(enumParam183):
                        enumParam = enumParam183;
                    case Head(enumParam184):
                        enumParam = enumParam184;
                    case Aspect(enumParam185):
                        enumParam = enumParam185;
                    case BossRushStatueUnlock(enumParam186):
                        enumParam = enumParam186;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        super.setDurationS(cast(itemData2.props.duration, Float));
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(423624704)) {
            flag = true;
        } else {
            cd2._setF(423624704, value, false);
            flag = false;
        }
        if (!flag) {
            this.owner._level.fx.cellBonusAura(this.owner, this.col);
        }
    }
}
