// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;

class Starfury extends tool.Weapon {
    public var hitEntities: Array<Entity>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hitEntities = ([] : Array<Entity>);
        super(o, i);
        this.owner.heroSignals.backpackWeaponHitSignal.add(this.onHitFromBackpack, null, null, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.15 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        this.hitEntities = ([] : Array<Entity>);
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        if (anyHit) {
            this.shootStars(2);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.hitEntities.push(e);
        }
    }

    public function onHitFromBackpack(weapon: tool.Weapon, target: Entity): Void {
        this.shootStars(2);
    }

    public function shootStars(count: Int): Void {
        var chosenEntities: Array<Entity> = this.pickEnemies(count);
        if (chosenEntities == null || chosenEntities.length == 0) {
            return;
        }
        for (e in chosenEntities) {
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.addTag(2);
            var n: Int = 1;
            if (this.item.hasAffix("DoubleBullets")) {
                n++;
                var atkBaseDmg: Dynamic = atk.baseDmg;
                var atkBaseDmg2: Float = Const.toFloat(atkBaseDmg);
                atk.overrideBaseDamage(atkBaseDmg2 * 0.6);
            }
            var i: Int = 0;
            while (i < n) {
                i++;
                var owner2: en.Hero = this.owner;
                var propsSpeed: Null<Float> = this.itemInf.props.speed;
                var itemInfProps: Data.Item_props = this.itemInf.props;
                var distance: Null<Float>;
                distance = itemInfProps.distance;
                var b: en.bu.ShootingStar = new en.bu.ShootingStar(owner2, atk, e, propsSpeed, itemInfProps.distance);
                b.init();
                b.shootFromWeapon(this);
                var itemInfProps2: Data.Item_props = this.itemInf.props;
                var offsetX2: Null<Float>;
                var offsetX: Float;
                offsetX2 = itemInfProps2.offsetX;
                offsetX = cast(itemInfProps2.offsetX, Float) * 24.0;
                var rand: Float = Math.random() * (offsetX - -offsetX);
                var rndOffsetX: Float = -offsetX + rand;
                var itemInfProps3: Data.Item_props = this.itemInf.props;
                var offsetY2: Null<Float>;
                var offsetY: Float;
                offsetY2 = itemInfProps3.offsetY;
                offsetY = cast(itemInfProps3.offsetY, Float) * 24.0;
                var rand2: Float = Math.random() * (offsetY - -offsetY);
                var rndOffsetY: Float = -offsetY + rand2;
                var itemInfProps4: Data.Item_props = this.itemInf.props;
                var height: Null<Float>;
                height = itemInfProps4.height;
                var hei: Float = cast(itemInfProps4.height, Float) * 24.0;
                var owner4: en.Hero = this.owner;
                var cx2: Int = owner4.cx;
                var cx3: Float = owner4.cx;
                var xr2: Float = owner4.xr;
                var x: Float = (cx3 + owner4.xr) * 24.0 + rndOffsetX;
                var owner3: en.Hero = this.owner;
                var cy2: Int = owner3.cy;
                var cy3: Float = owner3.cy;
                var yr2: Float = owner3.yr;
                var y: Float = (cy3 + owner3.yr) * 24.0 - hei - rndOffsetY;
                b.initOrigin(x, y);
            }
        }
    }

    public function pickEnemies(count: Int): Array<Entity> {
        var omitted: Null<Int> = null;
        var self = this;
        var chosenEnemies: Array<Entity> = ([] : Array<Entity>);
        var possibleEntities: Array<Entity> = ([] : Array<Entity>);
        for (e in this.owner._level.getEntities(en.Mob)) {
            var flag: Bool;
            if (e.life > 0 && e.canBeDetected() && e._targetable) {
                var owner2: en.Hero = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx2: Float = owner2.cx;
                        var value3: Float = cx2 + owner2.xr;
                        var eCx2: Float = e.cx;
                        var value4: Float = value3 - (eCx2 + e.xr);
                        var cy3: Float = owner2.cy;
                        var value5: Float = cy3 + owner2.yr;
                        var value6: Float = value5 - 0.020833333333333332 * owner2.hei;
                        var eCy2: Float = e.cy;
                        var value7: Float = eCy2 + e.yr;
                        var value8: Float = value7 - 0.020833333333333332 * e.hei;
                        distSq = value4 * value4 + (value6 - value8) * (value6 - value8);
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist > cast(this.itemInf.props.range, Float);
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                var flag4: Bool;
                flag4 = this.owner.sightCheck(e, true);
                flag2 = !flag4;
            } else {
                flag2 = true;
            }
            if (!flag2 && e._team != this.owner._team && e._targetable && e.canBeHit()) {
                possibleEntities.push(e);
            }
        }
        var dh: tool.DecisionHelper<Entity> = new tool.DecisionHelper<Entity>((cast possibleEntities : Array<Entity>));
        dh.score(function(element1) {
            var owner4: en.Hero = self.owner;
            var dist: Float;
            if (element1 == null) {
                dist = 99999.0;
            } else {
                var cx7: Float = owner4.cx;
                var value12: Float = (cx7 + owner4.xr) * 24.0;
                var cy7: Float = owner4.cy;
                var value13: Float = (cy7 + owner4.yr) * 24.0;
                var value14: Float = value13 - owner4.hei * 0.5;
                var cx9: Float = element1.cx;
                var value15: Float = (cx9 + element1.xr) * 24.0;
                var cy9: Float = element1.cy;
                var value16: Float = (cy9 + element1.yr) * 24.0;
                var value17: Float = element1.hei * 0.5;
                dist = Math.sqrt((value12 - value15) * (value12 - value15) + (value14 - (value16 - value17)) * (value14 - (value16 - value17)));
            }
            return -dist;
        });
        for (i6 in 0...dh.elementsCount) {
            if (!dh.all[i6].out) {
                var all: tool.DecisionHelper.DecisionElement<Entity> = dh.all[i6];
                var score: Float = all.score;
                var all2: tool.DecisionHelper.DecisionElement<Entity> = dh.all[i6];
                var item: Entity = all2.item;
                var n52: Int = -1;
                var n53: Int = -1;
                for (hitEntity in self.hitEntities) {
                    n53++;
                    if (hitEntity == item) {
                        n52 = n53;
                        break;
                    }
                }
                all.score = score + (n52 >= 0 ? -1000.0 : 0.0);
            }
        }
        var i: Int = 0;
        while (i < count) {
            i++;
            var chosen: Entity = dh.getBest();
            chosenEnemies.push(chosen);
            dh.score(function(element2) return element2 == chosen ? -2000.0 : 0.0);
        }
        return chosenEnemies;
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.backpackWeaponHitSignal.remove(this.onHitFromBackpack);
    }
}
