// This file has been completely decompiled.
package pow;

class RichterCross extends Power {
    public var throwHeight: Float;

    public function new(o: Entity, i: tool.InventItem) {
        var itemData;
        super(o, i);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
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
