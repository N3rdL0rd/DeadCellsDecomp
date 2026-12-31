// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager;
import libs.misc.Bresenham;

class ToxicCloud extends Power {
    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        if (Std.is(owner, en.Hero)) {
            (cast this.owner : en.Hero).airControl();
        }
        var spd: Float = 6.0;
        var play: AnimManager = owner.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        var d: Float = owner.spr.get_anim().getDurationS(30.0) / spd + 0.03;
        super.setDurationS(d);
        (cast this.owner : en.Hero).lockControlsS(d + 0.03);
    }

    public override function onEnd(): Void {
        var itemData;
        var kind5: tool.InventItemKind;
        var level2: String;
        super.onEnd();
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_poisongas.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        FlashLight.create(this.owner._level, this.owner.get_shootX(), this.owner.get_shootY(), 8435783, 168.0, cast 1, 1.5, null);
        var owner3: Entity = this.owner;
        var owner2: Entity = this.owner;
        this.owner._level.fx.radiusExplosion((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 72.0, 10803749);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        var r: Int = Std.int(cast(itemData.props.range, Float));
        Bresenham.iterateDisc(this.owner.cx, this.owner.cy, r, function(x: Int, y: Int) {
        var flag: Bool;
        var itemData2: Rows.ItemRow2;
        var arg0Item: tool.InventItem;
        var kind5: Rows.ItemRow2;
        var arg0Item2: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var arg0Item3: tool.InventItem;
        if (!this.owner.sightCheckCase(x, y, false, null)) {
            return;
        }
        if (((y % 2 + x) : Int) % 2 != 0) {
            var arg0Owner: Entity = this.owner;
            var value2: Float = arg0Owner.cx + arg0Owner.xr;
            var value3: Float = arg0Owner.cy + arg0Owner.yr - 0.020833333333333332 * arg0Owner.hei;
            var value4: Float = x + 0.5;
            var value5: Float = y + 0.5;
            flag = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5)) <= 4.0;
        } else {
            flag = false;
        }
        if (flag || Std.random(100) < 50) {
            var value6: Float = 0.8 + Math.random() * 0.3999999999999999;
            if (this.item == null) {
                itemData2 = null;
            } else {
                arg0Item = this.item;
                itemData2 = (cast arg0Item.getItemData());
            }
            var aoeDuration: Float = value6 * cast(itemData2.props.aoeDuration, Float);
            if (this.item == null) {
                kind5 = null;
            } else {
                arg0Item2 = this.item;
                kind5 = (cast arg0Item2.getItemData());
            }
            var value: Float = Const.scaleHeroValueToTier(kind5.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            var level2: pr.Level = this.owner._level;
            if (this.item == null) {
                itemData3 = null;
            } else {
                arg0Item3 = this.item;
                itemData3 = (cast arg0Item3.getItemData());
            }
            level2.addAreaAffectS(x, y, aoeDuration, 119, cast(itemData3.props.duration, Float), value, cast this.item.affixes);
        }
    });
    }
}
