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
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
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
            if (item._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item.kind;
                switch (kind5) {
                    case Weapon(enumParam88):
                        level2 = enumParam88;
                    case Active(enumParam89):
                        level2 = enumParam89;
                    case Talisman(enumParam90):
                        level2 = enumParam90;
                    case BagItem(enumParam91):
                        level2 = enumParam91;
                    case __D_Passive:
                        level2 = null;
                    case Consumable(enumParam92):
                        level2 = enumParam92;
                    case PreciousLoot(enumParam93):
                        level2 = enumParam93;
                    case Meta(enumParam94):
                        level2 = enumParam94;
                    case Perk(enumParam95):
                        level2 = enumParam95;
                    case Skin(enumParam96):
                        level2 = enumParam96;
                    case Head(enumParam97):
                        level2 = enumParam97;
                    case Aspect(enumParam98):
                        level2 = enumParam98;
                    case BossRushStatueUnlock(enumParam99):
                        level2 = enumParam99;
                }
                item._itemData = dataItem4.byId.get(level2);
            }
            itemData = item._itemData;
        }
        var r: Int = Std.int(cast(itemData.props.range, Float));
        Bresenham.iterateDisc(this.owner.cx, this.owner.cy, r, function(x: Int, y: Int) {
        var flag: Bool;
        var itemData2: Rows.ItemRow2;
        var arg0Item: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var kind5: Rows.ItemRow2;
        var arg0Item2: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        var arg0Item3: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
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
                if (arg0Item._itemData == null) {
                    dataItem = Data.item;
                    kind2 = arg0Item.kind;
                    switch (kind2) {
                        case Weapon(enumParam148):
                            enumParam = enumParam148;
                        case Active(enumParam149):
                            enumParam = enumParam149;
                        case Talisman(enumParam150):
                            enumParam = enumParam150;
                        case BagItem(enumParam151):
                            enumParam = enumParam151;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam152):
                            enumParam = enumParam152;
                        case PreciousLoot(enumParam153):
                            enumParam = enumParam153;
                        case Meta(enumParam154):
                            enumParam = enumParam154;
                        case Perk(enumParam155):
                            enumParam = enumParam155;
                        case Skin(enumParam156):
                            enumParam = enumParam156;
                        case Head(enumParam157):
                            enumParam = enumParam157;
                        case Aspect(enumParam158):
                            enumParam = enumParam158;
                        case BossRushStatueUnlock(enumParam159):
                            enumParam = enumParam159;
                    }
                    arg0Item._itemData = dataItem.byId.get(enumParam);
                }
                itemData2 = (cast arg0Item._itemData);
            }
            var aoeDuration: Float = value6 * cast(itemData2.props.aoeDuration, Float);
            if (this.item == null) {
                kind5 = null;
            } else {
                arg0Item2 = this.item;
                if (arg0Item2._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = arg0Item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam160):
                            enumParam = enumParam160;
                        case Active(enumParam161):
                            enumParam = enumParam161;
                        case Talisman(enumParam162):
                            enumParam = enumParam162;
                        case BagItem(enumParam163):
                            enumParam = enumParam163;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam164):
                            enumParam = enumParam164;
                        case PreciousLoot(enumParam165):
                            enumParam = enumParam165;
                        case Meta(enumParam166):
                            enumParam = enumParam166;
                        case Perk(enumParam167):
                            enumParam = enumParam167;
                        case Skin(enumParam168):
                            enumParam = enumParam168;
                        case Head(enumParam169):
                            enumParam = enumParam169;
                        case Aspect(enumParam170):
                            enumParam = enumParam170;
                        case BossRushStatueUnlock(enumParam171):
                            enumParam = enumParam171;
                    }
                    arg0Item2._itemData = dataItem2.byId.get(enumParam);
                }
                kind5 = (cast arg0Item2._itemData);
            }
            var value: Float = Const.scaleHeroValueToTier(kind5.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            var level2: pr.Level = this.owner._level;
            if (this.item == null) {
                itemData3 = null;
            } else {
                arg0Item3 = this.item;
                if (arg0Item3._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = arg0Item3.kind;
                    switch (kind4) {
                        case Weapon(enumParam172):
                            enumParam = enumParam172;
                        case Active(enumParam173):
                            enumParam = enumParam173;
                        case Talisman(enumParam174):
                            enumParam = enumParam174;
                        case BagItem(enumParam175):
                            enumParam = enumParam175;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam176):
                            enumParam = enumParam176;
                        case PreciousLoot(enumParam177):
                            enumParam = enumParam177;
                        case Meta(enumParam178):
                            enumParam = enumParam178;
                        case Perk(enumParam179):
                            enumParam = enumParam179;
                        case Skin(enumParam180):
                            enumParam = enumParam180;
                        case Head(enumParam181):
                            enumParam = enumParam181;
                        case Aspect(enumParam182):
                            enumParam = enumParam182;
                        case BossRushStatueUnlock(enumParam183):
                            enumParam = enumParam183;
                    }
                    arg0Item3._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast arg0Item3._itemData);
            }
            level2.addAreaAffectS(x, y, aoeDuration, 119, cast(itemData3.props.duration, Float), value, cast this.item.affixes);
        }
    });
    }
}
