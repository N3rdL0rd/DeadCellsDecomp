// This file has been completely decompiled.
package pow;

class RichterCross extends Power {
    public var throwHeight: Float;

    public function new(o: Entity, i: tool.InventItem) {
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super(o, i);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam67):
                        enumParam = enumParam67;
                    case Active(enumParam68):
                        enumParam = enumParam68;
                    case Talisman(enumParam69):
                        enumParam = enumParam69;
                    case BagItem(enumParam70):
                        enumParam = enumParam70;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam71):
                        enumParam = enumParam71;
                    case PreciousLoot(enumParam72):
                        enumParam = enumParam72;
                    case Meta(enumParam73):
                        enumParam = enumParam73;
                    case Perk(enumParam74):
                        enumParam = enumParam74;
                    case Skin(enumParam75):
                        enumParam = enumParam75;
                    case Head(enumParam76):
                        enumParam = enumParam76;
                    case Aspect(enumParam77):
                        enumParam = enumParam77;
                    case BossRushStatueUnlock(enumParam78):
                        enumParam = enumParam78;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        this.throwHeight = cast(itemData.props.height, Float);
        this.owner.spr.get_anim().play("throw", null, null);
        var d: Float = this.owner.spr.get_anim().getDurationS(60.0);
        (cast this.owner : en.Hero).lockControlsS(d);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/weapon/purpleDLC_Cross.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var crossEntity: en.CrossEntity = new en.CrossEntity(this.owner, null, this.item, this.get_shootX(), this.get_shootY(), this.owner.dir);
        crossEntity.init();
    }

    public function get_shootX(): Float {
        return this.owner.get_shootX();
    }

    public function get_shootY(): Float {
        var owner: Entity = this.owner;
        return (owner.cy + owner.yr) * 24.0 - this.throwHeight;
    }
}
