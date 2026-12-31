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
        var play2: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = spd;
        }
        play2.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        (cast this.owner : en.Hero).lockControlsS(d + 0.1);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(257949696, d * this.cd.baseFps, false);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_dmgup.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var9: Rows.ItemRow2;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var18: Rows.ItemRow2;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var25: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var26: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var prctOfLifeToReduce: Float;
        var newLife: Int;
        var var38: Rows.ItemRow2;
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var41: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var45: Rows.ItemRow2;
        var item9: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var cdInst: tool.Cooldown.ToolCdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var var290: Rows.ItemRow2;
        var item10: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var322: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        super.onCooldownEnd(k, idx);
        var var6: String = "casting";
        if (k == "casting") {
            var tier: Int = this.owner.getRelevantTierFor(this.item);
            if (this.item == null) {
                var9 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam402):
                            var6 = enumParam402;
                        case Active(enumParam403):
                            var6 = enumParam403;
                        case Talisman(enumParam404):
                            var6 = enumParam404;
                        case BagItem(enumParam405):
                            var6 = enumParam405;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam406):
                            var6 = enumParam406;
                        case PreciousLoot(enumParam407):
                            var6 = enumParam407;
                        case Meta(enumParam408):
                            var6 = enumParam408;
                        case Perk(enumParam409):
                            var6 = enumParam409;
                        case Skin(enumParam410):
                            var6 = enumParam410;
                        case Head(enumParam411):
                            var6 = enumParam411;
                        case Aspect(enumParam412):
                            var6 = enumParam412;
                        case BossRushStatueUnlock(enumParam413):
                            var6 = enumParam413;
                    }
                    item3._itemData = dataItem.byId.get(var6);
                }
                var9 = (cast item3._itemData);
            }
            var propsPrct: Null<Float> = var9.props.prct;
            if (this.item == null) {
                var18 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam414):
                            var6 = enumParam414;
                        case Active(enumParam415):
                            var6 = enumParam415;
                        case Talisman(enumParam416):
                            var6 = enumParam416;
                        case BagItem(enumParam417):
                            var6 = enumParam417;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam418):
                            var6 = enumParam418;
                        case PreciousLoot(enumParam419):
                            var6 = enumParam419;
                        case Meta(enumParam420):
                            var6 = enumParam420;
                        case Perk(enumParam421):
                            var6 = enumParam421;
                        case Skin(enumParam422):
                            var6 = enumParam422;
                        case Head(enumParam423):
                            var6 = enumParam423;
                        case Aspect(enumParam424):
                            var6 = enumParam424;
                        case BossRushStatueUnlock(enumParam425):
                            var6 = enumParam425;
                    }
                    item4._itemData = dataItem2.byId.get(var6);
                }
                var18 = (cast item4._itemData);
            }
            var var109: Float = cast(propsPrct, Float) - cast(var18.commonProps.customScaling, Float) * (tier - 1);
            if (this.item == null) {
                var25 = null;
            } else {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam426):
                            var6 = enumParam426;
                        case Active(enumParam427):
                            var6 = enumParam427;
                        case Talisman(enumParam428):
                            var6 = enumParam428;
                        case BagItem(enumParam429):
                            var6 = enumParam429;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam430):
                            var6 = enumParam430;
                        case PreciousLoot(enumParam431):
                            var6 = enumParam431;
                        case Meta(enumParam432):
                            var6 = enumParam432;
                        case Perk(enumParam433):
                            var6 = enumParam433;
                        case Skin(enumParam434):
                            var6 = enumParam434;
                        case Head(enumParam435):
                            var6 = enumParam435;
                        case Aspect(enumParam436):
                            var6 = enumParam436;
                        case BossRushStatueUnlock(enumParam437):
                            var6 = enumParam437;
                    }
                    item5._itemData = dataItem3.byId.get(var6);
                }
                var25 = (cast item5._itemData);
            }
            var commonPropsScaledValueCap: Float = cast(var25.commonProps.scaledValueCap, Float);
            if (this.item == null) {
                var26 = null;
            } else {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam438):
                            var6 = enumParam438;
                        case Active(enumParam439):
                            var6 = enumParam439;
                        case Talisman(enumParam440):
                            var6 = enumParam440;
                        case BagItem(enumParam441):
                            var6 = enumParam441;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam442):
                            var6 = enumParam442;
                        case PreciousLoot(enumParam443):
                            var6 = enumParam443;
                        case Meta(enumParam444):
                            var6 = enumParam444;
                        case Perk(enumParam445):
                            var6 = enumParam445;
                        case Skin(enumParam446):
                            var6 = enumParam446;
                        case Head(enumParam447):
                            var6 = enumParam447;
                        case Aspect(enumParam448):
                            var6 = enumParam448;
                        case BossRushStatueUnlock(enumParam449):
                            var6 = enumParam449;
                    }
                    item6._itemData = dataItem4.byId.get(var6);
                }
                var26 = (cast item6._itemData);
            }
            var propsPrct2: Float = cast(var26.props.prct, Float);
            if (var109 < commonPropsScaledValueCap) {
                prctOfLifeToReduce = commonPropsScaledValueCap;
            } else {
                if (propsPrct2 < var109) {
                    prctOfLifeToReduce = propsPrct2;
                } else {
                    prctOfLifeToReduce = var109;
                }
            }
            var var168: Int = Std.int(this.owner.life - this.owner.maxLife * prctOfLifeToReduce);
            var ownerMaxLife: Int = this.owner.maxLife;
            if (var168 < 1) {
                newLife = 1;
            } else {
                if (ownerMaxLife < var168) {
                    newLife = ownerMaxLife;
                } else {
                    newLife = var168;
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
                var38 = null;
            } else {
                item7 = this.item;
                if (item7._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam450):
                            var6 = enumParam450;
                        case Active(enumParam451):
                            var6 = enumParam451;
                        case Talisman(enumParam452):
                            var6 = enumParam452;
                        case BagItem(enumParam453):
                            var6 = enumParam453;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam454):
                            var6 = enumParam454;
                        case PreciousLoot(enumParam455):
                            var6 = enumParam455;
                        case Meta(enumParam456):
                            var6 = enumParam456;
                        case Perk(enumParam457):
                            var6 = enumParam457;
                        case Skin(enumParam458):
                            var6 = enumParam458;
                        case Head(enumParam459):
                            var6 = enumParam459;
                        case Aspect(enumParam460):
                            var6 = enumParam460;
                        case BossRushStatueUnlock(enumParam461):
                            var6 = enumParam461;
                    }
                    item7._itemData = dataItem5.byId.get(var6);
                }
                var38 = (cast item7._itemData);
            }
            owner5.setAffectS(28, cast(var38.props.duration, Float));
            var owner2: Entity = this.owner;
            if (this.item == null) {
                var41 = null;
            } else {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem6 = Data.item;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(enumParam462):
                            var6 = enumParam462;
                        case Active(enumParam463):
                            var6 = enumParam463;
                        case Talisman(enumParam464):
                            var6 = enumParam464;
                        case BagItem(enumParam465):
                            var6 = enumParam465;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam466):
                            var6 = enumParam466;
                        case PreciousLoot(enumParam467):
                            var6 = enumParam467;
                        case Meta(enumParam468):
                            var6 = enumParam468;
                        case Perk(enumParam469):
                            var6 = enumParam469;
                        case Skin(enumParam470):
                            var6 = enumParam470;
                        case Head(enumParam471):
                            var6 = enumParam471;
                        case Aspect(enumParam472):
                            var6 = enumParam472;
                        case BossRushStatueUnlock(enumParam473):
                            var6 = enumParam473;
                    }
                    item8._itemData = dataItem6.byId.get(var6);
                }
                var41 = (cast item8._itemData);
            }
            owner2.setAffectS(78, cast(var41.props.duration2, Float));
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            if (this.item == null) {
                var45 = null;
            } else {
                item9 = this.item;
                if (item9._itemData == null) {
                    dataItem7 = Data.item;
                    kind8 = item9.kind;
                    switch (kind8) {
                        case Weapon(enumParam474):
                            var6 = enumParam474;
                        case Active(enumParam475):
                            var6 = enumParam475;
                        case Talisman(enumParam476):
                            var6 = enumParam476;
                        case BagItem(enumParam477):
                            var6 = enumParam477;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam478):
                            var6 = enumParam478;
                        case PreciousLoot(enumParam479):
                            var6 = enumParam479;
                        case Meta(enumParam480):
                            var6 = enumParam480;
                        case Perk(enumParam481):
                            var6 = enumParam481;
                        case Skin(enumParam482):
                            var6 = enumParam482;
                        case Head(enumParam483):
                            var6 = enumParam483;
                        case Aspect(enumParam484):
                            var6 = enumParam484;
                        case BossRushStatueUnlock(enumParam485):
                            var6 = enumParam485;
                    }
                    item9._itemData = dataItem7.byId.get(var6);
                }
                var45 = (cast item9._itemData);
            }
            cd2._setF(245366784, cast(var45.props.duration2, Float) * cd3.baseFps, false);
            if (this.item.hasAffix("EternalHunger")) {
                cd4 = this.cd;
                cd5 = this.cd;
                if (this.item == null) {
                    var290 = null;
                } else {
                    item10 = this.item;
                    if (item10._itemData == null) {
                        dataItem8 = Data.item;
                        kind9 = item10.kind;
                        switch (kind9) {
                            case Weapon(enumParam486):
                                var6 = enumParam486;
                            case Active(enumParam487):
                                var6 = enumParam487;
                            case Talisman(enumParam488):
                                var6 = enumParam488;
                            case BagItem(enumParam489):
                                var6 = enumParam489;
                            case __D_Passive:
                                var6 = null;
                            case Consumable(enumParam490):
                                var6 = enumParam490;
                            case PreciousLoot(enumParam491):
                                var6 = enumParam491;
                            case Meta(enumParam492):
                                var6 = enumParam492;
                            case Perk(enumParam493):
                                var6 = enumParam493;
                            case Skin(enumParam494):
                                var6 = enumParam494;
                            case Head(enumParam495):
                                var6 = enumParam495;
                            case Aspect(enumParam496):
                                var6 = enumParam496;
                            case BossRushStatueUnlock(enumParam497):
                                var6 = enumParam497;
                        }
                        item10._itemData = dataItem8.byId.get(var6);
                    }
                    var290 = (cast item10._itemData);
                }
                cd4._setF(243269632, cast(var290.props.duration2, Float) * cd5.baseFps, false);
            }
            Boot.ME.slowMo(1.0, 0.5, null, null);
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames2: Float = super.secToFrames(0.2);
            if (secToFrames2 > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames2;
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
            var var59: Float = (get2 == null ? 0.0 : get2.frames);
            cd3._setF(245366784, (var59 / (cast this.owner : en.Hero).cd.baseFps + cast(affInf.props.duration, Float)) * cd2.baseFps, false);
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(243269632);
            var var98: Float = (get4 == null ? 0.0 : get4.frames);
            cd4._setF(243269632, (var98 / this.cd.baseFps + cast(affInf.props.duration, Float)) * cd5.baseFps, false);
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
