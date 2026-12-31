// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;

class LeechBuff extends PassivePower {
    @:s public var color: Int = 11281982;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function doActive(): Void {
        var spd: Float = 3.0;
        var play: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        (cast this.owner : en.Hero).lockControlsS(d + 0.1);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(257949696, d * this.cd.baseFps, false);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_dmgup.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var itemData: Rows.ItemRow2;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData4: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var prctOfLifeToReduce: Float;
        var newLife: Int;
        var itemData5: Rows.ItemRow2;
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData6: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var itemData7: Rows.ItemRow2;
        var item9: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var cdInst: tool.Cooldown.ToolCdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var itemData8: Rows.ItemRow2;
        var item10: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var value: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        super.onCooldownEnd(k, idx);
        var enumParam: String = "casting";
        if (k == "casting") {
            var tier: Int = this.owner.getRelevantTierFor(this.item);
            if (this.item == null) {
                itemData = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam402):
                            enumParam = enumParam402;
                        case Active(enumParam403):
                            enumParam = enumParam403;
                        case Talisman(enumParam404):
                            enumParam = enumParam404;
                        case BagItem(enumParam405):
                            enumParam = enumParam405;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam406):
                            enumParam = enumParam406;
                        case PreciousLoot(enumParam407):
                            enumParam = enumParam407;
                        case Meta(enumParam408):
                            enumParam = enumParam408;
                        case Perk(enumParam409):
                            enumParam = enumParam409;
                        case Skin(enumParam410):
                            enumParam = enumParam410;
                        case Head(enumParam411):
                            enumParam = enumParam411;
                        case Aspect(enumParam412):
                            enumParam = enumParam412;
                        case BossRushStatueUnlock(enumParam413):
                            enumParam = enumParam413;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            var propsPrct: Null<Float> = itemData.props.prct;
            if (this.item == null) {
                itemData2 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam414):
                            enumParam = enumParam414;
                        case Active(enumParam415):
                            enumParam = enumParam415;
                        case Talisman(enumParam416):
                            enumParam = enumParam416;
                        case BagItem(enumParam417):
                            enumParam = enumParam417;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam418):
                            enumParam = enumParam418;
                        case PreciousLoot(enumParam419):
                            enumParam = enumParam419;
                        case Meta(enumParam420):
                            enumParam = enumParam420;
                        case Perk(enumParam421):
                            enumParam = enumParam421;
                        case Skin(enumParam422):
                            enumParam = enumParam422;
                        case Head(enumParam423):
                            enumParam = enumParam423;
                        case Aspect(enumParam424):
                            enumParam = enumParam424;
                        case BossRushStatueUnlock(enumParam425):
                            enumParam = enumParam425;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
            }
            var value2: Float = cast(propsPrct, Float) - cast(itemData2.commonProps.customScaling, Float) * (tier - 1);
            if (this.item == null) {
                itemData3 = null;
            } else {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam426):
                            enumParam = enumParam426;
                        case Active(enumParam427):
                            enumParam = enumParam427;
                        case Talisman(enumParam428):
                            enumParam = enumParam428;
                        case BagItem(enumParam429):
                            enumParam = enumParam429;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam430):
                            enumParam = enumParam430;
                        case PreciousLoot(enumParam431):
                            enumParam = enumParam431;
                        case Meta(enumParam432):
                            enumParam = enumParam432;
                        case Perk(enumParam433):
                            enumParam = enumParam433;
                        case Skin(enumParam434):
                            enumParam = enumParam434;
                        case Head(enumParam435):
                            enumParam = enumParam435;
                        case Aspect(enumParam436):
                            enumParam = enumParam436;
                        case BossRushStatueUnlock(enumParam437):
                            enumParam = enumParam437;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
            }
            var commonPropsScaledValueCap: Float = cast(itemData3.commonProps.scaledValueCap, Float);
            if (this.item == null) {
                itemData4 = null;
            } else {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam438):
                            enumParam = enumParam438;
                        case Active(enumParam439):
                            enumParam = enumParam439;
                        case Talisman(enumParam440):
                            enumParam = enumParam440;
                        case BagItem(enumParam441):
                            enumParam = enumParam441;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam442):
                            enumParam = enumParam442;
                        case PreciousLoot(enumParam443):
                            enumParam = enumParam443;
                        case Meta(enumParam444):
                            enumParam = enumParam444;
                        case Perk(enumParam445):
                            enumParam = enumParam445;
                        case Skin(enumParam446):
                            enumParam = enumParam446;
                        case Head(enumParam447):
                            enumParam = enumParam447;
                        case Aspect(enumParam448):
                            enumParam = enumParam448;
                        case BossRushStatueUnlock(enumParam449):
                            enumParam = enumParam449;
                    }
                    item6._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item6._itemData);
            }
            var propsPrct2: Float = cast(itemData4.props.prct, Float);
            if (value2 < commonPropsScaledValueCap) {
                prctOfLifeToReduce = commonPropsScaledValueCap;
            } else {
                if (propsPrct2 < value2) {
                    prctOfLifeToReduce = propsPrct2;
                } else {
                    prctOfLifeToReduce = value2;
                }
            }
            var n: Int = Std.int(this.owner.life - this.owner.maxLife * prctOfLifeToReduce);
            var ownerMaxLife: Int = this.owner.maxLife;
            if (n < 1) {
                newLife = 1;
            } else {
                if (ownerMaxLife < n) {
                    newLife = ownerMaxLife;
                } else {
                    newLife = n;
                }
            }
            (cast this.owner : en.Hero).setLifeAndRally(newLife, newLife);
            var owner4: Entity = this.owner;
            owner4.customStatuses.remove("affectLeech");
            owner4.refreshIcons();
            owner4.customStatuses.push("affectLeech");
            owner4.refreshIcons();
            var owner5: Entity = this.owner;
            if (this.item == null) {
                itemData5 = null;
            } else {
                item7 = this.item;
                if (item7._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam450):
                            enumParam = enumParam450;
                        case Active(enumParam451):
                            enumParam = enumParam451;
                        case Talisman(enumParam452):
                            enumParam = enumParam452;
                        case BagItem(enumParam453):
                            enumParam = enumParam453;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam454):
                            enumParam = enumParam454;
                        case PreciousLoot(enumParam455):
                            enumParam = enumParam455;
                        case Meta(enumParam456):
                            enumParam = enumParam456;
                        case Perk(enumParam457):
                            enumParam = enumParam457;
                        case Skin(enumParam458):
                            enumParam = enumParam458;
                        case Head(enumParam459):
                            enumParam = enumParam459;
                        case Aspect(enumParam460):
                            enumParam = enumParam460;
                        case BossRushStatueUnlock(enumParam461):
                            enumParam = enumParam461;
                    }
                    item7._itemData = dataItem5.byId.get(enumParam);
                }
                itemData5 = (cast item7._itemData);
            }
            owner5.setAffectS(28, cast(itemData5.props.duration, Float));
            var owner2: Entity = this.owner;
            if (this.item == null) {
                itemData6 = null;
            } else {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem6 = Data.item;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(enumParam462):
                            enumParam = enumParam462;
                        case Active(enumParam463):
                            enumParam = enumParam463;
                        case Talisman(enumParam464):
                            enumParam = enumParam464;
                        case BagItem(enumParam465):
                            enumParam = enumParam465;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam466):
                            enumParam = enumParam466;
                        case PreciousLoot(enumParam467):
                            enumParam = enumParam467;
                        case Meta(enumParam468):
                            enumParam = enumParam468;
                        case Perk(enumParam469):
                            enumParam = enumParam469;
                        case Skin(enumParam470):
                            enumParam = enumParam470;
                        case Head(enumParam471):
                            enumParam = enumParam471;
                        case Aspect(enumParam472):
                            enumParam = enumParam472;
                        case BossRushStatueUnlock(enumParam473):
                            enumParam = enumParam473;
                    }
                    item8._itemData = dataItem6.byId.get(enumParam);
                }
                itemData6 = (cast item8._itemData);
            }
            owner2.setAffectS(78, cast(itemData6.props.duration2, Float));
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            if (this.item == null) {
                itemData7 = null;
            } else {
                item9 = this.item;
                if (item9._itemData == null) {
                    dataItem7 = Data.item;
                    kind8 = item9.kind;
                    switch (kind8) {
                        case Weapon(enumParam474):
                            enumParam = enumParam474;
                        case Active(enumParam475):
                            enumParam = enumParam475;
                        case Talisman(enumParam476):
                            enumParam = enumParam476;
                        case BagItem(enumParam477):
                            enumParam = enumParam477;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam478):
                            enumParam = enumParam478;
                        case PreciousLoot(enumParam479):
                            enumParam = enumParam479;
                        case Meta(enumParam480):
                            enumParam = enumParam480;
                        case Perk(enumParam481):
                            enumParam = enumParam481;
                        case Skin(enumParam482):
                            enumParam = enumParam482;
                        case Head(enumParam483):
                            enumParam = enumParam483;
                        case Aspect(enumParam484):
                            enumParam = enumParam484;
                        case BossRushStatueUnlock(enumParam485):
                            enumParam = enumParam485;
                    }
                    item9._itemData = dataItem7.byId.get(enumParam);
                }
                itemData7 = (cast item9._itemData);
            }
            cd2._setF(245366784, cast(itemData7.props.duration2, Float) * cd3.baseFps, false);
            if (this.item.hasAffix("EternalHunger")) {
                cd4 = this.cd;
                cd5 = this.cd;
                if (this.item == null) {
                    itemData8 = null;
                } else {
                    item10 = this.item;
                    if (item10._itemData == null) {
                        dataItem8 = Data.item;
                        kind9 = item10.kind;
                        switch (kind9) {
                            case Weapon(enumParam486):
                                enumParam = enumParam486;
                            case Active(enumParam487):
                                enumParam = enumParam487;
                            case Talisman(enumParam488):
                                enumParam = enumParam488;
                            case BagItem(enumParam489):
                                enumParam = enumParam489;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam490):
                                enumParam = enumParam490;
                            case PreciousLoot(enumParam491):
                                enumParam = enumParam491;
                            case Meta(enumParam492):
                                enumParam = enumParam492;
                            case Perk(enumParam493):
                                enumParam = enumParam493;
                            case Skin(enumParam494):
                                enumParam = enumParam494;
                            case Head(enumParam495):
                                enumParam = enumParam495;
                            case Aspect(enumParam496):
                                enumParam = enumParam496;
                            case BossRushStatueUnlock(enumParam497):
                                enumParam = enumParam497;
                        }
                        item10._itemData = dataItem8.byId.get(enumParam);
                    }
                    itemData8 = (cast item10._itemData);
                }
                cd4._setF(243269632, cast(itemData8.props.duration2, Float) * cd5.baseFps, false);
            }
            Boot.ME.slowMo(1.0, 0.5, null, null);
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames: Float = super.secToFrames(0.2);
            if (secToFrames > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames;
                }
            }
            this.owner._level.fx.customMask(this.color, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var owner6: Entity = this.owner;
            var owner3: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner6.cx + owner6.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.color, 192.0, cast 2, cast 2, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), this.color, null, null);
        }
    }

    public function onOwnerAttackResultDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if (this.cd.fastCheck.exists(243269632) && this.item.hasAffix("EternalHunger") && target.life <= 0 && Std.is(target, en.Mob) && !(cast target : en.Mob).isTrashMob()) {
            var affInf: Rows.AffixRow = Data.affix.byId.get("EternalHunger");
            this.owner.setAffectS(78, this.owner.getHighestAffectDurationS(78) + cast(affInf.props.duration, Float));
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var get2: tool.Cooldown.ToolCdInst = (cast this.owner : en.Hero).cd.fastCheck.get(245366784);
            var frames: Float = (get2 == null ? 0.0 : get2.frames);
            cd3._setF(245366784, (frames / (cast this.owner : en.Hero).cd.baseFps + cast(affInf.props.duration, Float)) * cd2.baseFps, false);
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(243269632);
            var frames2: Float = (get4 == null ? 0.0 : get4.frames);
            cd4._setF(243269632, (frames2 / this.cd.baseFps + cast(affInf.props.duration, Float)) * cd5.baseFps, false);
            var owner2: Entity = this.owner;
            var owner3: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.color, 192.0, 0.5, 0.3, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), this.color, false, null);
        }
    }

    public override function kill(onActive: Bool): Void {
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
        super.kill(onActive);
    }
}
