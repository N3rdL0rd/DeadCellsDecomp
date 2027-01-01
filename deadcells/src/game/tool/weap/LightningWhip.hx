// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;

class LightningWhip extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootX(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cx + owner.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5 + (super.isLastCycle() ? -6 : 0);
    }

    public function getNextTarget(prevTargets: Array<Entity>, rangeCase: Float): Entity {
        var lastTarget: Entity = (prevTargets != null && prevTargets.length != 0 ? prevTargets[prevTargets.length - 1] : this.owner);
        var owner: en.Hero = this.owner;
        var th: tool.TargetHelper = owner._team.get_targetHelper().init(owner);
        th.filterOutIf((e) -> prevTargets.indexOf(e, null) != -1);
        if (lastTarget == this.owner) {
            th.filterOnlyInFront();
        } else {
            th.removeBreakables();
        }
        th.filterBySight(lastTarget, 30);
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

    public override function onExecute(): Bool {
        super.onExecute();
        var range: Null<Float> = super.get_curSkillInf().props.range;
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var item: tool.InventItem = this.item;
        var inf: Data.Item = item.getItemData();
        var targets: Array<Entity> = ([] : Array<Entity>);
        var e: Entity = this.getNextTarget(targets, cast(range, Float));
        if (e == null) {
            var d: Int = 0;
            while (true) {
                var flag: Bool;
                if (d < cast(range, Float)) {
                    var levelMap: LevelMap = this.owner._level.map;
                    var n: Int = this.owner.cx + this.owner.dir * d;
                    var shootCy: Int = Std.int(this.get_shootY() / 24.0);
                    if (n >= 0 && n < levelMap.wid && shootCy >= 0 && shootCy < levelMap.hei ? levelMap.collisions[n + shootCy * levelMap.wid] & 1 != 0 : true) {
                        var levelMap: LevelMap = this.owner._level.map;
                        var idx: Int;
                        var spotBit: Int = 30;
                        idx = this.owner.cx + this.owner.dir * d + Std.int(this.get_shootY() / 24.0) * levelMap.wid;
                        if (idx >= levelMap.fastSpots.length) {
                            flag = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap.fastSpots[idx];
                            flag = fastSpot != null && ((31 < spotBit ? fastSpot.high : fastSpot.low)) & 1 << spotBit != 0;
                        }
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                if (!flag) {
                    break;
                }
                d++;
            }
            var tx: Float = (this.owner.cx + 0.5) * 24.0 + this.owner.dir * d * 24;
            var ty: Float = this.get_shootY() + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), tx, ty, 8.0 + Math.random() * 7.0, 14886952, 16755035, false);
            if (super.isLastCycle()) {
                this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY() + (1.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1), tx, ty + (10.0 + Math.random() * 5.0) * (Std.random(2) * 2 - 1), 8.0 + Math.random() * 7.0, 16363027, 16755035, false);
            }
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), tx, ty, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), tx, ty);
            return false;
        }
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        owner3.dir = (e == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
        var owner4: en.Hero = this.owner;
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = owner4.cx + owner4.xr - (e.cx + e.xr);
                var ownerCenterY: Float = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + ownerCenterY * ownerCenterY;
            }
            dist = Math.sqrt(distSq);
        }
        if (dist - e.radius > cast(range, Float)) {
            var owner5: en.Hero = this.owner;
            var a: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner5.cx + owner5.xr) * 24.0));
            var r: Float = cast(range, Float) - 1.5;
            var tx: Float = this.get_shootX() + Math.cos(a) * r * 24.0;
            var ty: Float = this.get_shootY() + Math.sin(a) * r * 24.0;
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), tx, ty, 8.0 + Math.random() * 7.0, 14886952, 16755035, false);
            if (super.isLastCycle()) {
                this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY() + (1.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1), tx, ty + (10.0 + Math.random() * 5.0) * (Std.random(2) * 2 - 1), 8.0 + Math.random() * 7.0, 16036631, 16755035, false);
            }
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), tx, ty, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), tx, ty);
            return false;
        }
        if (super.isLastCycle()) {
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 8.0 + Math.random() * 7.0, 14165865, 8240895, true);
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY() + (3.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5 + (10.0 + Math.random() * 5.0) * (Std.random(2) * 2 - 1), 8.0 + Math.random() * 7.0, 14165865, 8240895, true);
        } else {
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 8.0 + Math.random() * 7.0, 16691261, 16777153, true);
        }
        this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5);
        this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.dmgType = DamageType.Electricity;
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps2, e, this);
            e.setAffectS(91, cast Const.value0("ShockAffectDuration"), dotDmg, null);
            var i: Int = 0;
            var count: Null<Int> = this.itemInf.props.count;
            while (i < cast(count, Int)) {
                i++;
                targets.push(e);
                var next: Entity = this.getNextTarget(targets, cast(this.itemInf.props.range, Float));
                if (next == null) {
                    break;
                }
                var fx4: Fx = this.owner._level.fx;
                fx4.lightningBoltWhip((e.cx + e.xr) * 24.0, (((e.cy + e.yr) * 24.0) - e.hei * 0.5), (next.cx + next.xr) * 24.0, ((next.cy + next.yr) * 24.0) - next.hei * 0.5, 8.0 + Math.random() * 7.0, 16691261, 16777153, true);
                var eCellX: Float = e.cx + e.xr;
                this.checkForQuadTreeElementsOnWay(eCellX * 24.0, (((e.cy + e.yr) * 24.0) - e.hei * 0.5), (next.cx + next.xr) * 24.0, (next.cy + next.yr) * 24.0 - next.hei * 0.5);
                e = next;
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var power: Dynamic;
                power = super.get_curSkillInf().power;
                var power2: Float = Const.toFloat(power);
                a.overrideBaseDamage(power2 * cast(this.itemInf.props.prct, Float));
                a.dmgType = DamageType.Electricity;
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, next);
                if (!a.isSuccess()) {
                    break;
                }
            }
        }
        return true;
    }

    public function checkForQuadTreeElementsOnWay(startX: Float, startY: Float, endX: Float, endY: Float): Void {
        var flag: Bool;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: Data.Level_flagsProps = this.owner._level.map.infos.flagsProps;
            var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
                || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
            flag = !hasFlag;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        var startCaseX: Int = Std.int(startX * 0.041666666666666664);
        var startCaseY: Int = Std.int(startY * 0.041666666666666664);
        var endCaseX: Int = Std.int(endX * 0.041666666666666664);
        var endCaseY: Int = Std.int(endY * 0.041666666666666664);
        var casesOnWay: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(startCaseX, startCaseY, endCaseX, endCaseY, null);
        for (checkCase in casesOnWay) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == checkCase.x && entity.cy == checkCase.y) {
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    var power: Dynamic;
                    power = super.get_curSkillInf().power;
                    var power3: Float = Const.toFloat(power);
                    a.overrideBaseDamage(power3 * cast(this.itemInf.props.prct, Float));
                    tool.atk.AttackUtils.hit(a, entity);
                    break;
                }
            }
        }
    }
}
