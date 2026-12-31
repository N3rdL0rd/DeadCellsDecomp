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
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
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
                itemData = item.getItemData();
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
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        cd2._setF(480247808, cast(itemData.props.tick, Float) * cd3.baseFps, false);
        super.doActive();
    }

    public override function kill(onActive: Bool): Void {
        var itemData;
        if (this.item.posID != -1) {
            this.posId = this.item.posID;
        }
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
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
                    itemData = item.getItemData();
                }
                cd2._setF(480247808, cast(itemData.props.tick, Float) * cd3.baseFps, false);
            }
            this.lightning();
        }
    }

    public function lightning(): Void {
        var itemData;
        var item4: tool.InventItem;
        var cd2: tool.Cooldown;
        var e: en.Mob = super.getBestClosestTarget();
        if (e != null) {
            var owner: en.Hero = (cast this.owner : en.Hero);
            var item3: tool.InventItem = this.item;
            if (this.item == null) {
                itemData = null;
            } else {
                item4 = this.item;
                itemData = item4.getItemData();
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
                    itemData = item.getItemData();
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
