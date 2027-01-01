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
        this.owner.spr.anim.play("throw", null, null);
        var d: Float = this.owner.spr.anim.getDurationS(60.0);
        (cast this.owner : en.Hero).lockControlsS(d);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.purpleDLC_Cross, null, null, null);
        var crossEntity: en.CrossEntity = new en.CrossEntity(this.owner, null, this.item, this.shootX, this.shootY, this.owner.dir);
        crossEntity.init();
    }

    public var shootX(get, never): Float;
    public function get_shootX(): Float {
        return this.owner.get_shootX();
    }

    public var shootY(get, never): Float;
    public function get_shootY(): Float {
        return this.owner.getFootY() - this.throwHeight;
    }
}
