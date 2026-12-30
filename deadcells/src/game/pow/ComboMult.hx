// This file has been completely decompiled.
package pow;

import ui.ScoreTip;

class ComboMult extends Power {
    @:s public var col: Int = 895743;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var h: en.Hero = (cast this.owner : en.Hero);
        var var8: Rows.ItemRow2;
        if (this.item == null) {
            var8 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var var13: String;
                switch (kind2) {
                    case Weapon(enumParam143):
                        var13 = enumParam143;
                    case Active(enumParam144):
                        var13 = enumParam144;
                    case Talisman(enumParam145):
                        var13 = enumParam145;
                    case BagItem(enumParam146):
                        var13 = enumParam146;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam147):
                        var13 = enumParam147;
                    case PreciousLoot(enumParam148):
                        var13 = enumParam148;
                    case Meta(enumParam149):
                        var13 = enumParam149;
                    case Perk(enumParam150):
                        var13 = enumParam150;
                    case Skin(enumParam151):
                        var13 = enumParam151;
                    case Head(enumParam152):
                        var13 = enumParam152;
                    case Aspect(enumParam153):
                        var13 = enumParam153;
                    case BossRushStatueUnlock(enumParam154):
                        var13 = enumParam154;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var8 = (cast item3._itemData);
        }
        h.setAffectS(103, cast(var8.props.duration, Float), cast 0, null);
        this.owner._level.fx.pickUpUpgrade(h, this.col, null);
        h.setHeadMode(tool.HeadMode.Electric(this.col, this.col), 0.5, null);
        var var68: Null<Float> = 0.2;
        if (var68 == null) {
            var68 = 0.35;
        }
        this.owner._level.fx.customMask(this.col, cast(var68, Float), 0.04, 0.1, 0.15000000000000002, null);
        FlashLight.create(this.owner._level, (h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.col, 192.0, cast 2, cast 2, null);
        this.owner._level.fx.heroHeadPopFinal(h, this.col, null, null);
        this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        this.owner._level.fx.dispShockWave((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 10.0, null, null);
        new ScoreTip(h, null, null, true);
        this.owner._level.lAudio.playEvent(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_dmgup.wav", hxd.res.Sound); }), null, null, null);
    }

}
