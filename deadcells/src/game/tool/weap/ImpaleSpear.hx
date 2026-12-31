// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class ImpaleSpear extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var value: Float = ownerDir * propsBump * 0.8;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner2.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float;
                    value5 = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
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
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var hasWall: Bool = false;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var hasColl: Bool;
        if (!hasWall) {
            var map2: LevelMap = this.owner._level.map;
            var n: Int = e.cx + this.owner.dir;
            var eCy: Int = e.cy;
            if (!(map2.hasColl(n, eCy))) {
                var map3: LevelMap;
                map3 = this.owner._level.map;
                var n2: Int;
                n2 = e.cx + this.owner.dir;
                var n3: Int;
                n3 = e.cy - 1;
                hasColl = map3.hasColl(n2, n3);
            } else {
                hasColl = true;
            }
        } else {
            hasColl = false;
        }
        if (hasColl) {
            hasWall = true;
        }
        var hasColl2: Bool;
        if (!hasWall) {
            var map4: LevelMap = this.owner._level.map;
            var n4: Int = e.cx + this.owner.dir * 2;
            var eCy2: Int = e.cy;
            if (!(map4.hasColl(n4, eCy2))) {
                var map5: LevelMap;
                map5 = this.owner._level.map;
                var n5: Int;
                n5 = e.cx + this.owner.dir * 2;
                var n6: Int;
                n6 = e.cy - 1;
                hasColl2 = map5.hasColl(n5, n6);
            } else {
                hasColl2 = true;
            }
        } else {
            hasColl2 = false;
        }
        if (hasColl2 && (this.owner.dir == 1 && e.xr >= 0.4 || this.owner.dir == -1 && e.xr <= 0.6)) {
            hasWall = true;
        }
        atk.setTag(2, hasWall);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.get_curSkillInf().props.bump != null && e.get_pf() != null) {
            var pf: Platform = e.get_pf();
            var flag: Bool;
            if (this.owner.dir == -1) {
                var lMap2: LevelMap;
                lMap2 = pf.lMap;
                var n7: Int;
                n7 = pf.left - 1;
                var walkY2: Int;
                walkY2 = pf.walkY;
                if (!(lMap2.hasColl(n7, walkY2))) {
                    var lMap3: LevelMap;
                    lMap3 = pf.lMap;
                    var n8: Int;
                    n8 = pf.left - 1;
                    var n9: Int;
                    n9 = pf.walkY + 1;
                    flag = !(lMap3.hasColl(n8, n9));
                } else {
                    flag = false;
                }
            } else {
                var lMap4: LevelMap;
                lMap4 = pf.lMap;
                var n10: Int;
                n10 = pf.left + pf.wid - 1 + 1;
                var walkY3: Int;
                walkY3 = pf.walkY;
                if (!(lMap4.hasColl(n10, walkY3))) {
                    var lMap5: LevelMap;
                    lMap5 = pf.lMap;
                    var n11: Int;
                    n11 = pf.left + pf.wid - 1 + 1;
                    var n12: Int;
                    n12 = pf.walkY + 1;
                    flag = !(lMap5.hasColl(n11, n12));
                } else {
                    flag = false;
                }
            }
            if (flag) {
                var ownerDir: Int;
                ownerDir = this.owner.dir;
                var value: Float;
                if (e.get_pf() == null) {
                    value = 0.0;
                } else {
                    var value2: Float;
                    value2 = e.cx + e.xr;
                    var left: Int;
                    if (ownerDir == -1) {
                        left = e.get_pf().left;
                    } else {
                        var pf2: Platform;
                        pf2 = e.get_pf();
                        left = pf2.left + pf2.wid - 1 + 1;
                    }
                    var value3: Float;
                    value3 = value2 - left;
                    value = (value3 < 0.0 ? -value3 : value3);
                }
                var propsLimit: Float;
                propsLimit = cast(super.get_curSkillInf().props.limit, Float);
                if (propsLimit < value) {
                    var ownerDir2: Int;
                    ownerDir2 = this.owner.dir;
                    var value4: Float;
                    if (e.get_pf() == null) {
                        value4 = 0.0;
                    } else {
                        var value5: Float;
                        value5 = e.cx + e.xr;
                        var left2: Int;
                        if (ownerDir2 == -1) {
                            left2 = e.get_pf().left;
                        } else {
                            var pf3: Platform;
                            pf3 = e.get_pf();
                            left2 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var value6: Float;
                        value6 = value5 - left2;
                        value4 = (value6 < 0.0 ? -value6 : value6);
                    }
                    var f: Float;
                    f = (value4 - cast(super.get_curSkillInf().props.limit, Float)) / cast(super.get_curSkillInf().props.limit, Float);
                    var ownerDir3: Int;
                    ownerDir3 = this.owner.dir;
                    var propsBump: Float;
                    propsBump = cast(super.get_curSkillInf().props.bump, Float);
                    e.bump(ownerDir3 * propsBump * (f < 0.0 ? 0.0 : (f > 1.0 ? 1.0 : f)), 0.0, null);
                }
            } else {
                var ownerDir4: Int;
                ownerDir4 = this.owner.dir;
                var propsBump2: Float;
                propsBump2 = cast(super.get_curSkillInf().props.bump, Float);
                e.bump(ownerDir4 * propsBump2, 0.0, null);
            }
        }
    }
}
