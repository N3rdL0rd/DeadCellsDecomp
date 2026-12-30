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
        var var8: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String;
        var var40: Rows.ItemRow2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (this.item == null) {
            var8 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam163):
                        var13 = enumParam163;
                    case Active(enumParam164):
                        var13 = enumParam164;
                    case Talisman(enumParam165):
                        var13 = enumParam165;
                    case BagItem(enumParam166):
                        var13 = enumParam166;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam167):
                        var13 = enumParam167;
                    case PreciousLoot(enumParam168):
                        var13 = enumParam168;
                    case Meta(enumParam169):
                        var13 = enumParam169;
                    case Perk(enumParam170):
                        var13 = enumParam170;
                    case Skin(enumParam171):
                        var13 = enumParam171;
                    case Head(enumParam172):
                        var13 = enumParam172;
                    case Aspect(enumParam173):
                        var13 = enumParam173;
                    case BossRushStatueUnlock(enumParam174):
                        var13 = enumParam174;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var8 = (cast item3._itemData);
        }
        h.setAffectS(39, cast(var8.props.duration, Float));
        this.owner._level.fx.pickUpUpgrade(h, this.col, null);
        h.setHeadMode(tool.HeadMode.Electric(this.col, this.col), 0.5, null);
        var var64: Null<Float> = 0.2;
        if (var64 == null) {
            var64 = 0.35;
        }
        this.owner._level.fx.customMask(this.col, cast(var64, Float), 0.04, 0.1, 0.15000000000000002, null);
        FlashLight.create(this.owner._level, (h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.col, 192.0, cast 2, cast 2, null);
        this.owner._level.fx.heroHeadPopFinal(h, this.col, null, null);
        this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        this.owner._level.fx.dispShockWave((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 10.0, null, null);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_cell_bonus.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (this.item == null) {
            var40 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam175):
                        var13 = enumParam175;
                    case Active(enumParam176):
                        var13 = enumParam176;
                    case Talisman(enumParam177):
                        var13 = enumParam177;
                    case BagItem(enumParam178):
                        var13 = enumParam178;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam179):
                        var13 = enumParam179;
                    case PreciousLoot(enumParam180):
                        var13 = enumParam180;
                    case Meta(enumParam181):
                        var13 = enumParam181;
                    case Perk(enumParam182):
                        var13 = enumParam182;
                    case Skin(enumParam183):
                        var13 = enumParam183;
                    case Head(enumParam184):
                        var13 = enumParam184;
                    case Aspect(enumParam185):
                        var13 = enumParam185;
                    case BossRushStatueUnlock(enumParam186):
                        var13 = enumParam186;
                }
                item4._itemData = dataItem2.byId.get(var13);
            }
            var40 = (cast item4._itemData);
        }
        super.setDurationS(cast(var40.props.duration, Float));
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = 0.03 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(423624704)) {
            var9 = true;
        } else {
            cd2._setF(423624704, var19, false);
            var9 = false;
        }
        if (!var9) {
            this.owner._level.fx.cellBonusAura(this.owner, this.col);
        }
    }

}
