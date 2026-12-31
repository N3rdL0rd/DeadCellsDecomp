// This file has been completely decompiled.
package en;

import tool.Cooldown.Weapon;

class DiverseDeckLightningBall extends Entity {
    @:generated public static var __eclids: Array<Int> = [16202, 38538];

    public var lastAng: Float = 0.0;
    public var angStep: Float = Math.PI / 34.0;
    public var power: pow.DiverseDeck.DiverseDeckBase;

    public function new(lvl: pr.Level, x: Int, y: Int, baseAng: Float = 0.0, power: pow.DiverseDeck.DiverseDeckBase) {
        super(lvl, x, y);
        this.power = power;
        this.lastAng = baseAng;
        super.initLife(10000.0, null);
        super.disableAllPhysics(true);
        this.frict = 0.7;
        this.hei = 16.799999999999997;
        this.radius = 16.32;
        super.set_team(this._level.teamHero);
        super.setAffectS(73, 99999.0);
        this.isAlwaysUpdated = true;
        this.colLayer = 64;
    }

    public function get_parentHero(): en.Hero {
        return (cast this.power.owner : en.Hero);
    }

    public override function init(): Void {
        super.init();
        super.disableAllPhysics(true);
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.fxWeapon, "fxOrbeSTS", 0.5, 0.5, Const.DP_FOREGROUND, false, null, null);
        super.set_easeSpritePos(true);
        this.spr.get_anim().registerStateAnim("fxOrbeSTS", 0, cast 1, () -> true, true, null);
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var dir: Int = (this.get_parentHero().dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
    }

    public override function postUpdate(): Void {
        var value: Float;
        var itemData: Rows.ItemRow2;
        var value2: Float;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        super.postUpdate();
        this.dx = this.dy = 0.0;
        var rtBatchAngle = this;
        var lastAng: Float = rtBatchAngle.lastAng;
        var angStep: Float = this.angStep;
        var power4: pow.DiverseDeck.DiverseDeckBase = this.power;
        var itemData4: Rows.ItemRow2;
        if (power4.item == null) {
            itemData4 = null;
        } else {
            var item3: tool.InventItem = power4.item;
            itemData4 = (cast item3.getItemData());
        }
        rtBatchAngle.lastAng = lastAng + angStep * cast(itemData4.props.speed, Float) * super.get_tmod();
        var parentHero: en.Hero = this.get_parentHero();
        if (parentHero.spr != null) {
            value = parentHero.spr.x;
        } else {
            value = (parentHero.cx + parentHero.xr) * 24.0;
        }
        var power5: pow.DiverseDeck.DiverseDeckBase = this.power;
        if (power5.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = power5.item;
            itemData = (cast item4.getItemData());
        }
        var newPosX: Float = value + cast(itemData.props.distance, Float) * 24.0 * Math.cos(Math.PI * this.lastAng);
        var parentHero2: en.Hero = this.get_parentHero();
        if (parentHero2.spr != null) {
            value2 = parentHero2.spr.y;
        } else {
            value2 = (parentHero2.cy + parentHero2.yr) * 24.0;
        }
        var power6: pow.DiverseDeck.DiverseDeckBase = this.power;
        if (power6.item == null) {
            itemData2 = null;
        } else {
            var item5: tool.InventItem = power6.item;
            itemData2 = (cast item5.getItemData());
        }
        var value3: Float = value2 - cast(itemData2.props.offsetY, Float) * 24.0;
        var power7: pow.DiverseDeck.DiverseDeckBase = this.power;
        if (power7.item == null) {
            itemData3 = null;
        } else {
            var item6: tool.InventItem = power7.item;
            itemData3 = (cast item6.getItemData());
        }
        var newPosY: Float = value3 + cast(itemData3.props.distance, Float) * 24.0 * Math.sin(Math.PI * this.lastAng);
        super.setPosPixel(newPosX, newPosY);
    }

