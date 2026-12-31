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
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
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
            itemData2 = (cast item4.getItemData());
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
