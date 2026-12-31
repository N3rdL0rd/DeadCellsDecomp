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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var cdInst: tool.Cooldown.ToolCdInst;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam115):
                        enumParam = enumParam115;
                    case Active(enumParam116):
                        enumParam = enumParam116;
                    case Talisman(enumParam117):
                        enumParam = enumParam117;
                    case BagItem(enumParam118):
                        enumParam = enumParam118;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam119):
                        enumParam = enumParam119;
                    case PreciousLoot(enumParam120):
                        enumParam = enumParam120;
                    case Meta(enumParam121):
                        enumParam = enumParam121;
                    case Perk(enumParam122):
                        enumParam = enumParam122;
                    case Skin(enumParam123):
                        enumParam = enumParam123;
                    case Head(enumParam124):
                        enumParam = enumParam124;
                    case Aspect(enumParam125):
                        enumParam = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        enumParam = enumParam126;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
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
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam222):
                        enumParam = enumParam222;
                    case Active(enumParam223):
                        enumParam = enumParam223;
                    case Talisman(enumParam224):
                        enumParam = enumParam224;
                    case BagItem(enumParam225):
                        enumParam = enumParam225;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam226):
                        enumParam = enumParam226;
                    case PreciousLoot(enumParam227):
                        enumParam = enumParam227;
                    case Meta(enumParam228):
                        enumParam = enumParam228;
                    case Perk(enumParam229):
                        enumParam = enumParam229;
                    case Skin(enumParam230):
                        enumParam = enumParam230;
                    case Head(enumParam231):
                        enumParam = enumParam231;
                    case Aspect(enumParam232):
                        enumParam = enumParam232;
                    case BossRushStatueUnlock(enumParam233):
                        enumParam = enumParam233;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        var propsCount: Null<Int> = itemData.props.count;
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam234):
                        enumParam = enumParam234;
                    case Active(enumParam235):
                        enumParam = enumParam235;
                    case Talisman(enumParam236):
                        enumParam = enumParam236;
                    case BagItem(enumParam237):
                        enumParam = enumParam237;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam238):
                        enumParam = enumParam238;
                    case PreciousLoot(enumParam239):
                        enumParam = enumParam239;
                    case Meta(enumParam240):
                        enumParam = enumParam240;
                    case Perk(enumParam241):
                        enumParam = enumParam241;
                    case Skin(enumParam242):
                        enumParam = enumParam242;
                    case Head(enumParam243):
                        enumParam = enumParam243;
                    case Aspect(enumParam244):
                        enumParam = enumParam244;
                    case BossRushStatueUnlock(enumParam245):
                        enumParam = enumParam245;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        owner.lockControlsS(cast(propsCount, Int) * cast(itemData2.props.castTime, Float));
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam246):
                        enumParam = enumParam246;
                    case Active(enumParam247):
                        enumParam = enumParam247;
                    case Talisman(enumParam248):
                        enumParam = enumParam248;
                    case BagItem(enumParam249):
                        enumParam = enumParam249;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam250):
                        enumParam = enumParam250;
                    case PreciousLoot(enumParam251):
                        enumParam = enumParam251;
                    case Meta(enumParam252):
                        enumParam = enumParam252;
                    case Perk(enumParam253):
                        enumParam = enumParam253;
                    case Skin(enumParam254):
                        enumParam = enumParam254;
                    case Head(enumParam255):
                        enumParam = enumParam255;
                    case Aspect(enumParam256):
                        enumParam = enumParam256;
                    case BossRushStatueUnlock(enumParam257):
                        enumParam = enumParam257;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        this.leftToThrow = cast(itemData3.props.count, Int);
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam258):
                        enumParam = enumParam258;
                    case Active(enumParam259):
                        enumParam = enumParam259;
                    case Talisman(enumParam260):
                        enumParam = enumParam260;
                    case BagItem(enumParam261):
                        enumParam = enumParam261;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam262):
                        enumParam = enumParam262;
                    case PreciousLoot(enumParam263):
                        enumParam = enumParam263;
                    case Meta(enumParam264):
                        enumParam = enumParam264;
                    case Perk(enumParam265):
                        enumParam = enumParam265;
                    case Skin(enumParam266):
                        enumParam = enumParam266;
                    case Head(enumParam267):
                        enumParam = enumParam267;
                    case Aspect(enumParam268):
                        enumParam = enumParam268;
                    case BossRushStatueUnlock(enumParam269):
                        enumParam = enumParam269;
                }
                item6._itemData = dataItem4.byId.get(enumParam);
            }
            itemData4 = (cast item6._itemData);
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
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam270):
                        enumParam = enumParam270;
                    case Active(enumParam271):
                        enumParam = enumParam271;
                    case Talisman(enumParam272):
                        enumParam = enumParam272;
                    case BagItem(enumParam273):
                        enumParam = enumParam273;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam274):
                        enumParam = enumParam274;
                    case PreciousLoot(enumParam275):
                        enumParam = enumParam275;
                    case Meta(enumParam276):
                        enumParam = enumParam276;
                    case Perk(enumParam277):
                        enumParam = enumParam277;
                    case Skin(enumParam278):
                        enumParam = enumParam278;
                    case Head(enumParam279):
                        enumParam = enumParam279;
                    case Aspect(enumParam280):
                        enumParam = enumParam280;
                    case BossRushStatueUnlock(enumParam281):
                        enumParam = enumParam281;
                }
                item7._itemData = dataItem5.byId.get(enumParam);
            }
            itemData5 = (cast item7._itemData);
        }
        var propsCount3: Null<Int> = itemData5.props.count;
        for (i in 0...cast(propsCount3, Int)) {
            this.spawnOrder[i] = i;
        }
        Lib.shuffleVector((cast this.spawnOrder : Array<Dynamic>), Std.random);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item8.kind;
                switch (kind7) {
                    case Weapon(enumParam282):
                        enumParam = enumParam282;
                    case Active(enumParam283):
                        enumParam = enumParam283;
                    case Talisman(enumParam284):
                        enumParam = enumParam284;
                    case BagItem(enumParam285):
                        enumParam = enumParam285;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam286):
                        enumParam = enumParam286;
                    case PreciousLoot(enumParam287):
                        enumParam = enumParam287;
                    case Meta(enumParam288):
                        enumParam = enumParam288;
                    case Perk(enumParam289):
                        enumParam = enumParam289;
                    case Skin(enumParam290):
                        enumParam = enumParam290;
                    case Head(enumParam291):
                        enumParam = enumParam291;
                    case Aspect(enumParam292):
                        enumParam = enumParam292;
                    case BossRushStatueUnlock(enumParam293):
                        enumParam = enumParam293;
                }
                item8._itemData = dataItem6.byId.get(enumParam);
            }
            itemData6 = (cast item8._itemData);
        }
        cd2._setF(-1954545664, cast(itemData6.props.castTime, Float) * cd3.baseFps, false);
    }

    public function throwBat(): Void {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam397):
                        enumParam = enumParam397;
                    case Active(enumParam398):
                        enumParam = enumParam398;
                    case Talisman(enumParam399):
                        enumParam = enumParam399;
                    case BagItem(enumParam400):
                        enumParam = enumParam400;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam401):
                        enumParam = enumParam401;
                    case PreciousLoot(enumParam402):
                        enumParam = enumParam402;
                    case Meta(enumParam403):
                        enumParam = enumParam403;
                    case Perk(enumParam404):
                        enumParam = enumParam404;
                    case Skin(enumParam405):
                        enumParam = enumParam405;
                    case Head(enumParam406):
                        enumParam = enumParam406;
                    case Aspect(enumParam407):
                        enumParam = enumParam407;
                    case BossRushStatueUnlock(enumParam408):
                        enumParam = enumParam408;
                }
                item4._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item4._itemData);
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
            if (item5._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item5.kind;
                switch (kind3) {
                    case Weapon(enumParam409):
                        enumParam = enumParam409;
                    case Active(enumParam410):
                        enumParam = enumParam410;
                    case Talisman(enumParam411):
                        enumParam = enumParam411;
                    case BagItem(enumParam412):
                        enumParam = enumParam412;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam413):
                        enumParam = enumParam413;
                    case PreciousLoot(enumParam414):
                        enumParam = enumParam414;
                    case Meta(enumParam415):
                        enumParam = enumParam415;
                    case Perk(enumParam416):
                        enumParam = enumParam416;
                    case Skin(enumParam417):
                        enumParam = enumParam417;
                    case Head(enumParam418):
                        enumParam = enumParam418;
                    case Aspect(enumParam419):
                        enumParam = enumParam419;
                    case BossRushStatueUnlock(enumParam420):
                        enumParam = enumParam420;
                }
                item5._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item5._itemData);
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
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam421):
                        enumParam = enumParam421;
                    case Active(enumParam422):
                        enumParam = enumParam422;
                    case Talisman(enumParam423):
                        enumParam = enumParam423;
                    case BagItem(enumParam424):
                        enumParam = enumParam424;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam425):
                        enumParam = enumParam425;
                    case PreciousLoot(enumParam426):
                        enumParam = enumParam426;
                    case Meta(enumParam427):
                        enumParam = enumParam427;
                    case Perk(enumParam428):
                        enumParam = enumParam428;
                    case Skin(enumParam429):
                        enumParam = enumParam429;
                    case Head(enumParam430):
                        enumParam = enumParam430;
                    case Aspect(enumParam431):
                        enumParam = enumParam431;
                    case BossRushStatueUnlock(enumParam432):
                        enumParam = enumParam432;
                }
                item6._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item6._itemData);
        }
        var propsRange2: Null<Float> = itemData3.props.range;
        var spawnOrder: Int = this.spawnOrder[this.leftToThrow];
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item7.kind;
                switch (kind5) {
                    case Weapon(enumParam433):
                        enumParam = enumParam433;
                    case Active(enumParam434):
                        enumParam = enumParam434;
                    case Talisman(enumParam435):
                        enumParam = enumParam435;
                    case BagItem(enumParam436):
                        enumParam = enumParam436;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam437):
                        enumParam = enumParam437;
                    case PreciousLoot(enumParam438):
                        enumParam = enumParam438;
                    case Meta(enumParam439):
                        enumParam = enumParam439;
                    case Perk(enumParam440):
                        enumParam = enumParam440;
                    case Skin(enumParam441):
                        enumParam = enumParam441;
                    case Head(enumParam442):
                        enumParam = enumParam442;
                    case Aspect(enumParam443):
                        enumParam = enumParam443;
                    case BossRushStatueUnlock(enumParam444):
                        enumParam = enumParam444;
                }
                item7._itemData = dataItem4.byId.get(enumParam);
            }
            itemData4 = (cast item7._itemData);
        }
        var propsRange: Null<Float> = itemData4.props.range;
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item8.kind;
                switch (kind6) {
                    case Weapon(enumParam445):
                        enumParam = enumParam445;
                    case Active(enumParam446):
                        enumParam = enumParam446;
                    case Talisman(enumParam447):
                        enumParam = enumParam447;
                    case BagItem(enumParam448):
                        enumParam = enumParam448;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam449):
                        enumParam = enumParam449;
                    case PreciousLoot(enumParam450):
                        enumParam = enumParam450;
                    case Meta(enumParam451):
                        enumParam = enumParam451;
                    case Perk(enumParam452):
                        enumParam = enumParam452;
                    case Skin(enumParam453):
                        enumParam = enumParam453;
                    case Head(enumParam454):
                        enumParam = enumParam454;
                    case Aspect(enumParam455):
                        enumParam = enumParam455;
                    case BossRushStatueUnlock(enumParam456):
                        enumParam = enumParam456;
                }
                item8._itemData = dataItem5.byId.get(enumParam);
            }
            itemData5 = (cast item8._itemData);
        }
        var value: Float = cast(propsRange2, Float) - spawnOrder * (cast(propsRange, Float) / cast(itemData5.props.count, Int));
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item9.kind;
                switch (kind7) {
                    case Weapon(enumParam457):
                        enumParam = enumParam457;
                    case Active(enumParam458):
                        enumParam = enumParam458;
                    case Talisman(enumParam459):
                        enumParam = enumParam459;
                    case BagItem(enumParam460):
                        enumParam = enumParam460;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam461):
                        enumParam = enumParam461;
                    case PreciousLoot(enumParam462):
                        enumParam = enumParam462;
                    case Meta(enumParam463):
                        enumParam = enumParam463;
                    case Perk(enumParam464):
                        enumParam = enumParam464;
                    case Skin(enumParam465):
                        enumParam = enumParam465;
                    case Head(enumParam466):
                        enumParam = enumParam466;
                    case Aspect(enumParam467):
                        enumParam = enumParam467;
                    case BossRushStatueUnlock(enumParam468):
                        enumParam = enumParam468;
                }
                item9._itemData = dataItem6.byId.get(enumParam);
            }
            itemData6 = (cast item9._itemData);
        }
        var diffHeight: Float = (value - cast(itemData6.props.offsetY, Float)) * 24.0;
        var value2: Float = b.cx + b.xr;
        var itemData7: Rows.ItemRow2;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = item10.kind;
                switch (kind8) {
                    case Weapon(enumParam469):
                        enumParam = enumParam469;
                    case Active(enumParam470):
                        enumParam = enumParam470;
                    case Talisman(enumParam471):
                        enumParam = enumParam471;
                    case BagItem(enumParam472):
                        enumParam = enumParam472;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam473):
                        enumParam = enumParam473;
                    case PreciousLoot(enumParam474):
                        enumParam = enumParam474;
                    case Meta(enumParam475):
                        enumParam = enumParam475;
                    case Perk(enumParam476):
                        enumParam = enumParam476;
                    case Skin(enumParam477):
                        enumParam = enumParam477;
                    case Head(enumParam478):
                        enumParam = enumParam478;
                    case Aspect(enumParam479):
                        enumParam = enumParam479;
                    case BossRushStatueUnlock(enumParam480):
                        enumParam = enumParam480;
                }
                item10._itemData = dataItem7.byId.get(enumParam);
            }
            itemData7 = (cast item10._itemData);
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
            if (item11._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem8 = Data.item;
                var kind9: tool.InventItemKind;
                kind9 = item11.kind;
                switch (kind9) {
                    case Weapon(enumParam481):
                        enumParam = enumParam481;
                    case Active(enumParam482):
                        enumParam = enumParam482;
                    case Talisman(enumParam483):
                        enumParam = enumParam483;
                    case BagItem(enumParam484):
                        enumParam = enumParam484;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam485):
                        enumParam = enumParam485;
                    case PreciousLoot(enumParam486):
                        enumParam = enumParam486;
                    case Meta(enumParam487):
                        enumParam = enumParam487;
                    case Perk(enumParam488):
                        enumParam = enumParam488;
                    case Skin(enumParam489):
                        enumParam = enumParam489;
                    case Head(enumParam490):
                        enumParam = enumParam490;
                    case Aspect(enumParam491):
                        enumParam = enumParam491;
                    case BossRushStatueUnlock(enumParam492):
                        enumParam = enumParam492;
                }
                item11._itemData = dataItem8.byId.get(enumParam);
            }
            itemData8 = (cast item11._itemData);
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
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam493):
                    enumParam = enumParam493;
                case Active(enumParam494):
                    enumParam = enumParam494;
                case Talisman(enumParam495):
                    enumParam = enumParam495;
                case BagItem(enumParam496):
                    enumParam = enumParam496;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam497):
                    enumParam = enumParam497;
                case PreciousLoot(enumParam498):
                    enumParam = enumParam498;
                case Meta(enumParam499):
                    enumParam = enumParam499;
                case Perk(enumParam500):
                    enumParam = enumParam500;
                case Skin(enumParam501):
                    enumParam = enumParam501;
                case Head(enumParam502):
                    enumParam = enumParam502;
                case Aspect(enumParam503):
                    enumParam = enumParam503;
                case BossRushStatueUnlock(enumParam504):
                    enumParam = enumParam504;
            }
            dooku[0].onHeroUseSkill(enumParam);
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
                if (item12._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem9 = Data.item;
                    var kind10: tool.InventItemKind;
                    kind10 = item12.kind;
                    switch (kind10) {
                        case Weapon(enumParam505):
                            enumParam = enumParam505;
                        case Active(enumParam506):
                            enumParam = enumParam506;
                        case Talisman(enumParam507):
                            enumParam = enumParam507;
                        case BagItem(enumParam508):
                            enumParam = enumParam508;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam509):
                            enumParam = enumParam509;
                        case PreciousLoot(enumParam510):
                            enumParam = enumParam510;
                        case Meta(enumParam511):
                            enumParam = enumParam511;
                        case Perk(enumParam512):
                            enumParam = enumParam512;
                        case Skin(enumParam513):
                            enumParam = enumParam513;
                        case Head(enumParam514):
                            enumParam = enumParam514;
                        case Aspect(enumParam515):
                            enumParam = enumParam515;
                        case BossRushStatueUnlock(enumParam516):
                            enumParam = enumParam516;
                    }
                    item12._itemData = dataItem9.byId.get(enumParam);
                }
                itemData9 = (cast item12._itemData);
            }
            cd2._setF(-1954545664, cast(itemData9.props.castTime, Float) * cd3.baseFps, false);
        }
    }
}
