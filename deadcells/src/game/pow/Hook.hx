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
            itemData = (cast item11.getItemData());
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
        chain.onHook = (e) -> {
        var itemData2: Rows.ItemRow2;
        var item11: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var itemData5: Rows.ItemRow2;
        var itemData6: Rows.ItemRow2;
        var bonus: Float;
        var itemData7: Rows.ItemRow2;
        var itemData8: Rows.ItemRow2;
        this.hookedEntity = e;
        this.hasReachedSomething = true;
        if (e.getDiminishingFactor(20, 4, 8, null) > 0.0) {
            var stunDuration: Float = 0.2 * e.getDiminishingFactor(37, 1, 3, null);
            e.cd.setS("skillHooked", stunDuration, false);
            e.cancelVelocities();
            e.bump((chain.dir * 0.2), 0.0, null);
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item3: tool.InventItem = this.item;
                itemData2 = (cast item3.getItemData());
            }
            e.setAffectS(9, (cast(itemData2.props.duration, Float) * e.getDiminishingFactor(21, 1, 5, null)));
            e.setAffectS(8, stunDuration);
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            if (this.item == null) {
                item11 = null;
            } else {
                var item4: tool.InventItem = this.item;
                item11 = (cast item4.getItemData());
            }
            cd3.setF("unlock", cast(item11.props.castTime, Float) * cd4.baseFps, false);
        } else {
            chain.cd.setS("maintaining", 0.1, true, null);
        }
        var tier: Int = this.owner.getRelevantTierFor(this.item);
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (cast item5.getItemData());
        }
        var propsPrct: Null<Float> = itemData3.props.prct;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (cast item6.getItemData());
        }
        var bonus2: Float = cast(propsPrct, Float) + cast(itemData4.commonProps.customScaling, Float) * (tier - 1);
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            itemData5 = (cast item7.getItemData());
        }
        var propsPrct2: Float = cast(itemData5.props.prct, Float);
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            itemData6 = (cast item8.getItemData());
        }
        var commonPropsScaledValueCap: Float = cast(itemData6.commonProps.scaledValueCap, Float);
        if (bonus2 < propsPrct2) {
            bonus = propsPrct2;
        } else {
            if (commonPropsScaledValueCap < bonus2) {
                bonus = commonPropsScaledValueCap;
            } else {
                bonus = bonus2;
            }
        }
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item9: tool.InventItem = this.item;
            itemData7 = (cast item9.getItemData());
        }
        e.setAffectS(113, cast(itemData7.props.duration2, Float), bonus, null);
        if (Std.is(e.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
            (cast e.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(113, cast this.item.affixes);
        }
        if (this.item == null) {
            itemData8 = null;
        } else {
            var item10: tool.InventItem = this.item;
            itemData8 = (cast item10.getItemData());
        }
        e.setAffectS(9, (cast(itemData8.props.lock, Float) * e.getDiminishingFactor(21, 3, 10, null)));
        return;
    };
        chain.onRetractComplete = (e) -> {
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (e && this.hookedEntity != null) {
            var hookedEntity: Entity = this.hookedEntity;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem = this.item;
                itemData = (cast item3.getItemData());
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
            var ownerX: Float = (owner.cx + owner.xr) * 24.0;
            var ownerCenterY: Float = (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5;
            var hookSourceX: Float = (hookSource.cx + hookSource.xr) * 24.0;
            var itemData6: Float = (hookSource.cy + hookSource.yr) * 24.0 - hookSource.hei * 0.5;
            itemData = Math.sqrt((ownerX - hookSourceX) * (ownerX - hookSourceX) + (ownerCenterY - itemData6) * (ownerCenterY - itemData6));
        }
        if (itemData > 36.0) {
            chain.visible = false;
        }
        return;
    };
        chain.onReachWall = () -> {
        var hasFlag: Bool;
        var flag2: Bool;
        this.hasReachedSomething = true;
        if (this.owner._level != null) {
            var kind: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                hasFlag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    hasFlag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (kind != null) {
                        hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(kind, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            hasFlag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            flag2 = !hasFlag;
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
        return [for (mob in (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>))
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
