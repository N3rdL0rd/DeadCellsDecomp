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
        var play2: AnimManager = owner.spr.get_anim().play("headPopStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = spd;
        }
        play2.stopOnLastFrame();
        var d: Float = owner.spr.get_anim().getDurationS(30.0) / spd + 0.03;
        super.setDurationS(d);
        (cast this.owner : en.Hero).lockControlsS(d + 0.03);
    }

    public override function onEnd(): Void {
        var var26;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var30: String;
        super.onEnd();
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_poisongas.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        FlashLight.create(this.owner._level, this.owner.get_shootX(), this.owner.get_shootY(), 8435783, 168.0, cast 1, 1.5, null);
        var owner3: Entity = this.owner;
        var owner2: Entity = this.owner;
        this.owner._level.fx.radiusExplosion((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 72.0, 10803749);
        if (this.item == null) {
            var26 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item3.kind;
                switch (kind5) {
                    case Weapon(enumParam88):
                        var30 = enumParam88;
                    case Active(enumParam89):
                        var30 = enumParam89;
                    case Talisman(enumParam90):
                        var30 = enumParam90;
                    case BagItem(enumParam91):
                        var30 = enumParam91;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam92):
                        var30 = enumParam92;
                    case PreciousLoot(enumParam93):
                        var30 = enumParam93;
                    case Meta(enumParam94):
                        var30 = enumParam94;
                    case Perk(enumParam95):
                        var30 = enumParam95;
                    case Skin(enumParam96):
                        var30 = enumParam96;
                    case Head(enumParam97):
                        var30 = enumParam97;
                    case Aspect(enumParam98):
                        var30 = enumParam98;
                    case BossRushStatueUnlock(enumParam99):
                        var30 = enumParam99;
                }
                item3._itemData = dataItem4.byId.get(var30);
            }
            var26 = item3._itemData;
        }
        var r: Int = Std.int(cast(var26.props.range, Float));
        Bresenham.iterateDisc(this.owner.cx, this.owner.cy, r, function(x: Int, y: Int) {
        var var16: Bool;
        var var20: Rows.ItemRow2;
        var arg0Item: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String;
        var kind5: Rows.ItemRow2;
        var arg0Item2: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var31: Rows.ItemRow2;
        var arg0Item3: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        if (!this.owner.sightCheckCase(x, y, false, null)) {
            return;
        }
        if (((y % 2 + x) : Int) % 2 != 0) {
            var arg0Owner: Entity = this.owner;
            var var40: Float = arg0Owner.cx + arg0Owner.xr;
            var var46: Float = arg0Owner.cy + arg0Owner.yr - 0.020833333333333332 * arg0Owner.hei;
            var var49: Float = x + 0.5;
            var var51: Float = y + 0.5;
            var16 = Math.sqrt((var40 - var49) * (var40 - var49) + (var46 - var51) * (var46 - var51)) <= 4.0;
        } else {
            var16 = false;
        }
        if (var16 || Std.random(100) < 50) {
            var var66: Float = 0.8 + Math.random() * 0.3999999999999999;
            if (this.item == null) {
                var20 = null;
            } else {
                arg0Item = this.item;
                if (arg0Item._itemData == null) {
                    dataItem = Data.item;
                    kind2 = arg0Item.kind;
                    switch (kind2) {
                        case Weapon(enumParam148):
                            var25 = enumParam148;
                        case Active(enumParam149):
                            var25 = enumParam149;
                        case Talisman(enumParam150):
                            var25 = enumParam150;
                        case BagItem(enumParam151):
                            var25 = enumParam151;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam152):
                            var25 = enumParam152;
                        case PreciousLoot(enumParam153):
                            var25 = enumParam153;
                        case Meta(enumParam154):
                            var25 = enumParam154;
                        case Perk(enumParam155):
                            var25 = enumParam155;
                        case Skin(enumParam156):
                            var25 = enumParam156;
                        case Head(enumParam157):
                            var25 = enumParam157;
                        case Aspect(enumParam158):
                            var25 = enumParam158;
                        case BossRushStatueUnlock(enumParam159):
                            var25 = enumParam159;
                    }
                    arg0Item._itemData = dataItem.byId.get(var25);
                }
                var20 = (cast arg0Item._itemData);
            }
            var aoeDuration: Float = var66 * cast(var20.props.aoeDuration, Float);
            if (this.item == null) {
                kind5 = null;
            } else {
                arg0Item2 = this.item;
                if (arg0Item2._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = arg0Item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam160):
                            var25 = enumParam160;
                        case Active(enumParam161):
                            var25 = enumParam161;
                        case Talisman(enumParam162):
                            var25 = enumParam162;
                        case BagItem(enumParam163):
                            var25 = enumParam163;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam164):
                            var25 = enumParam164;
                        case PreciousLoot(enumParam165):
                            var25 = enumParam165;
                        case Meta(enumParam166):
                            var25 = enumParam166;
                        case Perk(enumParam167):
                            var25 = enumParam167;
                        case Skin(enumParam168):
                            var25 = enumParam168;
                        case Head(enumParam169):
                            var25 = enumParam169;
                        case Aspect(enumParam170):
                            var25 = enumParam170;
                        case BossRushStatueUnlock(enumParam171):
                            var25 = enumParam171;
                    }
                    arg0Item2._itemData = dataItem2.byId.get(var25);
                }
                kind5 = (cast arg0Item2._itemData);
            }
            var value: Float = Const.scaleHeroValueToTier(kind5.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            var var30: pr.Level = this.owner._level;
            if (this.item == null) {
                var31 = null;
            } else {
                arg0Item3 = this.item;
                if (arg0Item3._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = arg0Item3.kind;
                    switch (kind4) {
                        case Weapon(enumParam172):
                            var25 = enumParam172;
                        case Active(enumParam173):
                            var25 = enumParam173;
                        case Talisman(enumParam174):
                            var25 = enumParam174;
                        case BagItem(enumParam175):
                            var25 = enumParam175;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam176):
                            var25 = enumParam176;
                        case PreciousLoot(enumParam177):
                            var25 = enumParam177;
                        case Meta(enumParam178):
                            var25 = enumParam178;
                        case Perk(enumParam179):
                            var25 = enumParam179;
                        case Skin(enumParam180):
                            var25 = enumParam180;
                        case Head(enumParam181):
                            var25 = enumParam181;
                        case Aspect(enumParam182):
                            var25 = enumParam182;
                        case BossRushStatueUnlock(enumParam183):
                            var25 = enumParam183;
                    }
                    arg0Item3._itemData = dataItem3.byId.get(var25);
                }
                var31 = (cast arg0Item3._itemData);
            }
            var30.addAreaAffectS(x, y, aoeDuration, 119, cast(var31.props.duration, Float), value, cast this.item.affixes);
        }
    });
    }
}
