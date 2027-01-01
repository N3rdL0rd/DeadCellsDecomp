// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class ImpaleSpear extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var props: Data.Weapon_strikeChain_props = super.get_curSkillInf().props;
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
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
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
            var levelMap: LevelMap = this.owner._level.map;
            var cx: Int = e.cx + this.owner.dir;
            var eCy: Int = e.cy;
            if (!(levelMap.hasColl(cx, eCy))) {
                var levelMap: LevelMap;
                levelMap = this.owner._level.map;
                var cx: Int;
                cx = e.cx + this.owner.dir;
                var aboveECy: Int;
                aboveECy = e.cy - 1;
                hasColl = levelMap.hasColl(cx, aboveECy);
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
            var levelMap: LevelMap = this.owner._level.map;
            var cx: Int = e.cx + this.owner.dir * 2;
            var eCy2: Int = e.cy;
            if (!(levelMap.hasColl(cx, eCy2))) {
                var levelMap: LevelMap;
                levelMap = this.owner._level.map;
                var cx: Int;
                cx = e.cx + this.owner.dir * 2;
                var aboveECy: Int;
                aboveECy = e.cy - 1;
                hasColl2 = levelMap.hasColl(cx, aboveECy);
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
            var noColl: Bool;
            if (this.owner.dir == -1) {
                var lMap2: LevelMap;
                lMap2 = pf.lMap;
                var prevLeft: Int;
                prevLeft = pf.left - 1;
                var walkY2: Int;
                walkY2 = pf.walkY;
                if (!(lMap2.hasColl(prevLeft, walkY2))) {
                    var lMap3: LevelMap;
                    lMap3 = pf.lMap;
                    var prevLeft: Int;
                    prevLeft = pf.left - 1;
                    var belowWalkY: Int;
                    belowWalkY = pf.walkY + 1;
                    noColl = !(lMap3.hasColl(prevLeft, belowWalkY));
                } else {
                    noColl = false;
                }
            } else {
                var lMap4: LevelMap;
                lMap4 = pf.lMap;
                var cx: Int;
                cx = pf.left + pf.wid - 1 + 1;
                var walkY3: Int;
                walkY3 = pf.walkY;
                if (!(lMap4.hasColl(cx, walkY3))) {
                    var lMap5: LevelMap;
                    lMap5 = pf.lMap;
                    var cx: Int;
                    cx = pf.left + pf.wid - 1 + 1;
                    var belowWalkY: Int;
                    belowWalkY = pf.walkY + 1;
                    noColl = !(lMap5.hasColl(cx, belowWalkY));
                } else {
                    noColl = false;
                }
            }
            if (noColl) {
                var ownerDir: Int;
                ownerDir = this.owner.dir;
                var absDiff: Float;
                if (e.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var eCellX: Float;
                    eCellX = e.cx + e.xr;
                    var left: Int;
                    if (ownerDir == -1) {
                        left = e.get_pf().left;
                    } else {
                        var pf2: Platform;
                        pf2 = e.get_pf();
                        left = pf2.left + pf2.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = eCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                var propsLimit: Float;
                propsLimit = cast(super.get_curSkillInf().props.limit, Float);
                if (propsLimit < absDiff) {
                    var ownerDir2: Int;
                    ownerDir2 = this.owner.dir;
                    var absDiff: Float;
                    if (e.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var eCellX: Float;
                        eCellX = e.cx + e.xr;
                        var left2: Int;
                        if (ownerDir2 == -1) {
                            left2 = e.get_pf().left;
                        } else {
                            var pf3: Platform;
                            pf3 = e.get_pf();
                            left2 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = eCellX - left2;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    var f: Float;
                    f = (absDiff - cast(super.get_curSkillInf().props.limit, Float)) / cast(super.get_curSkillInf().props.limit, Float);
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
