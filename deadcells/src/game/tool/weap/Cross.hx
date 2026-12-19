// This file has been completely decompiled.
package tool.weap;

class Cross extends tool.Cooldown.Weapon {
    public var throwHeight: Float;
    public var putain: Array<hxd.res.Sound>;

    public function new(owner: en.Hero, i: tool.InventItem) {
        super(owner, i);
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            var var11: String;
            switch (kind2) {
                case Weapon(enumParam58):
                    var11 = enumParam58;
                case Active(enumParam59):
                    var11 = enumParam59;
                case Talisman(enumParam60):
                    var11 = enumParam60;
                case BagItem(enumParam61):
                    var11 = enumParam61;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam62):
                    var11 = enumParam62;
                case PreciousLoot(enumParam63):
                    var11 = enumParam63;
                case Meta(enumParam64):
                    var11 = enumParam64;
                case Perk(enumParam65):
                    var11 = enumParam65;
                case Skin(enumParam66):
                    var11 = enumParam66;
                case Head(enumParam67):
                    var11 = enumParam67;
                case Aspect(enumParam68):
                    var11 = enumParam68;
                case BossRushStatueUnlock(enumParam69):
                    var11 = enumParam69;
            }
            item2._itemData = dataItem.byId.get(var11);
        }
        this.itemInf = item2._itemData;
        this.throwHeight = cast(this.itemInf.props.height, Float);
        this.putain = ([] : Array<hxd.res.Sound>);
        this.putain.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_bighorn1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.putain.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_bighorn2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.putain.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_bighorn3.wav", hxd.res.Sound); }) : hxd.res.Sound));
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - this.throwHeight;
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
