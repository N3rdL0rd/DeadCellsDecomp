// This file has been completely decompiled.
package pow;

class RichterCross extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.RichterCross);

    public var throwHeight: Float;

    public function new(o: Entity, i: tool.InventItem) {
        var var6;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String;
        super(o, i);
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam67):
                        var12 = enumParam67;
                    case Active(enumParam68):
                        var12 = enumParam68;
                    case Talisman(enumParam69):
                        var12 = enumParam69;
                    case BagItem(enumParam70):
                        var12 = enumParam70;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam71):
                        var12 = enumParam71;
                    case PreciousLoot(enumParam72):
                        var12 = enumParam72;
                    case Meta(enumParam73):
                        var12 = enumParam73;
                    case Perk(enumParam74):
                        var12 = enumParam74;
                    case Skin(enumParam75):
                        var12 = enumParam75;
                    case Head(enumParam76):
                        var12 = enumParam76;
                    case Aspect(enumParam77):
                        var12 = enumParam77;
                    case BossRushStatueUnlock(enumParam78):
                        var12 = enumParam78;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = item3._itemData;
        }
        this.throwHeight = cast(var6.props.height, Float);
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
        var owner2: Entity = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - this.throwHeight;
    }

    public override function getCLID(): Int {
        return pow.RichterCross.__clid;
    }
}
