// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
class SismicBlade extends tool.Cooldown.Weapon {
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
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var41: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var44: Int;
                var44 = (var41 > 0.0 ? 1 : -1);
                var var52: Float;
                var52 = 0.5 + (owner2.dx + owner2.bdx + (var41 < 0.0 ? -var41 : var41)) * 5.0;
                var var54: Float;
                if (owner2.get_pf() == null) {
                    var54 = 0.0;
                } else {
                    var var58: Float;
                    var58 = owner2.cx + owner2.xr;
                    var var60: Int;
                    if (var44 == -1) {
                        var60 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var60 = pf.left + pf.wid - 1 + 1;
                    }
                    var var67: Float;
                    var67 = var58 - var60;
                    var54 = (var67 < 0.0 ? -var67 : var67);
                }
                if (var52 < var54) {
                    owner2.bump(var41, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var72: tool.Team = owner3._team;
            e = var72.opponentsIterator.reset(var72);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props3.range != null) {
            this.remain = Std.int(cast(super.get_curSkillInf().props.range, Float));
            var pt2: tool.CPoint = this.pt;
            pt2.cx = this.owner.cx;
            pt2.cy = this.owner.cy;
            this.dir = this.owner.dir;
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
        var var25: Bool;
        if (atk.isSuccess()) {
            if (e._level != null) {
                var var10: LevelMap;
                if (e._level == null) {
                    var10 = null;
                } else {
                    var10 = e._level.map;
                }
                if (var10 != null) {
                    var var37: LevelMap;
                    if (e._level == null) {
                        var37 = null;
                    } else {
                        var37 = e._level.map;
                    }
                    var eCx: Int;
                    eCx = e.cx;
                    var var39: Int;
                    var39 = e.cy + 1;
                    var var63: LevelMap;
                    var var65: Int;
                    var var66: Int;
                    if (eCx < 0 || eCx >= var37.wid || var39 < 0 || var39 >= var37.hei || var37.collisions[eCx + var39 * var37.wid] & 1 != 0) {
                        var eYr: Float;
                        eYr = e.yr;
                        var var15: LevelMap;
                        if (e._level == null) {
                            var15 = null;
                        } else {
                            var15 = e._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var15.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                        if (eYr >= groundYr && e.dy == 0.0) {
                            var25 = true;
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var63 = null;
                                } else {
                                    var63 = e._level.map;
                                }
                                var65 = e.cx;
                                var66 = e.cy;
                                var25 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                            } else {
                                var25 = false;
                            }
                        }
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var63 = null;
                            } else {
                                var63 = e._level.map;
                            }
                            var65 = e.cx;
                            var66 = e.cy;
                            var25 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                        } else {
                            var25 = false;
                        }
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = false;
            }
        } else {
            var25 = false;
        }
        if (var25) {
            e.setAffectS(15, cast(this.itemInf.props.duration, Float) * (0.1 + 0.9 * e.getDiminishingFactor(47, 8, 20, null)));
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var owner2: en.Hero = this.owner;
        if (owner2.life > 0 && !owner2.destroyed && this.remain > 0 && !this.owner.cd._hasSetF(1463812096, cast(this.itemInf.props.tick, Float) * this.owner.cd.baseFps, false)) {
            this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/weapon/stomp_char1.wav", hxd.res.Sound) : hxd.res.Sound), (this.pt.cx + 0.5) * 24.0, (this.pt.cy + 1) * 24, 0.5, null, null);
            var i: Int = 0;
            var countPerTick2: Int = this.countPerTick;
            while (i < countPerTick2) {
                i++;
                var pt2: tool.CPoint;
                pt2 = this.pt;
                var cx2: Int;
                cx2 = pt2.cx;
                pt2.cx += this.dir;
                var owner6: en.Hero;
                owner6 = this.owner;
                var var35: LevelMap;
                if (owner6._level == null) {
                    var35 = null;
                } else {
                    var35 = owner6._level.map;
                }
                var ptCx: Int;
                ptCx = this.pt.cx;
                var ptCy: Int;
                ptCy = this.pt.cy;
                if (ptCx < 0 || ptCx >= var35.wid || ptCy < 0 || ptCy >= var35.hei || var35.collisions[ptCx + ptCy * var35.wid] & 1 != 0) {
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var var39: LevelMap;
                    if (owner3._level == null) {
                        var39 = null;
                    } else {
                        var39 = owner3._level.map;
                    }
                    var ptCx2: Int;
                    ptCx2 = this.pt.cx;
                    var var135: Int;
                    var135 = this.pt.cy - 1;
                    if (!(ptCx2 < 0 || ptCx2 >= var39.wid || var135 < 0 || var135 >= var39.hei || var39.collisions[ptCx2 + var135 * var39.wid] & 1 != 0)) {
                        var pt3: tool.CPoint;
                        pt3 = this.pt;
                        pt3.cy -= 1;
                    } else {
                        var owner4: en.Hero;
                        owner4 = this.owner;
                        var var45: LevelMap;
                        if (owner4._level == null) {
                            var45 = null;
                        } else {
                            var45 = owner4._level.map;
                        }
                        var ptCx3: Int;
                        ptCx3 = this.pt.cx;
                        var var162: Int;
                        var162 = this.pt.cy - 2;
                        if (!(ptCx3 < 0 || ptCx3 >= var45.wid || var162 < 0 || var162 >= var45.hei || var45.collisions[ptCx3 + var162 * var45.wid] & 1 != 0)) {
                            var pt4: tool.CPoint;
                            pt4 = this.pt;
                            pt4.cy -= 2;
                        } else {
                            this.remain = 0;
                            break;
                        }
                    }
                }
                var owner7: en.Hero;
                owner7 = this.owner;
                var var185: LevelMap;
                if (owner7._level == null) {
                    var185 = null;
                } else {
                    var185 = owner7._level.map;
                }
                var ptCx4: Int;
                ptCx4 = this.pt.cx;
                var var192: Int;
                var192 = this.pt.cy + 1;
                if (!(ptCx4 < 0 || ptCx4 >= var185.wid || var192 < 0 || var192 >= var185.hei || var185.collisions[ptCx4 + var192 * var185.wid] & 1 != 0)) {
                    var owner8: en.Hero;
                    owner8 = this.owner;
                    var var212: LevelMap;
                    if (owner8._level == null) {
                        var212 = null;
                    } else {
                        var212 = owner8._level.map;
                    }
                    var ptCx5: Int;
                    ptCx5 = this.pt.cx;
                    var var219: Int;
                    var219 = this.pt.cy + 2;
                    if (ptCx5 < 0 || ptCx5 >= var212.wid || var219 < 0 || var219 >= var212.hei || var212.collisions[ptCx5 + var219 * var212.wid] & 1 != 0) {
                        var pt5: tool.CPoint;
                        pt5 = this.pt;
                        pt5.cy += 1;
                    } else {
                        var owner5: en.Hero;
                        owner5 = this.owner;
                        var var49: LevelMap;
                        if (owner5._level == null) {
                            var49 = null;
                        } else {
                            var49 = owner5._level.map;
                        }
                        var ptCx6: Int;
                        ptCx6 = this.pt.cx;
                        var var248: Int;
                        var248 = this.pt.cy + 3;
                        if (ptCx6 < 0 || ptCx6 >= var49.wid || var248 < 0 || var248 >= var49.hei || var49.collisions[ptCx6 + var248 * var49.wid] & 1 != 0) {
                            var pt6: tool.CPoint;
                            pt6 = this.pt;
                            pt6.cy += 2;
                        } else {
                            this.remain = 0;
                            break;
                        }
                    }
                }
                this.owner._level.fx.groundExplosionCompact((this.pt.cx + 0.5) * 24.0, (this.pt.cy + 1) * 24, 1997013);
                var owner9: en.Hero;
                owner9 = this.owner;
                var e: tool.Team.TeamIterator;
                if (owner9._team == null) {
                    e = null;
                } else {
                    var var287: tool.Team;
                    var287 = owner9._team;
                    e = var287.opponentsIterator.reset(var287);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var var311: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        var var307: Float;
                        var307 = (this.pt.cx + 0.5) * 24.0 - (e1.cx + e1.xr) * 24.0;
                        var311 = (var307 < 0.0 ? -var307 : var307) <= 36.0;
                    } else {
                        var311 = false;
                    }
                    var var58: Bool;
                    if (var311) {
                        var var325: Float;
                        var325 = (this.pt.cy + 0.5) * 24.0 - (e1.cy + e1.yr) * 24.0;
                        var58 = (var325 < 0.0 ? -var325 : var325) <= 48.0;
                    } else {
                        var58 = false;
                    }
                    if (var58) {
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromHero(this.owner, this.dmg, null);
                        a.addTag(1);
                        a.addTag(7);
                        a.addTag(14);
                        tool.atk.AttackUtils.hit(a, e1);
                        if (a.isSuccess()) {
                            var var349: Float;
                            var349 = cast(this.itemInf.props.duration, Float) * (0.1 + 0.9 * e1.getDiminishingFactor(47, 8, 20, null));
                            e1.setAffectS(15, var349);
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
