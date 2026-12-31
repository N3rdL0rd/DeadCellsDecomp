// This file has been completely decompiled.
package pow;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class DiverseDeckElectro extends pow.DiverseDeck.DiverseDeckBase {
    public var ddLightningBalls: Array<en.DiverseDeckLightningBall> = ([] : Array<en.DiverseDeckLightningBall>);
    public var endLightningCount: Int = 0;
    public var legMaxOrbs: Int;
    public var posId: Int;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
    }

    public override function init(): Void {
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.add(this.onSkillActivated, null, null, null);
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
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
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        this.endLightningCount = Std.int(cast(itemData.props.count, Int));
        this.legMaxOrbs = Std.int(cast((cast Data.affix.byId.get("Upgraded_Elec") : Rows.AffixRow).props.count, Int));
        this.initBalls();
    }

    public override function onLevelChanged(lvl: pr.Level): Void {
        super.onLevelChanged(lvl);
        this.initBalls();
    }

    public function initBalls(): Void {
        var itemData;
        var item: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var diverseDeckLightningBall: en.DiverseDeckLightningBall;
        if (this.ddLightningBalls.length < this.endLightningCount) {
            var audioTmp = this.owner._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/orb_slaythespire.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
        for (dd in this.ddLightningBalls) {
            dd.destroy();
        }
        this.ddLightningBalls = ([] : Array<en.DiverseDeckLightningBall>);
        var endLightningCount: Int = this.endLightningCount;
        for (i in 0...endLightningCount) {
            var ddLightningBalls: Array<en.DiverseDeckLightningBall>;
            ddLightningBalls = cast this.ddLightningBalls;
            var level2: pr.Level;
            level2 = this.owner._level;
            var ownerCx: Int;
            ownerCx = this.owner.cx;
            var ownerCy: Int;
            ownerCy = this.owner.cy;
            if (this.item == null) {
                itemData = null;
            } else {
                item = this.item;
                if (item._itemData == null) {
                    dataItem = Data.item;
                    kind = item.kind;
                    switch (kind) {
                        case Weapon(enumParam77):
                            enumParam = enumParam77;
                        case Active(enumParam78):
                            enumParam = enumParam78;
                        case Talisman(enumParam79):
                            enumParam = enumParam79;
                        case BagItem(enumParam80):
                            enumParam = enumParam80;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam81):
                            enumParam = enumParam81;
                        case PreciousLoot(enumParam82):
                            enumParam = enumParam82;
                        case Meta(enumParam83):
                            enumParam = enumParam83;
                        case Perk(enumParam84):
                            enumParam = enumParam84;
                        case Skin(enumParam85):
                            enumParam = enumParam85;
                        case Head(enumParam86):
                            enumParam = enumParam86;
                        case Aspect(enumParam87):
                            enumParam = enumParam87;
                        case BossRushStatueUnlock(enumParam88):
                            enumParam = enumParam88;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = item._itemData;
            }
            diverseDeckLightningBall = new en.DiverseDeckLightningBall(level2, ownerCx, ownerCy, cast(itemData.props.ang, Float) / this.endLightningCount * (i + 1), this);
            diverseDeckLightningBall.init();
            ddLightningBalls.push(diverseDeckLightningBall);
        }
    }

    public override function doPassive(): Void {
        super.doPassive();
        this.endLightningCount++;
        this.initBalls();
    }

    public override function doActive(): Void {
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var cdInst: tool.Cooldown.ToolCdInst;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam59):
                        enumParam = enumParam59;
                    case Active(enumParam60):
                        enumParam = enumParam60;
                    case Talisman(enumParam61):
                        enumParam = enumParam61;
                    case BagItem(enumParam62):
                        enumParam = enumParam62;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam63):
                        enumParam = enumParam63;
                    case PreciousLoot(enumParam64):
                        enumParam = enumParam64;
                    case Meta(enumParam65):
                        enumParam = enumParam65;
                    case Perk(enumParam66):
                        enumParam = enumParam66;
                    case Skin(enumParam67):
                        enumParam = enumParam67;
                    case Head(enumParam68):
                        enumParam = enumParam68;
                    case Aspect(enumParam69):
                        enumParam = enumParam69;
                    case BossRushStatueUnlock(enumParam70):
                        enumParam = enumParam70;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        cd2._setF(480247808, cast(itemData.props.tick, Float) * cd3.baseFps, false);
        super.doActive();
    }

    public override function kill(onActive: Bool): Void {
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        if (this.item.posID != -1) {
            this.posId = this.item.posID;
        }
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam54):
                        enumParam = enumParam54;
                    case Active(enumParam55):
                        enumParam = enumParam55;
                    case Talisman(enumParam56):
                        enumParam = enumParam56;
                    case BagItem(enumParam57):
                        enumParam = enumParam57;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam58):
                        enumParam = enumParam58;
                    case PreciousLoot(enumParam59):
                        enumParam = enumParam59;
                    case Meta(enumParam60):
                        enumParam = enumParam60;
                    case Perk(enumParam61):
                        enumParam = enumParam61;
                    case Skin(enumParam62):
                        enumParam = enumParam62;
                    case Head(enumParam63):
                        enumParam = enumParam63;
                    case Aspect(enumParam64):
                        enumParam = enumParam64;
                    case BossRushStatueUnlock(enumParam65):
                        enumParam = enumParam65;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        super.setDurationS(cast(itemData.props.tick, Float) * (this.endLightningCount + 1));
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.remove(this.onSkillActivated);
        for (dd in this.ddLightningBalls) {
            dd.destroy();
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var itemData;
        var item: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var value: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var enumParam: String = "lightning";
        if (k == "lightning") {
            this.endLightningCount--;
            if (this.endLightningCount > 0) {
                cd2 = this.cd;
                cd3 = this.cd;
                if (this.item == null) {
                    itemData = null;
                } else {
                    item = this.item;
                    if (item._itemData == null) {
                        dataItem = Data.item;
                        kind = item.kind;
                        switch (kind) {
                            case Weapon(enumParam65):
                                enumParam = enumParam65;
                            case Active(enumParam66):
                                enumParam = enumParam66;
                            case Talisman(enumParam67):
                                enumParam = enumParam67;
                            case BagItem(enumParam68):
                                enumParam = enumParam68;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam69):
                                enumParam = enumParam69;
                            case PreciousLoot(enumParam70):
                                enumParam = enumParam70;
                            case Meta(enumParam71):
                                enumParam = enumParam71;
                            case Perk(enumParam72):
                                enumParam = enumParam72;
                            case Skin(enumParam73):
                                enumParam = enumParam73;
                            case Head(enumParam74):
                                enumParam = enumParam74;
                            case Aspect(enumParam75):
                                enumParam = enumParam75;
                            case BossRushStatueUnlock(enumParam76):
                                enumParam = enumParam76;
                        }
                        item._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = item._itemData;
                }
                cd2._setF(480247808, cast(itemData.props.tick, Float) * cd3.baseFps, false);
            }
            this.lightning();
        }
    }

    public function lightning(): Void {
        var itemData;
        var item4: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var cd2: tool.Cooldown;
        var e: en.Mob = super.getBestClosestTarget();
        if (e != null) {
            var owner: en.Hero = (cast this.owner : en.Hero);
            var item3: tool.InventItem = this.item;
            if (this.item == null) {
                itemData = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem = Data.item;
                    kind = item4.kind;
                    switch (kind) {
                        case Weapon(enumParam93):
                            enumParam = enumParam93;
                        case Active(enumParam94):
                            enumParam = enumParam94;
                        case Talisman(enumParam95):
                            enumParam = enumParam95;
                        case BagItem(enumParam96):
                            enumParam = enumParam96;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam97):
                            enumParam = enumParam97;
                        case PreciousLoot(enumParam98):
                            enumParam = enumParam98;
                        case Meta(enumParam99):
                            enumParam = enumParam99;
                        case Perk(enumParam100):
                            enumParam = enumParam100;
                        case Skin(enumParam101):
                            enumParam = enumParam101;
                        case Head(enumParam102):
                            enumParam = enumParam102;
                        case Aspect(enumParam103):
                            enumParam = enumParam103;
                        case BossRushStatueUnlock(enumParam104):
                            enumParam = enumParam104;
                    }
                    item4._itemData = dataItem.byId.get(enumParam);
                }
                itemData = item4._itemData;
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item3, itemData.props.power2);
            atk.dmgType = DamageType.Electricity;
            atk.addTag(7);
            atk.addTag(2);
            atk.addTag(14);
            tool.atk.AttackUtils.hit(atk, e);
            var n: Null<Int> = 1;
            var flag: Null<Bool> = true;
            if (flag == null) {
                flag = false;
            }
            if (n == null) {
                n = 99999;
            }
            var p: HSprite = new HSprite(Assets.fxWeapon, "fxThunderSTS", 0, null);
            if (null != null) {
                null.addChild(p);
            }
            var pPivot: SpritePivot = p.pivot;
            pPivot.centerFactorX = 0.0;
            pPivot.centerFactorY = 0.0;
            pPivot.usingFactor = true;
            pPivot.isUndefined = false;
            if (null != null) {
                p.smooth = null;
            }
            p.get_anim().play("fxThunderSTS", n, null);
            if (cast(flag, Bool)) {
                p.get_anim().killAfterPlay();
            }
            var headX: Float = e.get_headX();
            var headY: Float = e.get_headY();
            p.x = headX;
            p.y = headY;
            var pPivot2: SpritePivot = p.pivot;
            pPivot2.centerFactorX = 0.5;
            pPivot2.centerFactorY = 0.5;
            pPivot2.usingFactor = true;
            pPivot2.isUndefined = false;
            this.owner._level.scroller.addChildAt(p, Const.DP_FOREGROUND);
            (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.posId);
            if (!atk.isSuccess()) {
                cd2 = this.cd;
                cd2._unsetK(480247808);
            }
        }
    }

    public function onSkillActivated(k: String, id: Int): Void {
        var flag: Bool;
        if ((cast this.owner : en.Hero).inventory.getActiveOn(id) != this.item) {
            var endLightningCount: Int = this.endLightningCount;
            var legMaxOrbs: Int;
            if (this.item.hasAffix("Legendary")) {
                legMaxOrbs = this.legMaxOrbs;
            } else {
                var itemData;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item: tool.InventItem = this.item;
                    if (item._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind: tool.InventItemKind;
                        kind = item.kind;
                        var enumParam: String;
                        switch (kind) {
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
                        item._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = item._itemData;
                }
                legMaxOrbs = Std.int(cast(itemData.props.limit, Float));
            }
            flag = endLightningCount < legMaxOrbs;
        } else {
            flag = false;
        }
        if (flag && !Cdb.itemHasTag(Data.item.byId.get(k), "ShortCooldown")) {
            this.doPassive();
        }
    }

    public override function onDispose(): Void {
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.remove(this.onSkillActivated);
    }
}
