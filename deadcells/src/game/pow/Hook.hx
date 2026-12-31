// This file has been completely decompiled.
package pow;

import libs.Cooldown;
import libs.Cooldown.CdInst;

class Hook extends Power {
    public var chains: Array<tool.HookChain>;
    public var hookedEntity: Entity;
    public var hasReachedSomething: Bool = false;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        this.chains = ([] : Array<tool.HookChain>);
        if (this.item.hasAffix("Octavio")) {
            this.launchChain(-owner.dir);
        }
        this.launchChain(owner.dir);
    }

    public function launchChain(dir: Int): Void {
        var hookSource: pow.Hook.HookSource = new pow.Hook.HookSource(this.owner);
        hookSource.init();
        var itemData: Rows.ItemRow2;
        var kind: tool.InventItemKind;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                kind = item11.kind;
                switch (kind) {
                    case Weapon(enumParam89):
                        enumParam = enumParam89;
                    case Active(enumParam90):
                        enumParam = enumParam90;
                    case Talisman(enumParam91):
                        enumParam = enumParam91;
                    case BagItem(enumParam92):
                        enumParam = enumParam92;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam93):
                        enumParam = enumParam93;
                    case PreciousLoot(enumParam94):
                        enumParam = enumParam94;
                    case Meta(enumParam95):
                        enumParam = enumParam95;
                    case Perk(enumParam96):
                        enumParam = enumParam96;
                    case Skin(enumParam97):
                        enumParam = enumParam97;
                    case Head(enumParam98):
                        enumParam = enumParam98;
                    case Aspect(enumParam99):
                        enumParam = enumParam99;
                    case BossRushStatueUnlock(enumParam100):
                        enumParam = enumParam100;
                }
                item11._itemData = dataItem9.byId.get(enumParam);
            }
            itemData = (cast item11._itemData);
        }
        var chain: tool.HookChain = new tool.HookChain(hookSource, "hookChain", "kunai", (cast(itemData.props.distance, Float) + 1.0) * 24.0, (cast this.listOfHookableEntities : Void -> Array<Entity>));
        chain.item = this.item;
        (cast this.owner : en.Hero).lockControlsS(3.0);
        super.setDurationS(3.0);
        (cast this.owner : en.Hero).spr.get_anim().play("throw", null, null);
        (cast this.owner : en.Hero).cancelVelocities();
        (cast this.owner : en.Hero).airControl();
        this.owner.setAffectS(4, 0.4);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, 1, this.owner.getRelevantTierFor(this.item));
        a.useItemAffixes(this.item);
        a.addTag(14);
        a.addTag(12);
        chain.onHook = (this_) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var itemData2: Rows.ItemRow2;
        var enumParam2: String;
        var item11: Rows.ItemRow2;
        var cdInst2: tool.Cooldown.ToolCdInst;
        var cdInst3: CdInst;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var itemData5: Rows.ItemRow2;
        var itemData6: Rows.ItemRow2;
        var bonus: Float;
        var itemData7: Rows.ItemRow2;
        var itemData8: Rows.ItemRow2;
        this.hookedEntity = this_;
        this.hasReachedSomething = true;
        if (this_.getDiminishingFactor(20, 4, 8, null) > 0.0) {
            var stunDuration: Float = 0.2 * this_.getDiminishingFactor(37, 1, 3, null);
            this_.cd._setF(1717567488, stunDuration * this_.cd.baseFps, false);
            this_.cancelVelocities();
            this_.bump((chain.dir * 0.2), 0.0, null);
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    switch (item3.kind) {
                        case Weapon(enumParam414):
                            enumParam2 = enumParam414;
                        case Active(enumParam415):
                            enumParam2 = enumParam415;
                        case Talisman(enumParam416):
                            enumParam2 = enumParam416;
                        case BagItem(enumParam417):
                            enumParam2 = enumParam417;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam418):
                            enumParam2 = enumParam418;
                        case PreciousLoot(enumParam419):
                            enumParam2 = enumParam419;
                        case Meta(enumParam420):
                            enumParam2 = enumParam420;
                        case Perk(enumParam421):
                            enumParam2 = enumParam421;
                        case Skin(enumParam422):
                            enumParam2 = enumParam422;
                        case Head(enumParam423):
                            enumParam2 = enumParam423;
                        case Aspect(enumParam424):
                            enumParam2 = enumParam424;
                        case BossRushStatueUnlock(enumParam425):
                            enumParam2 = enumParam425;
                    }
                    item3._itemData = dataItem.byId.get(enumParam2);
                }
                itemData2 = (cast item3._itemData);
            }
            this_.setAffectS(9, (cast(itemData2.props.duration, Float) * this_.getDiminishingFactor(21, 1, 5, null)));
            this_.setAffectS(8, stunDuration);
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            if (this.item == null) {
                item11 = null;
            } else {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    switch (item4.kind) {
                        case Weapon(enumParam426):
                            enumParam2 = enumParam426;
                        case Active(enumParam427):
                            enumParam2 = enumParam427;
                        case Talisman(enumParam428):
                            enumParam2 = enumParam428;
                        case BagItem(enumParam429):
                            enumParam2 = enumParam429;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam430):
                            enumParam2 = enumParam430;
                        case PreciousLoot(enumParam431):
                            enumParam2 = enumParam431;
                        case Meta(enumParam432):
                            enumParam2 = enumParam432;
                        case Perk(enumParam433):
                            enumParam2 = enumParam433;
                        case Skin(enumParam434):
                            enumParam2 = enumParam434;
                        case Head(enumParam435):
                            enumParam2 = enumParam435;
                        case Aspect(enumParam436):
                            enumParam2 = enumParam436;
                        case BossRushStatueUnlock(enumParam437):
                            enumParam2 = enumParam437;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam2);
                }
                item11 = (cast item4._itemData);
            }
            cd3._setF(-1977614336, cast(item11.props.castTime, Float) * cd4.baseFps, false);
        } else {
            chain.cd._setCd(637534208, 0.1 * chain.cd.baseFps, false, null);
        }
        var tier: Int = this.owner.getRelevantTierFor(this.item);
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (item5.kind) {
                    case Weapon(enumParam438):
                        enumParam2 = enumParam438;
                    case Active(enumParam439):
                        enumParam2 = enumParam439;
                    case Talisman(enumParam440):
                        enumParam2 = enumParam440;
                    case BagItem(enumParam441):
                        enumParam2 = enumParam441;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam442):
                        enumParam2 = enumParam442;
                    case PreciousLoot(enumParam443):
                        enumParam2 = enumParam443;
                    case Meta(enumParam444):
                        enumParam2 = enumParam444;
                    case Perk(enumParam445):
                        enumParam2 = enumParam445;
                    case Skin(enumParam446):
                        enumParam2 = enumParam446;
                    case Head(enumParam447):
                        enumParam2 = enumParam447;
                    case Aspect(enumParam448):
                        enumParam2 = enumParam448;
                    case BossRushStatueUnlock(enumParam449):
                        enumParam2 = enumParam449;
                }
                item5._itemData = dataItem3.byId.get(enumParam2);
            }
            itemData3 = (cast item5._itemData);
        }
        var propsPrct: Null<Float> = itemData3.props.prct;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (item6.kind) {
                    case Weapon(enumParam450):
                        enumParam2 = enumParam450;
                    case Active(enumParam451):
                        enumParam2 = enumParam451;
                    case Talisman(enumParam452):
                        enumParam2 = enumParam452;
                    case BagItem(enumParam453):
                        enumParam2 = enumParam453;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam454):
                        enumParam2 = enumParam454;
                    case PreciousLoot(enumParam455):
                        enumParam2 = enumParam455;
                    case Meta(enumParam456):
                        enumParam2 = enumParam456;
                    case Perk(enumParam457):
                        enumParam2 = enumParam457;
                    case Skin(enumParam458):
                        enumParam2 = enumParam458;
                    case Head(enumParam459):
                        enumParam2 = enumParam459;
                    case Aspect(enumParam460):
                        enumParam2 = enumParam460;
                    case BossRushStatueUnlock(enumParam461):
                        enumParam2 = enumParam461;
                }
                item6._itemData = dataItem4.byId.get(enumParam2);
            }
            itemData4 = (cast item6._itemData);
        }
        var value2: Float = cast(propsPrct, Float) + cast(itemData4.commonProps.customScaling, Float) * (tier - 1);
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (item7.kind) {
                    case Weapon(enumParam462):
                        enumParam2 = enumParam462;
                    case Active(enumParam463):
                        enumParam2 = enumParam463;
                    case Talisman(enumParam464):
                        enumParam2 = enumParam464;
                    case BagItem(enumParam465):
                        enumParam2 = enumParam465;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam466):
                        enumParam2 = enumParam466;
                    case PreciousLoot(enumParam467):
                        enumParam2 = enumParam467;
                    case Meta(enumParam468):
                        enumParam2 = enumParam468;
                    case Perk(enumParam469):
                        enumParam2 = enumParam469;
                    case Skin(enumParam470):
                        enumParam2 = enumParam470;
                    case Head(enumParam471):
                        enumParam2 = enumParam471;
                    case Aspect(enumParam472):
                        enumParam2 = enumParam472;
                    case BossRushStatueUnlock(enumParam473):
                        enumParam2 = enumParam473;
                }
                item7._itemData = dataItem5.byId.get(enumParam2);
            }
            itemData5 = (cast item7._itemData);
        }
        var propsPrct2: Float = cast(itemData5.props.prct, Float);
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (item8.kind) {
                    case Weapon(enumParam474):
                        enumParam2 = enumParam474;
                    case Active(enumParam475):
                        enumParam2 = enumParam475;
                    case Talisman(enumParam476):
                        enumParam2 = enumParam476;
                    case BagItem(enumParam477):
                        enumParam2 = enumParam477;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam478):
                        enumParam2 = enumParam478;
                    case PreciousLoot(enumParam479):
                        enumParam2 = enumParam479;
                    case Meta(enumParam480):
                        enumParam2 = enumParam480;
                    case Perk(enumParam481):
                        enumParam2 = enumParam481;
                    case Skin(enumParam482):
                        enumParam2 = enumParam482;
                    case Head(enumParam483):
                        enumParam2 = enumParam483;
                    case Aspect(enumParam484):
                        enumParam2 = enumParam484;
                    case BossRushStatueUnlock(enumParam485):
                        enumParam2 = enumParam485;
                }
                item8._itemData = dataItem6.byId.get(enumParam2);
            }
            itemData6 = (cast item8._itemData);
        }
        var commonPropsScaledValueCap: Float = cast(itemData6.commonProps.scaledValueCap, Float);
        if (value2 < propsPrct2) {
            bonus = propsPrct2;
        } else {
            if (commonPropsScaledValueCap < value2) {
                bonus = commonPropsScaledValueCap;
            } else {
                bonus = value2;
            }
        }
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (item9.kind) {
                    case Weapon(enumParam486):
                        enumParam2 = enumParam486;
                    case Active(enumParam487):
                        enumParam2 = enumParam487;
                    case Talisman(enumParam488):
                        enumParam2 = enumParam488;
                    case BagItem(enumParam489):
                        enumParam2 = enumParam489;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam490):
                        enumParam2 = enumParam490;
                    case PreciousLoot(enumParam491):
                        enumParam2 = enumParam491;
                    case Meta(enumParam492):
                        enumParam2 = enumParam492;
                    case Perk(enumParam493):
                        enumParam2 = enumParam493;
                    case Skin(enumParam494):
                        enumParam2 = enumParam494;
                    case Head(enumParam495):
                        enumParam2 = enumParam495;
                    case Aspect(enumParam496):
                        enumParam2 = enumParam496;
                    case BossRushStatueUnlock(enumParam497):
                        enumParam2 = enumParam497;
                }
                item9._itemData = dataItem7.byId.get(enumParam2);
            }
            itemData7 = (cast item9._itemData);
        }
        this_.setAffectS(113, cast(itemData7.props.duration2, Float), bonus, null);
        if (Std.is(this_.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
            (cast this_.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(113, cast this.item.affixes);
        }
        if (this.item == null) {
            itemData8 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (item10.kind) {
                    case Weapon(enumParam498):
                        enumParam2 = enumParam498;
                    case Active(enumParam499):
                        enumParam2 = enumParam499;
                    case Talisman(enumParam500):
                        enumParam2 = enumParam500;
                    case BagItem(enumParam501):
                        enumParam2 = enumParam501;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam502):
                        enumParam2 = enumParam502;
                    case PreciousLoot(enumParam503):
                        enumParam2 = enumParam503;
                    case Meta(enumParam504):
                        enumParam2 = enumParam504;
                    case Perk(enumParam505):
                        enumParam2 = enumParam505;
                    case Skin(enumParam506):
                        enumParam2 = enumParam506;
                    case Head(enumParam507):
                        enumParam2 = enumParam507;
                    case Aspect(enumParam508):
                        enumParam2 = enumParam508;
                    case BossRushStatueUnlock(enumParam509):
                        enumParam2 = enumParam509;
                }
                item10._itemData = dataItem8.byId.get(enumParam2);
            }
            itemData8 = (cast item10._itemData);
        }
        this_.setAffectS(9, (cast(itemData8.props.lock, Float) * this_.getDiminishingFactor(21, 3, 10, null)));
        return;
    };
        chain.onRetractComplete = (this_) -> {
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this_ && this.hookedEntity != null) {
            var hookedEntity: Entity = this.hookedEntity;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    switch (item3.kind) {
                        case Weapon(enumParam53):
                            enumParam = enumParam53;
                        case Active(enumParam54):
                            enumParam = enumParam54;
                        case Talisman(enumParam55):
                            enumParam = enumParam55;
                        case BagItem(enumParam56):
                            enumParam = enumParam56;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam57):
                            enumParam = enumParam57;
                        case PreciousLoot(enumParam58):
                            enumParam = enumParam58;
                        case Meta(enumParam59):
                            enumParam = enumParam59;
                        case Perk(enumParam60):
                            enumParam = enumParam60;
                        case Skin(enumParam61):
                            enumParam = enumParam61;
                        case Head(enumParam62):
                            enumParam = enumParam62;
                        case Aspect(enumParam63):
                            enumParam = enumParam63;
                        case BossRushStatueUnlock(enumParam64):
                            enumParam = enumParam64;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            hookedEntity.setAffectS(8, cast(itemData.props.duration, Float) * this.hookedEntity.getDiminishingFactor(4, 1, 5, null));
        }
        this.hookedEntity = null;
        this.destroyChain(chain);
        return;
    };
        chain.onRetractStart = () -> {
        if (chain.hooked == null) {
            this.destroyChain(chain);
        }
        return;
    };
        chain.onUpdateCb = () -> {
        var itemData: Float;
        var owner: en.Hero = (cast this.owner : en.Hero);
        if (hookSource == null) {
            itemData = 99999.0;
        } else {
            var value: Float = (owner.cx + owner.xr) * 24.0;
            var value3: Float = (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5;
            var value4: Float = (hookSource.cx + hookSource.xr) * 24.0;
            var itemData6: Float = (hookSource.cy + hookSource.yr) * 24.0 - hookSource.hei * 0.5;
            itemData = Math.sqrt((value - value4) * (value - value4) + (value3 - itemData6) * (value3 - itemData6));
        }
        if (itemData > 36.0) {
            chain.visible = false;
        }
        return;
    };
        chain.onReachWall = () -> {
        var flag: Bool;
        var flag2: Bool;
        this.hasReachedSomething = true;
        if (this.owner._level != null) {
            var kind: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (kind != null) {
                        flag = infosFlagsProps.gameplayFlags & 1 << cast(kind, Int) != 0;
                    } else {
                        if (null != null) {
                            flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            flag2 = !flag;
        } else {
            flag2 = true;
        }
        if (flag2) {
            return;
        }
        for (entity in this.owner._level.listCurrentQuadElements) {
            if ((entity.cx == Std.int((chain.owner.get_shootX() + (chain.dir * chain.maxChainLength) * chain.ratio) / 24.0) && entity.cy == Std.int(chain.owner.get_shootY() / 24.0))) {
                tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), 1, null, entity);
                var closeDir: Int = ((chain.owner.get_shootY() * 0.041666666666666664) % 1.0 <= 0.3 ? -1 : ((chain.owner.get_shootY() * 0.041666666666666664) % 1.0 >= 0.7 ? 1 : 0));
                if (closeDir != 0) {
                    for (nearEntity in this.owner._level.listCurrentQuadElements) {
                        if (nearEntity.cx == Std.int((chain.owner.get_shootX() + ((chain.dir : Float) * chain.maxChainLength : Float) * chain.ratio) / 24.0) && nearEntity.cy == Std.int(chain.owner.get_shootY() / 24.0) + closeDir) {
                            tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), 1, null, nearEntity);
                            break;
                        }
                    }
                }
                break;
            }
        }
        return;
    };
        chain.onReachNothing = function() {
        if (!this.hasReachedSomething) {
            (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
        }
    };
        chain.launch(a, dir);
        this.chains.push(chain);
    }

    public function destroyChain(chain: tool.HookChain): Void {
        chain.destroyed = true;
        for (c in this.chains) {
            if (!c.destroyed) {
                return;
            }
        }
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                super.onEnd();
            }
        }
    }

    public function listOfHookableEntities(): Array<en.Mob> {
        var self = this;
        return [for (mob in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>))
            if (mob._team != (cast self.owner : en.Hero)._team) mob];
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "unlock") {
            (cast this.owner : en.Hero).unlockControls();
        }
    }

    public override function onDispose(): Void {
        var owner: Entity = this.owner;
        if (owner.life > 0 && !owner.destroyed) {
            (cast this.owner : en.Hero).unlockControls();
        }
        super.onDispose();
        for (chain in this.chains) {
            if (chain != null && !chain.destroyed) {
                chain.destroyed = true;
            }
        }
        this.chains = null;
    }
}

class HookSource extends Entity {
    @:generated public static var __eclids: Array<Int> = [55318, 38538];

    public function new(source: Entity) {
        super(source._level, source.cx, source.cy);
        var dir: Int = (source.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.hei = source.hei;
        this.radius = source.radius;
        super.set_targetable(false);
        this.bumpResistance = 1.0;
        super.disableAllPhysics();
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return pow.Hook.HookSource.__eclids;
    }
}
