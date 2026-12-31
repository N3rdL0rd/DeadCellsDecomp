// This file has been completely decompiled.
package pow;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class KnivesCircle extends Power {
    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        this.owner._level.fx.radiusExplosion((owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 72.0, 16711680);
        if (Std.is(owner, en.Hero)) {
            (cast this.owner : en.Hero).airControl();
        }
        var hitLimit: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var enumParam: String;
            var item6: tool.InventItem = this.item;
            itemData = (cast item6.getItemData());
        }
        var n: Null<Int> = itemData.props.count;
        for (i in 0...n) {
            var ang: Float;
            ang = 6.28 * i / cast(n, Int);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var enumParam: String;
                var item7: tool.InventItem;
                item7 = this.item;
                itemData2 = (cast item7.getItemData());
            }
            var a: tool.atk.AttackData;
            a = tool.atk.AttackUtils.createFromHero(owner, itemData2.props.power, owner.getRelevantTierFor(this.item));
            a.useItemAffixes(this.item);
            var value: Null<Float>;
            value = 0.8;
            if (value == null) {
                value = 1.0;
            }
            var b: en.Bullet;
            b = new en.Bullet(owner, a, ang, value, "smallArrow");
            b.init();
            b.maxDist = (cast 11) * 0.8 * 24.0;
            b.canStickInWall = true;
            b.tail = en.BulletTail.Line(16711680, 0.3, null);
            b.spr.set(null, "kunai");
            var value2: Null<Float>;
            value2 = 0.7;
            if (value2 == null) {
                value2 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(16719904, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.canHit = (e) -> !hitLimit.exists(e.__uid) || cast(hitLimit.get(e.__uid), Int) < 3;
            b.onBulletHit = (e2, e) -> {
        var itemData3: Rows.ItemRow2;
        if (e.isSuccess()) {
            if (hitLimit.exists(e2.__uid)) {
                hitLimit.set(e2.__uid, cast(hitLimit.get(e2.__uid), Int) + 1);
            } else {
                hitLimit.set(e2.__uid, 1);
            }
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var item3: tool.InventItem = this.item;
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item4: tool.InventItem = this.item;
                itemData3 = (cast item4.getItemData());
            }
            var dotDmg: Float = owner2.getDoTValue(item3, itemData3.props.dps, e2, null);
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item5: tool.InventItem = this.item;
                itemData4 = (cast item5.getItemData());
            }
            e2.setAffectS(89, cast(itemData4.props.duration, Float), dotDmg, null);
        }
        return;
    };
            this.owner._level.fx.shoot(owner.get_shootX(), owner.get_shootY(), ang, b.getTailColor());
        }
        FlashLight.create(owner._level, owner.get_shootX(), owner.get_shootY(), 16711680, 48.0, 0.8, null, null);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_knives.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }
}
