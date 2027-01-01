// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class SismicBlade extends tool.Weapon {
    public var pt: tool.CPoint;
    public var countPerTick: Int;
    public var dir: Int;
    public var remain: Int;
    public var dmg: Dynamic;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.pt = new tool.CPoint(0, 0);
        this.remain = 0;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: Data.Weapon_strikeChain_props = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var value: Float = ownerDir * propsBump;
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
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        var props3: Data.Weapon_strikeChain_props = super.get_curSkillInf().props;
        if (props3.range != null) {
            this.remain = Std.int(cast(super.get_curSkillInf().props.range, Float));
            var pt2: tool.CPoint = this.pt;
            pt2.cx = this.owner.cx;
            pt2.cy = this.owner.cy;
            @:bypassAccessor this.dir = this.owner.dir;
            this.countPerTick = cast(super.get_curSkillInf().props.count, Int);
            this.dmg = super.get_curSkillInf().props.power2;
            this.owner._level.viewport.shakeS(0.0, 0.4, 0.2);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        var flag: Bool;
        if (atk.isSuccess()) {
            if (e._level != null) {
                var levelMap: LevelMap;
                if (e._level == null) {
                    levelMap = null;
                } else {
                    levelMap = e._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (e._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = e._level.map;
                    }
                    if (levelMap2.hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            var levelMap3: LevelMap;
                            if (e._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = e._level.map;
                            }
                            flag = e.cx >= 0 && e.cx < levelMap3.wid && e.cy >= 0 && e.cy < levelMap3.hei && levelMap3.collisions[e.cx + e.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            e.setAffectS(15, cast(this.itemInf.props.duration, Float) * (0.1 + 0.9 * e.getDiminishingFactor(47, 8, 20, null)));
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var owner2: en.Hero = this.owner;
        if (owner2.life > 0 && !owner2.destroyed && this.remain > 0 && !this.owner.cd.hasSetF("tick", cast(this.itemInf.props.tick, Float) * this.owner.cd.baseFps, false)) {
            this.owner._level.lAudio.playEventAt(hxd.Res.sfx.weapon.stomp_char1, (this.pt.cx + 0.5) * 24.0, (this.pt.cy + 1) * 24, 0.5, null, null);
            var i: Int = 0;
            var countPerTick: Int = this.countPerTick;
            while (i < countPerTick) {
                i++;
                var pt2: tool.CPoint = this.pt;
                var cx2: Int = pt2.cx;
                pt2.cx += this.dir;
                var owner6: en.Hero = this.owner;
                var levelMap: LevelMap = (owner6._level == null ? null : owner6._level.map);
                var ptCx: Int = this.pt.cx;
                var ptCy: Int = this.pt.cy;
                if (levelMap.hasColl(ptCx, ptCy)) {
                    var owner3: en.Hero = this.owner;
                    var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var ptCx2: Int = this.pt.cx;
                    var abovePtCy: Int = this.pt.cy - 1;
                    if (!(levelMap2.hasColl(ptCx2, abovePtCy))) {
                        var pt3: tool.CPoint = this.pt;
                        pt3.cy -= 1;
                    } else {
                        var owner4: en.Hero = this.owner;
                        var levelMap3: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var ptCx3: Int = this.pt.cx;
                        var cy: Int;
                        cy = this.pt.cy - 2;
                        if (!(levelMap3.hasColl(ptCx3, cy))) {
                            var pt4: tool.CPoint = this.pt;
                            pt4.cy -= 2;
                        } else {
                            this.remain = 0;
                            break;
                        }
                    }
                }
                var owner7: en.Hero = this.owner;
                var levelMap4: LevelMap = (owner7._level == null ? null : owner7._level.map);
                var ptCx4: Int = this.pt.cx;
                var belowPtCy: Int = this.pt.cy + 1;
                if (!(levelMap4.hasColl(ptCx4, belowPtCy))) {
                    var owner8: en.Hero = this.owner;
                    var levelMap5: LevelMap = (owner8._level == null ? null : owner8._level.map);
                    var ptCx5: Int = this.pt.cx;
                    var cy: Int;
                    cy = this.pt.cy + 2;
                    if (levelMap5.hasColl(ptCx5, cy)) {
                        var pt5: tool.CPoint = this.pt;
                        pt5.cy += 1;
                    } else {
                        var owner5: en.Hero = this.owner;
                        var levelMap6: LevelMap = (owner5._level == null ? null : owner5._level.map);
                        var ptCx6: Int = this.pt.cx;
                        var cy: Int;
                        cy = this.pt.cy + 3;
                        if (levelMap6.hasColl(ptCx6, cy)) {
                            var pt6: tool.CPoint = this.pt;
                            pt6.cy += 2;
                        } else {
                            this.remain = 0;
                            break;
                        }
                    }
                }
                this.owner._level.fx.groundExplosionCompact((this.pt.cx + 0.5) * 24.0, (this.pt.cy + 1) * 24, 1997013);
                var owner9: en.Hero = this.owner;
                var e: tool.Team.TeamIterator;
                if (owner9._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = owner9._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e2: Entity = e.next();
                    var flag: Bool;
                    if (e2.life > 0 && !e2.destroyed) {
                        var value: Float = (this.pt.cx + 0.5) * 24.0 - (e2.cx + e2.xr) * 24.0;
                        flag = (value < 0.0 ? -value : value) <= 36.0;
                    } else {
                        flag = false;
                    }
                    var flag2: Bool;
                    if (flag) {
                        var value2: Float = (this.pt.cy + 0.5) * 24.0 - (e2.cy + e2.yr) * 24.0;
                        flag2 = (value2 < 0.0 ? -value2 : value2) <= 48.0;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, this.dmg, null);
                        a.addTag(1);
                        a.addTag(7);
                        a.addTag(14);
                        tool.atk.AttackUtils.hit(a, e2);
                        if (a.isSuccess()) {
                            var sec: Float = cast(this.itemInf.props.duration, Float) * (0.1 + 0.9 * e2.getDiminishingFactor(47, 8, 20, null));
                            e2.setAffectS(15, sec);
                        }
                    }
                }
                this.remain--;
                if (this.remain <= 0) {
                    break;
                }
            }
        }
    }
}
