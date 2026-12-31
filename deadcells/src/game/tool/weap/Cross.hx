// This file has been completely decompiled.
package tool.weap;

class Cross extends tool.Cooldown.Weapon {
    public var throwHeight: Float;
    public var putain: Array<hxd.res.Sound>;

    public function new(owner: en.Hero, i: tool.InventItem) {
        super(owner, i);
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam58):
                    enumParam = enumParam58;
                case Active(enumParam59):
                    enumParam = enumParam59;
                case Talisman(enumParam60):
                    enumParam = enumParam60;
                case BagItem(enumParam61):
                    enumParam = enumParam61;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam62):
                    enumParam = enumParam62;
                case PreciousLoot(enumParam63):
                    enumParam = enumParam63;
                case Meta(enumParam64):
                    enumParam = enumParam64;
                case Perk(enumParam65):
                    enumParam = enumParam65;
                case Skin(enumParam66):
                    enumParam = enumParam66;
                case Head(enumParam67):
                    enumParam = enumParam67;
                case Aspect(enumParam68):
                    enumParam = enumParam68;
                case BossRushStatueUnlock(enumParam69):
                    enumParam = enumParam69;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        this.itemInf = item._itemData;
        this.throwHeight = cast(this.itemInf.props.height, Float);
        this.putain = ([] : Array<hxd.res.Sound>);
        this.putain.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_bighorn1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.putain.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_bighorn2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.putain.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_bighorn3.wav", hxd.res.Sound); }) : hxd.res.Sound));
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - this.throwHeight;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (this.owner.hasSkin(null, "Simon")) {
            var lastSound = this.putain.length - 1;
            this.owner._level.lAudio.playEvent(this.putain[Std.random(lastSound + 1)], cast 1, null, null);
        } else {
            this.owner.tryToPlayAtkSound(cast 1);
        }
        super.consumeAmmo();
        var crossEntity: en.CrossEntity = new en.CrossEntity(this.owner, this, this.item, super.get_shootX(), this.get_shootY(), this.owner.dir);
        crossEntity.init();
        return false;
    }
}
