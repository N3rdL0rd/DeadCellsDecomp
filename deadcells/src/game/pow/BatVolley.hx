// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.misc.Lib;

class BatVolley extends Power {
    public var leftToThrow: Int = 0;
    public var spawnOrder: Array<Int>;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var spd: Float = 1.1;
        var play: AnimManager = this.owner.spr.get_anim().play("AtkBatVolley", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd / 2.0 - 0.05;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        super.setDurationS(d + cast(itemData.props.duration, Float));
        (cast this.owner : en.Hero).lockControlsS(d + 0.05);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(257949696, 14.0, false);
        var p: HSprite = this.owner._level.fx.playWeaponFx(o, "fxBatVolley", spd, null, null, null);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/weapon/purpleDLC_BatFlock.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "casting") {
            this.initThrowBat();
        } else {
            if (k == "bat") {
                this.throwBat();
            }
        }
    }

    public function initThrowBat(): Void {
        var owner: en.Hero = (cast this.owner : en.Hero);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        var propsCount: Null<Int> = itemData.props.count;
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        owner.lockControlsS(cast(propsCount, Int) * cast(itemData2.props.castTime, Float));
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (cast item5.getItemData());
        }
        this.leftToThrow = cast(itemData3.props.count, Int);
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (cast item6.getItemData());
        }
        var propsCount2: Int = cast(itemData4.props.count, Int);
        var spawnOrder: Array<Int> = ([] : Array<Int>);
        if (propsCount2 > 0) {
            spawnOrder[propsCount2 - 1] = cast(null, Int);
        }
        this.spawnOrder = spawnOrder;
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            itemData5 = (cast item7.getItemData());
        }
        var propsCount3: Null<Int> = itemData5.props.count;
        for (i in 0...cast(propsCount3, Int)) {
            this.spawnOrder[i] = i;
        }
        Lib.shuffleVector(cast this.spawnOrder, Std.random);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            itemData6 = (cast item8.getItemData());
        }
        cd2._setF(-1954545664, cast(itemData6.props.castTime, Float) * cd3.baseFps, false);
    }

    public function throwBat(): Void {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData = (cast item4.getItemData());
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, itemData.props.power);
        atk.addTag(14);
        atk.addTag(7);
        var ang: Float;
        if (this.owner.dir == 1) {
            ang = 0.0;
        } else {
            ang = Math.PI;
        }
        var owner3: en.Hero = (cast this.owner : en.Hero);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData2 = (cast item5.getItemData());
        }
        var b: en.bu.BatVolleyBullet = new en.bu.BatVolleyBullet(owner3, atk, ang, cast(itemData2.props.speed, Float), this.owner.dir, this.item.hasAffix("BigBrains"));
        b.init();
        b.sprScaleY *= this.owner.dir;
        b.sprScaleX *= this.owner.dir;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData3 = (cast item6.getItemData());
        }
        var propsRange2: Null<Float> = itemData3.props.range;
        var spawnOrder: Int = this.spawnOrder[this.leftToThrow];
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item7: tool.InventItem = this.item;
            itemData4 = (cast item7.getItemData());
        }
        var propsRange: Null<Float> = itemData4.props.range;
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item8: tool.InventItem = this.item;
            itemData5 = (cast item8.getItemData());
        }
        var value: Float = cast(propsRange2, Float) - spawnOrder * (cast(propsRange, Float) / cast(itemData5.props.count, Int));
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item9: tool.InventItem = this.item;
            itemData6 = (cast item9.getItemData());
        }
        var diffHeight: Float = (value - cast(itemData6.props.offsetY, Float)) * 24.0;
        var value2: Float = b.cx + b.xr;
        var itemData7: Rows.ItemRow2;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item10: tool.InventItem = this.item;
            itemData7 = (cast item10.getItemData());
        }
        b.setPosPixel(value2 * 24.0 + Std.random(Std.int(24.0 * cast(itemData7.props.offsetX, Float))), (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
        b.pierceCount += 99999;
        b.ignoreWalls = false;
        b.maxDist = 2399976.0;
        var leftToThrow: Int = this.leftToThrow;
        var itemData8: Rows.ItemRow2;
        if (this.item == null) {
            itemData8 = null;
        } else {
            var item11: tool.InventItem = this.item;
            itemData8 = (cast item11.getItemData());
        }
        if (leftToThrow == itemData8.props.count || this.leftToThrow == 1) {
            var audioTmp = this.owner._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            var e: Event = audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/weapon/purpleDLC_BatFlock_Loop.wav", hxd.res.Sound) : hxd.res.Sound), b, 0.3, null, null);
            e.holdWhile(() -> !b.destroyed, true, 0.2, null);
        }
        this.leftToThrow--;
        var dooku: Array<en.mob.boss.Dooku> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 35699);
        if (dooku.length > 0) {
            dooku[0].onHeroUseSkill(this.item.getKindId());
        }
        if (this.leftToThrow > 0) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var itemData9: Rows.ItemRow2;
            if (this.item == null) {
                itemData9 = null;
            } else {
                var item12: tool.InventItem;
                item12 = this.item;
                itemData9 = (cast item12.getItemData());
            }
            cd2._setF(-1954545664, cast(itemData9.props.castTime, Float) * cd3.baseFps, false);
        }
    }
}
