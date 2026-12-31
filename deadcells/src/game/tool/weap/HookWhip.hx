// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;

class HookWhip extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var anyHit: Bool = false;
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function prepare(attackSpeed: Float): Void {
        super.prepare(attackSpeed);
        if (this.item.hasAffix("Retiarus") && !this.owner.cd.has("retiarusCaltrops")) {
            for (e in (cast this.owner._level.entitiesByClass.get(31366) : Array<en.CaltropRetiarus>)) {
                e.destroy();
            }
            var inf: Rows.AffixRow = Data.affix.byId.get("Retiarus");
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("retiarusCaltrops", cast(inf.props.coolDown, Float) * this.owner.cd.baseFps, false);
            var count: Null<Int> = inf.props.count;
            for (i in 0...cast(count, Int)) {
                var bumpVal: Float;
                bumpVal = this.owner.dir * (i + 1) * cast(inf.props.multiplier, Float);
                var caltrop: en.CaltropRetiarus;
                caltrop = new en.CaltropRetiarus(this.owner, this.owner.cx, this.owner.cy, inf.props.power, cast(inf.props.duration, Float), cast(inf.props.power2, Int));
                caltrop.init();
                caltrop.bump(bumpVal, 0.0, null);
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var owner2: en.Hero = this.owner;
        var dir: Int;
        if (e == null) {
            dir = owner2.dir;
        } else {
            dir = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var bumpX: Float = dir * propsBump;
        atk.setTag(7, !super.isLastCycle());
        atk.setTag(2, super.isLastCycle());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var t: Float = cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(41, 1, 2, null);
            e.setAffectS(9, t);
            var flag: Bool;
            if (Std.is(e, en.Mob)) {
                var mob: en.Mob;
                mob = (cast e : en.Mob);
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag = mob._infos.genTags & 1 << 2 == 0;
            } else {
                flag = false;
            }
            if (flag && !Std.is(e, en.mob.AmazonBase)) {
                (cast e : en.Mob).lockAiS(t);
            }
        } else {
            bumpX *= 0.5;
        }
        var owner3: en.Hero = this.owner;
        var flag2: Bool;
        if (owner3._level != null) {
            var levelMap: LevelMap;
            if (owner3._level == null) {
                levelMap = null;
            } else {
                levelMap = owner3._level.map;
            }
            if (levelMap != null) {
                var levelMap2: LevelMap;
                if (owner3._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = owner3._level.map;
                }
                var cx2: Int;
                cx2 = owner3.cx;
                var belowOwnerCy: Int;
                belowOwnerCy = owner3.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((levelMap2.hasColl(cx2, belowOwnerCy)) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                    flag2 = true;
                } else {
                    if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                        if (owner3._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = owner3._level.map;
                        }
                        cx = owner3.cx;
                        cy = owner3.cy;
                        flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            var owner4: en.Hero = this.owner;
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float;
                    dx = owner4.cx + owner4.xr - (e.cx + e.xr);
                    var ownerCenterY: Float;
                    ownerCenterY = owner4.cy + owner4.yr - roundtripScale * owner4.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    distSq = dx * dx + ownerCenterY * ownerCenterY;
                }
                dist = Math.sqrt(distSq);
            }
            flag3 = dist > cast(super.get_curSkillInf().props.limit, Float);
        } else {
            flag3 = true;
        }
        if ((flag3 || super.isLastCycle()) && !Std.is(e, en.inter.ExplosiveBarrel)) {
            e.bump(bumpX, 0.0, null);
        }
    }
}
