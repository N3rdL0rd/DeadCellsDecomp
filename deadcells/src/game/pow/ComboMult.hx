// This file has been completely decompiled.
package pow;

import ui.ScoreTip;

class ComboMult extends Power {
    @:s public var col: Int = 895743;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var h: en.Hero = (cast this.owner : en.Hero);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        h.setAffectS(103, cast(itemData.props.duration, Float), cast 0, null);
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
        new ScoreTip(h, null, null, true);
        this.owner._level.lAudio.playEvent(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_dmgup.wav", hxd.res.Sound); }), null, null, null);
    }
}