    public override function onTouch(e: Entity): Void {
        var flag: Bool;
        var itemData: Rows.ItemRow2;
        var item3: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var item4: tool.InventItem;
        var power5: pow.DiverseDeck.DiverseDeckBase;
        var itemData3: Rows.ItemRow2;
        var item5: tool.InventItem;
        var next: Entity;
        var fx2: Fx;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var value: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var value2: Float;
        var eHei: Float;
        var value3: Float;
        var nextCx: Int;
        var nextCx2: Float;
        var nextXr: Float;
        var value4: Float;
        var nextCy: Int;
        var nextCy2: Float;
        var nextYr: Float;
        var value5: Float;
        var nextHei: Float;
        super.onTouch(e);
        var eCd: tool.Cooldown = e.cd;
        var n: Int = 352321536 | (this.__uid & 2097151);
        var value6: Float = 0.1 * e.cd.baseFps;
        if (eCd.fastCheck.exists(n)) {
            flag = true;
        } else {
            eCd._setF(n, value6, false);
            flag = false;
        }
        if (flag) {
            return;
        }
        var is2: Bool = Std.is(e, en.Mob);
        if (is2 && super.isOpponent(e) && this.doDamage(e)) {
            var targets: Array<Entity> = ([] : Array<Entity>);
            var parentHero: en.Hero = this.get_parentHero();
            var powerItem: tool.InventItem = this.power.item;
            var power6: pow.DiverseDeck.DiverseDeckBase = this.power;
            if (power6.item == null) {
                itemData = null;
            } else {
                item3 = power6.item;
                itemData = (cast item3.getItemData());
            }
            var dotDmg: Float = parentHero.getDoTValue(powerItem, itemData.props.dps, e, null);
            e.setAffectS(91, cast 3, dotDmg, null);
            var i: Int = 0;
            var power4: pow.DiverseDeck.DiverseDeckBase = this.power;
            if (power4.item == null) {
                itemData2 = null;
            } else {
                item4 = power4.item;
                itemData2 = (cast item4.getItemData());
            }
            var propsCount: Null<Int> = itemData2.props.count;
            while (i < cast(propsCount, Int)) {
                i++;
                targets.push(e);
                power5 = this.power;
                if (power5.item == null) {
                    itemData3 = null;
                } else {
                    item5 = power5.item;
                    itemData3 = (cast item5.getItemData());
                }
                next = this.getNextTarget(targets, cast(itemData3.props.range, Float));
                if (next == null) {
                    break;
                }
                fx2 = this._level.fx;
                eCx = e.cx;
                eCx2 = e.cx;
                eXr = e.xr;
                value = eCx2 + e.xr;
                eCy = e.cy;
                eCy2 = e.cy;
                eYr = e.yr;
                value2 = (eCy2 + e.yr) * 24.0;
                eHei = e.hei;
                value3 = value2 - e.hei * 0.5;
                nextCx = next.cx;
                nextCx2 = next.cx;
                nextXr = next.xr;
                value4 = nextCx2 + next.xr;
                nextCy = next.cy;
                nextCy2 = next.cy;
                nextYr = next.yr;
                value5 = (nextCy2 + next.yr) * 24.0;
                nextHei = next.hei;
                fx2.lightningBoltWhip(value * 24.0, value3, value4 * 24.0, value5 - next.hei * 0.5, 8.0 + Math.random() * 7.0, 16691261, 16777153, true);
                e = next;
                if (!this.doDamage(next)) {
                    break;
                }
            }
        }
    }

    public function doDamage(e: Entity): Bool {
        var parentHero: en.Hero = this.get_parentHero();
        var powerItem: tool.InventItem = this.power.item;
        var power: pow.DiverseDeck.DiverseDeckBase = this.power;
        var itemData: Rows.ItemRow2;
        if (power.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = power.item;
            itemData = (cast item.getItemData());
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parentHero, powerItem, itemData.props.power);
        atk.dmgType = DamageType.Electricity;
        atk.addTag(7);
        atk.carrier = null;
        atk.source = null;
        tool.atk.AttackUtils.hit(atk, e);
        return atk.isSuccess();
    }

    public function getNextTarget(prevTargets: Array<Entity>, rangeCase: Float): Entity {
        var lastTarget: Entity = prevTargets[prevTargets.length - 1];
        var parentHero: en.Hero = this.get_parentHero();
        var th: tool.TargetHelper = parentHero._team.get_targetHelper().init(parentHero);
        th.filterOutIf((e) -> prevTargets.indexOf(e, null) != -1);
        th.filterUntargetables();
        th.filterByDistance(rangeCase + 3.0, null, lastTarget);
        th.closestTo(lastTarget, rangeCase, null);
        th.wounded(cast 1);
        th.weaks(cast 2);
        th.front(cast 3);
        th.breakables(-10.0);
        th.is(en.Mob, cast 5);
        return th.getBest();
    }

    public override function onLeaveMap(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.DiverseDeckLightningBall.__eclids;
    }
}
