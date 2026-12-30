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
        var var19: Rows.ItemRow2;
        if (this.item == null) {
            var19 = null;
        } else {
            var var24: String;
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam253):
                        var24 = enumParam253;
                    case Active(enumParam254):
                        var24 = enumParam254;
                    case Talisman(enumParam255):
                        var24 = enumParam255;
                    case BagItem(enumParam256):
                        var24 = enumParam256;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam257):
                        var24 = enumParam257;
                    case PreciousLoot(enumParam258):
                        var24 = enumParam258;
                    case Meta(enumParam259):
                        var24 = enumParam259;
                    case Perk(enumParam260):
                        var24 = enumParam260;
                    case Skin(enumParam261):
                        var24 = enumParam261;
                    case Head(enumParam262):
                        var24 = enumParam262;
                    case Aspect(enumParam263):
                        var24 = enumParam263;
                    case BossRushStatueUnlock(enumParam264):
                        var24 = enumParam264;
                }
                item6._itemData = dataItem3.byId.get(var24);
            }
            var19 = (cast item6._itemData);
        }
        var n: Null<Int> = var19.props.count;
        for (i1 in 0...n) {
            var ang: Float;
            ang = 6.28 * i1 / cast(n, Int);
            var var34: Rows.ItemRow2;
            if (this.item == null) {
                var34 = null;
            } else {
                var var24: String;
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item7.kind;
                    switch (kind5) {
                        case Weapon(enumParam265):
                            var24 = enumParam265;
                        case Active(enumParam266):
                            var24 = enumParam266;
                        case Talisman(enumParam267):
                            var24 = enumParam267;
                        case BagItem(enumParam268):
                            var24 = enumParam268;
                        case __D_Passive:
                            var24 = null;
                        case Consumable(enumParam269):
                            var24 = enumParam269;
                        case PreciousLoot(enumParam270):
                            var24 = enumParam270;
                        case Meta(enumParam271):
                            var24 = enumParam271;
                        case Perk(enumParam272):
                            var24 = enumParam272;
                        case Skin(enumParam273):
                            var24 = enumParam273;
                        case Head(enumParam274):
                            var24 = enumParam274;
                        case Aspect(enumParam275):
                            var24 = enumParam275;
                        case BossRushStatueUnlock(enumParam276):
                            var24 = enumParam276;
                    }
                    item7._itemData = dataItem4.byId.get(var24);
                }
                var34 = (cast item7._itemData);
            }
            var a: tool.atk.AttackData;
            a = tool.atk.AttackUtils.createFromHero(owner, var34.props.power, owner.getRelevantTierFor(this.item));
            a.useItemAffixes(this.item);
            var var36: Null<Float>;
            var36 = 0.8;
            if (var36 == null) {
                var36 = 1.0;
            }
            var b: en.Bullet;
            b = new en.Bullet(owner, a, ang, var36, "smallArrow");
            b.init();
            b.maxDist = (cast 11) * 0.8 * 24.0;
            b.canStickInWall = true;
            b.tail = en.BulletTail.Line(16711680, 0.3, null);
            b.spr.set(null, "kunai");
            var var215: Null<Float>;
            var215 = 0.7;
            if (var215 == null) {
                var215 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(16719904, 1.2 * cast(var215, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.canHit = (e) -> !hitLimit.exists(e.__uid) || cast(hitLimit.get(e.__uid), Int) < 3;
            b.onBulletHit = (this_, e) -> {
        var var16: Rows.ItemRow2;
        var var21: String;
        if (e.isSuccess()) {
            if (hitLimit.exists(this_.__uid)) {
                hitLimit.set(this_.__uid, cast(hitLimit.get(this_.__uid), Int) + 1);
            } else {
                hitLimit.set(this_.__uid, 1);
            }
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var item3: tool.InventItem = this.item;
            var var26: Rows.ItemRow2;
            if (this.item == null) {
                var16 = null;
            } else {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = item4.kind;
                    switch (kind2) {
                        case Weapon(enumParam92):
                            var21 = enumParam92;
                        case Active(enumParam93):
                            var21 = enumParam93;
                        case Talisman(enumParam94):
                            var21 = enumParam94;
                        case BagItem(enumParam95):
                            var21 = enumParam95;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam96):
                            var21 = enumParam96;
                        case PreciousLoot(enumParam97):
                            var21 = enumParam97;
                        case Meta(enumParam98):
                            var21 = enumParam98;
                        case Perk(enumParam99):
                            var21 = enumParam99;
                        case Skin(enumParam100):
                            var21 = enumParam100;
                        case Head(enumParam101):
                            var21 = enumParam101;
                        case Aspect(enumParam102):
                            var21 = enumParam102;
                        case BossRushStatueUnlock(enumParam103):
                            var21 = enumParam103;
                    }
                    item4._itemData = dataItem.byId.get(var21);
                }
                var16 = (cast item4._itemData);
            }
            var dotDmg: Float = owner2.getDoTValue(item3, var16.props.dps, this_, null);
            if (this.item == null) {
                var26 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam104):
                            var21 = enumParam104;
                        case Active(enumParam105):
                            var21 = enumParam105;
                        case Talisman(enumParam106):
                            var21 = enumParam106;
                        case BagItem(enumParam107):
                            var21 = enumParam107;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam108):
                            var21 = enumParam108;
                        case PreciousLoot(enumParam109):
                            var21 = enumParam109;
                        case Meta(enumParam110):
                            var21 = enumParam110;
                        case Perk(enumParam111):
                            var21 = enumParam111;
                        case Skin(enumParam112):
                            var21 = enumParam112;
                        case Head(enumParam113):
                            var21 = enumParam113;
                        case Aspect(enumParam114):
                            var21 = enumParam114;
                        case BossRushStatueUnlock(enumParam115):
                            var21 = enumParam115;
                    }
                    item5._itemData = dataItem2.byId.get(var21);
                }
                var26 = (cast item5._itemData);
            }
            this_.setAffectS(89, cast(var26.props.duration, Float), dotDmg, null);
        }
        return;
    };
            this.owner._level.fx.shoot(owner.get_shootX(), owner.get_shootY(), ang, b.getTailColor());
        }
        FlashLight.create(owner._level, owner.get_shootX(), owner.get_shootY(), 16711680, 48.0, 0.8, null, null);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_knives.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }
}
