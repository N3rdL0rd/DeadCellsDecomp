// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager.SpriteLib;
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
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam253):
                        enumParam = enumParam253;
                    case Active(enumParam254):
                        enumParam = enumParam254;
                    case Talisman(enumParam255):
                        enumParam = enumParam255;
                    case BagItem(enumParam256):
                        enumParam = enumParam256;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam257):
                        enumParam = enumParam257;
                    case PreciousLoot(enumParam258):
                        enumParam = enumParam258;
                    case Meta(enumParam259):
                        enumParam = enumParam259;
                    case Perk(enumParam260):
                        enumParam = enumParam260;
                    case Skin(enumParam261):
                        enumParam = enumParam261;
                    case Head(enumParam262):
                        enumParam = enumParam262;
                    case Aspect(enumParam263):
                        enumParam = enumParam263;
                    case BossRushStatueUnlock(enumParam264):
                        enumParam = enumParam264;
                }
                item6._itemData = dataItem3.byId.get(enumParam);
            }
            itemData = (cast item6._itemData);
        }
        var n: Null<Int> = itemData.props.count;
        for (i1 in 0...n) {
            var ang: Float;
            ang = 6.28 * i1 / cast(n, Int);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var enumParam: String;
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item7.kind;
                    switch (kind5) {
                        case Weapon(enumParam265):
                            enumParam = enumParam265;
                        case Active(enumParam266):
                            enumParam = enumParam266;
                        case Talisman(enumParam267):
                            enumParam = enumParam267;
                        case BagItem(enumParam268):
                            enumParam = enumParam268;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam269):
                            enumParam = enumParam269;
                        case PreciousLoot(enumParam270):
                            enumParam = enumParam270;
                        case Meta(enumParam271):
                            enumParam = enumParam271;
                        case Perk(enumParam272):
                            enumParam = enumParam272;
                        case Skin(enumParam273):
                            enumParam = enumParam273;
                        case Head(enumParam274):
                            enumParam = enumParam274;
                        case Aspect(enumParam275):
                            enumParam = enumParam275;
                        case BossRushStatueUnlock(enumParam276):
                            enumParam = enumParam276;
                    }
                    item7._itemData = dataItem4.byId.get(enumParam);
                }
                itemData2 = (cast item7._itemData);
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
            b.onBulletHit = (this_, e) -> {
        var itemData3: Rows.ItemRow2;
        var enumParam2: String;
        if (e.isSuccess()) {
            if (hitLimit.exists(this_.__uid)) {
                hitLimit.set(this_.__uid, cast(hitLimit.get(this_.__uid), Int) + 1);
            } else {
                hitLimit.set(this_.__uid, 1);
            }
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var item3: tool.InventItem = this.item;
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = item4.kind;
                    switch (kind2) {
                        case Weapon(enumParam92):
                            enumParam2 = enumParam92;
                        case Active(enumParam93):
                            enumParam2 = enumParam93;
                        case Talisman(enumParam94):
                            enumParam2 = enumParam94;
                        case BagItem(enumParam95):
                            enumParam2 = enumParam95;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam96):
                            enumParam2 = enumParam96;
                        case PreciousLoot(enumParam97):
                            enumParam2 = enumParam97;
                        case Meta(enumParam98):
                            enumParam2 = enumParam98;
                        case Perk(enumParam99):
                            enumParam2 = enumParam99;
                        case Skin(enumParam100):
                            enumParam2 = enumParam100;
                        case Head(enumParam101):
                            enumParam2 = enumParam101;
                        case Aspect(enumParam102):
                            enumParam2 = enumParam102;
                        case BossRushStatueUnlock(enumParam103):
                            enumParam2 = enumParam103;
                    }
                    item4._itemData = dataItem.byId.get(enumParam2);
                }
                itemData3 = (cast item4._itemData);
            }
            var dotDmg: Float = owner2.getDoTValue(item3, itemData3.props.dps, this_, null);
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam104):
                            enumParam2 = enumParam104;
                        case Active(enumParam105):
                            enumParam2 = enumParam105;
                        case Talisman(enumParam106):
                            enumParam2 = enumParam106;
                        case BagItem(enumParam107):
                            enumParam2 = enumParam107;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam108):
                            enumParam2 = enumParam108;
                        case PreciousLoot(enumParam109):
                            enumParam2 = enumParam109;
                        case Meta(enumParam110):
                            enumParam2 = enumParam110;
                        case Perk(enumParam111):
                            enumParam2 = enumParam111;
                        case Skin(enumParam112):
                            enumParam2 = enumParam112;
                        case Head(enumParam113):
                            enumParam2 = enumParam113;
                        case Aspect(enumParam114):
                            enumParam2 = enumParam114;
                        case BossRushStatueUnlock(enumParam115):
                            enumParam2 = enumParam115;
                    }
                    item5._itemData = dataItem2.byId.get(enumParam2);
                }
                itemData4 = (cast item5._itemData);
            }
            this_.setAffectS(89, cast(itemData4.props.duration, Float), dotDmg, null);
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
