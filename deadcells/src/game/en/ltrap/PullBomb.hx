// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;
class PullBomb extends en.LevelTrap {
    public static var __eclids: Array<Int> = [49418, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.PullBomb);

    public var skill: OldSkill;
    public var warnLevel: Float;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.warnLevel = 0.0;
        super(lvl, x, y);
        this.xr = this.yr = 0.5;
        this.radius = 24.0 * (cast 4);
        this.hei = 24.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "trapRound", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        super.setGlowColor(9236735, null, null, null);
    }

    public override function init(): Void {
        super.init();
        this.skill = new OldSkill("shoot", this, null);
        this.skill.setTimers(1.15, cast 12, null);
        this.skill.dynOnChargeStart = function() {
        this._level.fx.pullTrapTrigger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 4308567);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/trap_pull_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    };
        this.skill.dynOnCharging = function(r): Void { this._level.fx.pullTrapCharge((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, r, 4308567); };
        this.skill.dynOnExecute = function(_arg: Float) {
        var var30: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var35: Array<Float>;
        var a: tool.atk.AttackData;
        var var99: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var105: Array<Float>;
        var var121: Float;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/trap_pull_explode.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var var52: Null<Float> = 0.2;
        var var54: Null<Float> = 0.5;
        if (var54 == null) {
            var54 = 0.1;
        }
        if (var52 == null) {
            var52 = 0.35;
        }
        this._level.fx.customMask(16763904, cast(var52, Float), 0.04, cast(var54, Float), cast(var54, Float) * 1.5, null);
        this._level.fx.pullTrapDeflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 16757504);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            if (this.tryToApplyForce(e, -0.85)) {
                if (this.isOpponent(e)) {
                    if (Data.truelle == null) {
                        var30 = null;
                    } else {
                        var30 = Data.truelle.byId.get("PullBombHeroDmg");
                    }
                    if (var30 == null) {
                        var35 = null;
                    } else {
                        var35 = var30.value0;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, var35, null);
                } else {
                    if (Data.truelle == null) {
                        var99 = null;
                    } else {
                        var99 = Data.truelle.byId.get("PullBombMobDmg");
                    }
                    if (var99 == null) {
                        var105 = null;
                    } else {
                        var105 = var99.value0;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, var105, null);
                }
                a.addTag(19);
                a.dmgMultiplier *= 0.1 + 0.9 * this.getDistIntensity(e);
                a.addTag(7);
                a.addTag(9);
                a.dmgType = DamageType.Electricity;
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    var121 = (this.isOpponent(e) ? 0.5 : 1.5);
                    e.setAffectS(8, var121);
                }
            }
        }
    };
    }

    public function tryToApplyForce(e: Entity, pow_: Float): Bool {
        var var19: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var25: LevelMap;
        var var142: LevelMap;
        var eCx: Int;
        var var146: Int;
        var eYr: Float;
        var var28: LevelMap;
        var groundYr: Float;
        var var36: Bool;
        var var171: LevelMap;
        var var173: Int;
        var var174: Int;
        var var191: Float;
        var var42: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        if (!Std.is(e, en.Mob) && (!e._targetable || !super.isOpponent(e))) {
            return false;
        }
        if (e.life <= 0 || e.destroyed || this.getDistIntensity(e) <= 0.0 || !e.canBeHitBy(this)) {
            return false;
        }
        var dr: Float = 0.4 + 0.6 * this.getDistIntensity(e);
        if (e.affects[3].length > 0) {
            dr *= 0.2;
        }
        if (e.affects[11].length > 0) {
            dr *= 0.1;
        }
        var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
        var py: Float = Math.sin(a) * pow_ * dr;
        var eCd: tool.Cooldown = e.cd;
        var var108: Float = 3.0 * e.cd.baseFps;
        if (eCd.fastCheck.exists(790626304)) {
            var19 = true;
        } else {
            var var112: Float = Math.ffloor(var108 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(790626304);
            if (get2 == null || !(var112 < get2.frames) || !false) {
                if (var112 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var112;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(790626304, var112);
                        eCd.fastCheck.set(790626304, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
            var19 = false;
        }
        if (!var19) {
            var f: Float = 0.2;
            e.dx *= f;
            e.dy *= f;
            e.bdx *= f;
            e.bdy *= f;
        }
        var var138: Float = Math.cos(a) * pow_ * dr;
        if (e._level != null) {
            if (e._level == null) {
                var25 = null;
            } else {
                var25 = e._level.map;
            }
            if (var25 != null) {
                if (e._level == null) {
                    var142 = null;
                } else {
                    var142 = e._level.map;
                }
                eCx = e.cx;
                var146 = e.cy + 1;
                if (eCx < 0 || eCx >= var142.wid || var146 < 0 || var146 >= var142.hei || var142.collisions[eCx + var146 * var142.wid] & 1 != 0) {
                    eYr = e.yr;
                    if (e._level == null) {
                        var28 = null;
                    } else {
                        var28 = e._level.map;
                    }
                    groundYr = var28.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                    if (eYr >= groundYr && e.dy == 0.0) {
                        var36 = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var171 = null;
                            } else {
                                var171 = e._level.map;
                            }
                            var173 = e.cx;
                            var174 = e.cy;
                            var36 = var173 >= 0 && var173 < var171.wid && var174 >= 0 && var174 < var171.hei && var171.collisions[var173 + var174 * var171.wid] & 512 != 0;
                        } else {
                            var36 = false;
                        }
                    }
                } else {
                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                        if (e._level == null) {
                            var171 = null;
                        } else {
                            var171 = e._level.map;
                        }
                        var173 = e.cx;
                        var174 = e.cy;
                        var36 = var173 >= 0 && var173 < var171.wid && var174 >= 0 && var174 < var171.hei && var171.collisions[var173 + var174 * var171.wid] & 512 != 0;
                    } else {
                        var36 = false;
                    }
                }
            } else {
                var36 = false;
            }
        } else {
            var36 = false;
        }
        if (var36) {
            var191 = ((py < 0.0 ? -py : py) <= 0.05 ? 0.0 : py);
        } else {
            var191 = py;
        }
        e.bump(var138, var191, null);
        e.setAffectS(68, 0.1);
        var eCd2: tool.Cooldown = e.cd;
        var var199: Float = 0.06 * e.cd.baseFps;
        if (eCd2.fastCheck.exists(792723456)) {
            var42 = true;
        } else {
            var var206: Float = Math.ffloor(var199 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = eCd2.fastCheck.get(792723456);
            if (get3 == null || !(var206 < get3.frames) || !false) {
                if (var206 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        eCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        eCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var206;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(792723456, var206);
                        eCd2.fastCheck.set(792723456, cdInst2);
                        eCd2.cdList.push(cdInst2);
                    }
                }
            }
            var42 = false;
        }
        if (!var42) {
            var var228: Int = (this.getDistIntensity(e) >= 0.5 ? 16754176 : 3057105);
            e.colorBlink(var228, dr, 0.15);
        }
        return true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var var33: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var49: Bool;
        var var78: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
        if (this.warnLevel > 0.0) {
            var cd2: tool.Cooldown = this.cd;
            var var28: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(962592768)) {
                var11 = true;
            } else {
                var33 = Math.ffloor(var28 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(962592768);
                if (get2 == null || !(var33 < get2.frames) || !false) {
                    if (var33 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var33;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(962592768, var33);
                            cd2.fastCheck.set(962592768, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var49 = !var11;
        } else {
            var49 = false;
        }
        if (var49) {
            this._level.fx.pullTrapRadius((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, this.warnLevel, 16711680);
        }
        var cd3: tool.Cooldown = this.cd;
        var var74: Float = 0.03 * this.cd.baseFps;
        if (cd3.fastCheck.exists(964689920)) {
            var78 = true;
        } else {
            var var83: Float = Math.ffloor(var74 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(964689920);
            if (get3 == null || !(var83 < get3.frames) || !false) {
                if (var83 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var83;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(964689920, var83);
                        cd3.fastCheck.set(964689920, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var78 = false;
        }
        if (!var78 && this.skill.isReady()) {
            this._level.fx.pullTrapReady((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4308567);
        }
    }

    public function getDistIntensity(e: Entity): Float {
        var r: Float;
        var var14: Float;
        if (Std.is(e, en.Mob)) {
            r = this.radius + 72.0;
        } else {
            r = this.radius;
        }
        if (e == null) {
            var14 = 99999.0;
        } else {
            var var18: Float = (this.cx + this.xr) * 24.0;
            var var26: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var32: Float = (e.cx + e.xr) * 24.0;
            var var40: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var14 = Math.sqrt((var18 - var32) * (var18 - var32) + (var26 - var40) * (var26 - var40));
        }
        var var52: Float = 1.0 - var14 / (r + e.radius);
        if (var52 < 0.0) {
            return 0.0;
        }
        return (var52 > 1.0 ? 1.0 : var52);
    }

    public override function fixedUpdate(): Void {
        var e: tool.Team.TeamIterator;
        var var71: tool.Team;
        var e1: Entity;
        var var21: Bool;
        var var19: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var wid2: Int;
        var e1Cx2: Int;
        var var100: Int;
        var e1Cy2: Int;
        var var110: Bool;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var118: Int;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var123: Float;
        var hei3: Float;
        var var129: Int;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr: Float;
        var var138: Int;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr: Float;
        var var143: Float;
        var e1Hei2: Float;
        var var149: Int;
        var var150: Int;
        var var36: Int;
        var var37: Int;
        var var38: Int;
        var var152: LevelMap;
        var wid3: Int;
        var var171: Bool;
        var wid5: Int;
        var var24: LevelMap;
        var var44: Bool;
        var var238: LevelMap;
        var var240: Int;
        var wid6: Int;
        var var243: Int;
        var var46: Bool;
        var var47: SpotFlags;
        var var251: Int;
        var var257: LevelMap;
        var wid7: Int;
        var var279: Bool;
        var wid8: Int;
        var var42: LevelMap;
        var var48: Bool;
        var var348: LevelMap;
        var var350: Int;
        var wid9: Int;
        var var353: Int;
        var var49: Bool;
        var var358: SpotFlags;
        var var362: Int;
        var var367: Bool;
        var var370: Int;
        var var371: Int;
        var var373: Int;
        var var375: Int;
        var var376: Bool;
        var var377: Int;
        var var378: Int;
        var var379: Int;
        var var380: Int;
        var var382: Int;
        var var386: Int;
        var var53: Int;
        var var54: Int;
        var var387: Bool;
        var var56: Int;
        var var390: LevelMap;
        var wid4: Int;
        var var409: Bool;
        var wid10: Int;
        var var423: LevelMap;
        var var62: Bool;
        var var477: LevelMap;
        var var479: Int;
        var wid11: Int;
        var var482: Int;
        var var64: Bool;
        var var487: SpotFlags;
        var var491: Int;
        var var497: Int;
        var var503: Int;
        var var506: LevelMap;
        var wid12: Int;
        var var528: Bool;
        var wid13: Int;
        var var542: LevelMap;
        var var597: Bool;
        var var599: LevelMap;
        var var601: Int;
        var wid14: Int;
        var var604: Int;
        var var607: Bool;
        var var610: SpotFlags;
        var var614: Int;
        var var620: Int;
        var var624: Int;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var65: ((Int, Int) -> Bool);
        var var631: Int;
        var var632: Int;
        var var634: Int;
        var var636: Int;
        var var637: Bool;
        var var638: Int;
        var var639: Int;
        var var640: Int;
        var var641: Int;
        var var645: Int;
        var var649: Int;
        var var650: Int;
        var var651: Int;
        var var652: Bool;
        var var655: Int;
        var var659: Int;
        var var665: Int;
        var var669: Int;
        var var674: Bool;
        var skill2: OldSkill;
        var var682: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var688: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var694: Float;
        var hei4: Float;
        var var698: Float;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var704: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var710: Float;
        var e1Hei3: Float;
        var var713: Float;
        var warnLevel2: Float;
        var var729: Float;
        var var731: Float;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var736: Float;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr3: Float;
        var var741: Float;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var745: Float;
        var hei2: Float;
        var var747: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr3: Float;
        var var751: Float;
        var e1Hei: Float;
        var var754: Float;
        var var769: Float;
        var var770: Float;
        super.fixedUpdate();
        this.warnLevel = 0.0;
        if (this.skill.isReady()) {
            if (this._team == null) {
                e = null;
            } else {
                var71 = this._team;
                e = var71.opponentsIterator.reset(var71);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                    if (e1.affects[48].length <= 0) {
                        if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                            var21 = false;
                        } else {
                            if (this._level == null) {
                                var19 = null;
                            } else {
                                var19 = this._level.map;
                            }
                            e1Cx = e1.cx;
                            e1Cy = e1.cy;
                            if (e1Cx >= 0 && e1Cx < var19.wid && e1Cy >= 0 && e1Cy < var19.hei) {
                                wid2 = var19.wid;
                                var21 = var19.collisions[e1Cx + e1Cy * var19.wid] & 1 != 0;
                            } else {
                                var21 = true;
                            }
                        }
                        if (var21) {
                            e1Cx2 = e1.cx;
                            var100 = e1.cx - 1;
                            e1Cy2 = e1.cy;
                            var110 = super.sightCheckCase(var100, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                        } else {
                            cx2 = this.cx;
                            cx3 = this.cx;
                            xr2 = this.xr;
                            var118 = Std.int((cx3 + this.xr) * 24.0 / 24.0);
                            cy2 = this.cy;
                            cy3 = this.cy;
                            yr2 = this.yr;
                            var123 = (cy3 + this.yr) * 24.0;
                            hei3 = this.hei;
                            var129 = Std.int((var123 - this.hei * 0.5) / 24.0);
                            e1Cx3 = e1.cx;
                            e1Cx4 = e1.cx;
                            e1Xr = e1.xr;
                            var138 = Std.int((e1Cx4 + e1.xr) * 24.0 / 24.0);
                            e1Cy3 = e1.cy;
                            e1Cy4 = e1.cy;
                            e1Yr = e1.yr;
                            var143 = (e1Cy4 + e1.yr) * 24.0;
                            e1Hei2 = e1.hei;
                            var149 = Std.int((var143 - e1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var150 = var118;
                                var36 = var129;
                                var37 = var138;
                                var38 = var149;
                                if (this._level == null) {
                                    var152 = null;
                                } else {
                                    var152 = this._level.map;
                                }
                                if (var118 >= 0 && var118 < var152.wid && var129 >= 0 && var129 < var152.hei) {
                                    if (var118 >= 0 && var118 < var152.wid && var129 >= 0 && var129 < var152.hei) {
                                        wid3 = var152.wid;
                                        var171 = var152.collisions[var118 + var129 * var152.wid] & 1 != 0;
                                    } else {
                                        var171 = true;
                                    }
                                    if (var171) {
                                        wid5 = var152.wid;
                                        if (var152.collisions[var118 + var129 * var152.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var24 = null;
                                                } else {
                                                    var24 = this._level.map;
                                                }
                                                if (var118 >= 0 && var118 < var24.wid && var129 >= 0 && var129 < var24.hei) {
                                                    if (var24.collisions[var118 + var129 * var24.wid] & 8 != 0) {
                                                        if (var118 < 0 || var118 >= var24.wid || var129 + 1 < 0 || var129 + 1 >= var24.hei || var24.collisions[var118 + (var129 + 1) * var24.wid] & 1 != 0) {
                                                            var44 = var118 >= 0 && var118 < var24.wid && var129 - 1 >= 0 && var129 - 1 < var24.hei && var24.collisions[var118 + (var129 - 1) * var24.wid] & 512 != 0;
                                                        } else {
                                                            var44 = true;
                                                        }
                                                    } else {
                                                        var44 = false;
                                                    }
                                                } else {
                                                    var44 = false;
                                                }
                                            } else {
                                                var44 = false;
                                            }
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var24 = null;
                                        } else {
                                            var24 = this._level.map;
                                        }
                                        if (var118 >= 0 && var118 < var24.wid && var129 >= 0 && var129 < var24.hei) {
                                            if (var24.collisions[var118 + var129 * var24.wid] & 8 != 0) {
                                                if (var118 < 0 || var118 >= var24.wid || var129 + 1 < 0 || var129 + 1 >= var24.hei || var24.collisions[var118 + (var129 + 1) * var24.wid] & 1 != 0) {
                                                    var44 = var118 >= 0 && var118 < var24.wid && var129 - 1 >= 0 && var129 - 1 < var24.hei && var24.collisions[var118 + (var129 - 1) * var24.wid] & 512 != 0;
                                                } else {
                                                    var44 = true;
                                                }
                                            } else {
                                                var44 = false;
                                            }
                                        } else {
                                            var44 = false;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                }
                                if (!var44) {
                                    if (this._level == null) {
                                        var238 = null;
                                    } else {
                                        var238 = this._level.map;
                                    }
                                    var240 = cast(null, Int);
                                    wid6 = var238.wid;
                                    var243 = var118 + var129 * var238.wid;
                                    if (var243 >= var238.fastSpots.length) {
                                        var46 = false;
                                    } else {
                                        var47 = var238.fastSpots[var243];
                                        if (var47 != null) {
                                            if (var240 > 31) {
                                                var251 = var47.high;
                                            } else {
                                                var251 = var47.low;
                                            }
                                            var46 = var251 & 1 << var240 != 0;
                                        } else {
                                            var46 = false;
                                        }
                                    }
                                } else {
                                    var46 = true;
                                }
                                if (var46) {
                                    if (this._level == null) {
                                        var257 = null;
                                    } else {
                                        var257 = this._level.map;
                                    }
                                    if (var138 >= 0 && var138 < var257.wid && var149 >= 0 && var149 < var257.hei) {
                                        if (var138 >= 0 && var138 < var257.wid && var149 >= 0 && var149 < var257.hei) {
                                            wid7 = var257.wid;
                                            var279 = var257.collisions[var138 + var149 * var257.wid] & 1 != 0;
                                        } else {
                                            var279 = true;
                                        }
                                        if (var279) {
                                            wid8 = var257.wid;
                                            if (var257.collisions[var138 + var149 * var257.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var42 = null;
                                                    } else {
                                                        var42 = this._level.map;
                                                    }
                                                    if (var138 >= 0 && var138 < var42.wid && var149 >= 0 && var149 < var42.hei) {
                                                        if (var42.collisions[var138 + var149 * var42.wid] & 8 != 0) {
                                                            if (var138 < 0 || var138 >= var42.wid || var149 + 1 < 0 || var149 + 1 >= var42.hei || var42.collisions[var138 + (var149 + 1) * var42.wid] & 1 != 0) {
                                                                var48 = var138 >= 0 && var138 < var42.wid && var149 - 1 >= 0 && var149 - 1 < var42.hei && var42.collisions[var138 + (var149 - 1) * var42.wid] & 512 != 0;
                                                            } else {
                                                                var48 = true;
                                                            }
                                                        } else {
                                                            var48 = false;
                                                        }
                                                    } else {
                                                        var48 = false;
                                                    }
                                                } else {
                                                    var48 = false;
                                                }
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var42 = null;
                                            } else {
                                                var42 = this._level.map;
                                            }
                                            if (var138 >= 0 && var138 < var42.wid && var149 >= 0 && var149 < var42.hei) {
                                                if (var42.collisions[var138 + var149 * var42.wid] & 8 != 0) {
                                                    if (var138 < 0 || var138 >= var42.wid || var149 + 1 < 0 || var149 + 1 >= var42.hei || var42.collisions[var138 + (var149 + 1) * var42.wid] & 1 != 0) {
                                                        var48 = var138 >= 0 && var138 < var42.wid && var149 - 1 >= 0 && var149 - 1 < var42.hei && var42.collisions[var138 + (var149 - 1) * var42.wid] & 512 != 0;
                                                    } else {
                                                        var48 = true;
                                                    }
                                                } else {
                                                    var48 = false;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    }
                                    if (!var48) {
                                        if (this._level == null) {
                                            var348 = null;
                                        } else {
                                            var348 = this._level.map;
                                        }
                                        var350 = cast(null, Int);
                                        wid9 = var348.wid;
                                        var353 = var138 + var149 * var348.wid;
                                        if (var353 >= var348.fastSpots.length) {
                                            var49 = false;
                                        } else {
                                            var358 = var348.fastSpots[var353];
                                            if (var358 != null) {
                                                if (var350 > 31) {
                                                    var362 = var358.high;
                                                } else {
                                                    var362 = var358.low;
                                                }
                                                var49 = var362 & 1 << var350 != 0;
                                            } else {
                                                var49 = false;
                                            }
                                        }
                                    } else {
                                        var49 = true;
                                    }
                                    var367 = !var49;
                                } else {
                                    var367 = true;
                                }
                                if (var367) {
                                    var110 = false;
                                } else {
                                    var370 = var149 - var129;
                                    var371 = var138 - var118;
                                    var373 = (var370 < 0 ? -var370 : var370);
                                    var375 = (var371 < 0 ? -var371 : var371);
                                    var376 = var373 > var375;
                                    if (var373 > var375) {
                                        var150 = var129;
                                        var36 = var118;
                                        var37 = var149;
                                        var38 = var138;
                                    }
                                    if (var37 < var150) {
                                        var377 = var150;
                                        var150 = var37;
                                        var37 = var377;
                                        var378 = var36;
                                        var36 = var38;
                                        var38 = var378;
                                    }
                                    var379 = var37 - var150;
                                    var380 = var38 - var36;
                                    var382 = Math.floor((var38 - var36 < 0 ? -var380 : var380));
                                    var386 = Math.floor(var379 / 2.0);
                                    var53 = var36;
                                    var54 = (var36 < var38 ? 1 : -1);
                                    var387 = true;
                                    if (var376) {
                                        var56 = var37 + 1;
                                        for (var388 in var150...var56) {
                                            if (this._level == null) {
                                                var390 = null;
                                            } else {
                                                var390 = this._level.map;
                                            }
                                            if (var53 >= 0 && var53 < var390.wid && var388 >= 0 && var388 < var390.hei) {
                                                if (var53 >= 0 && var53 < var390.wid && var388 >= 0 && var388 < var390.hei) {
                                                    wid4 = var390.wid;
                                                    var409 = var390.collisions[var53 + var388 * var390.wid] & 1 != 0;
                                                } else {
                                                    var409 = true;
                                                }
                                                if (var409) {
                                                    wid10 = var390.wid;
                                                    if (var390.collisions[var53 + var388 * var390.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var423 = null;
                                                            } else {
                                                                var423 = this._level.map;
                                                            }
                                                            if (var53 >= 0 && var53 < var423.wid && var388 >= 0 && var388 < var423.hei) {
                                                                if (var423.collisions[var53 + var388 * var423.wid] & 8 != 0) {
                                                                    if (var53 < 0 || var53 >= var423.wid || var388 + 1 < 0 || var388 + 1 >= var423.hei || var423.collisions[var53 + (var388 + 1) * var423.wid] & 1 != 0) {
                                                                        var62 = var53 >= 0 && var53 < var423.wid && var388 - 1 >= 0 && var388 - 1 < var423.hei && var423.collisions[var53 + (var388 - 1) * var423.wid] & 512 != 0;
                                                                    } else {
                                                                        var62 = true;
                                                                    }
                                                                } else {
                                                                    var62 = false;
                                                                }
                                                            } else {
                                                                var62 = false;
                                                            }
                                                        } else {
                                                            var62 = false;
                                                        }
                                                    } else {
                                                        var62 = true;
                                                    }
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var423 = null;
                                                    } else {
                                                        var423 = this._level.map;
                                                    }
                                                    if (var53 >= 0 && var53 < var423.wid && var388 >= 0 && var388 < var423.hei) {
                                                        if (var423.collisions[var53 + var388 * var423.wid] & 8 != 0) {
                                                            if (var53 < 0 || var53 >= var423.wid || var388 + 1 < 0 || var388 + 1 >= var423.hei || var423.collisions[var53 + (var388 + 1) * var423.wid] & 1 != 0) {
                                                                var62 = var53 >= 0 && var53 < var423.wid && var388 - 1 >= 0 && var388 - 1 < var423.hei && var423.collisions[var53 + (var388 - 1) * var423.wid] & 512 != 0;
                                                            } else {
                                                                var62 = true;
                                                            }
                                                        } else {
                                                            var62 = false;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            }
                                            if (!var62) {
                                                if (this._level == null) {
                                                    var477 = null;
                                                } else {
                                                    var477 = this._level.map;
                                                }
                                                var479 = cast(null, Int);
                                                wid11 = var477.wid;
                                                var482 = var53 + var388 * var477.wid;
                                                if (var482 >= var477.fastSpots.length) {
                                                    var64 = false;
                                                } else {
                                                    var487 = var477.fastSpots[var482];
                                                    if (var487 != null) {
                                                        if (var479 > 31) {
                                                            var491 = var487.high;
                                                        } else {
                                                            var491 = var487.low;
                                                        }
                                                        var64 = var491 & 1 << var479 != 0;
                                                    } else {
                                                        var64 = false;
                                                    }
                                                }
                                            } else {
                                                var64 = true;
                                            }
                                            if (!var64) {
                                                var387 = false;
                                                break;
                                            }
                                            var497 = var386 - var382;
                                            var386 = var497;
                                            if (var497 < 0) {
                                                var53 += var54;
                                                var386 += var379;
                                            }
                                        }
                                    } else {
                                        var503 = var37 + 1;
                                        for (var504 in var150...var503) {
                                            if (this._level == null) {
                                                var506 = null;
                                            } else {
                                                var506 = this._level.map;
                                            }
                                            if (var504 >= 0 && var504 < var506.wid && var53 >= 0 && var53 < var506.hei) {
                                                if (var504 >= 0 && var504 < var506.wid && var53 >= 0 && var53 < var506.hei) {
                                                    wid12 = var506.wid;
                                                    var528 = var506.collisions[var504 + var53 * var506.wid] & 1 != 0;
                                                } else {
                                                    var528 = true;
                                                }
                                                if (var528) {
                                                    wid13 = var506.wid;
                                                    if (var506.collisions[var504 + var53 * var506.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var542 = null;
                                                            } else {
                                                                var542 = this._level.map;
                                                            }
                                                            if (var504 >= 0 && var504 < var542.wid && var53 >= 0 && var53 < var542.hei) {
                                                                if (var542.collisions[var504 + var53 * var542.wid] & 8 != 0) {
                                                                    if (var504 < 0 || var504 >= var542.wid || var53 + 1 < 0 || var53 + 1 >= var542.hei || var542.collisions[var504 + (var53 + 1) * var542.wid] & 1 != 0) {
                                                                        var597 = var504 >= 0 && var504 < var542.wid && var53 - 1 >= 0 && var53 - 1 < var542.hei && var542.collisions[var504 + (var53 - 1) * var542.wid] & 512 != 0;
                                                                    } else {
                                                                        var597 = true;
                                                                    }
                                                                } else {
                                                                    var597 = false;
                                                                }
                                                            } else {
                                                                var597 = false;
                                                            }
                                                        } else {
                                                            var597 = false;
                                                        }
                                                    } else {
                                                        var597 = true;
                                                    }
                                                } else {
                                                    var597 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var542 = null;
                                                    } else {
                                                        var542 = this._level.map;
                                                    }
                                                    if (var504 >= 0 && var504 < var542.wid && var53 >= 0 && var53 < var542.hei) {
                                                        if (var542.collisions[var504 + var53 * var542.wid] & 8 != 0) {
                                                            if (var504 < 0 || var504 >= var542.wid || var53 + 1 < 0 || var53 + 1 >= var542.hei || var542.collisions[var504 + (var53 + 1) * var542.wid] & 1 != 0) {
                                                                var597 = var504 >= 0 && var504 < var542.wid && var53 - 1 >= 0 && var53 - 1 < var542.hei && var542.collisions[var504 + (var53 - 1) * var542.wid] & 512 != 0;
                                                            } else {
                                                                var597 = true;
                                                            }
                                                        } else {
                                                            var597 = false;
                                                        }
                                                    } else {
                                                        var597 = false;
                                                    }
                                                } else {
                                                    var597 = false;
                                                }
                                            }
                                            if (!var597) {
                                                if (this._level == null) {
                                                    var599 = null;
                                                } else {
                                                    var599 = this._level.map;
                                                }
                                                var601 = cast(null, Int);
                                                wid14 = var599.wid;
                                                var604 = var504 + var53 * var599.wid;
                                                if (var604 >= var599.fastSpots.length) {
                                                    var607 = false;
                                                } else {
                                                    var610 = var599.fastSpots[var604];
                                                    if (var610 != null) {
                                                        if (var601 > 31) {
                                                            var614 = var610.high;
                                                        } else {
                                                            var614 = var610.low;
                                                        }
                                                        var607 = var614 & 1 << var601 != 0;
                                                    } else {
                                                        var607 = false;
                                                    }
                                                }
                                            } else {
                                                var607 = true;
                                            }
                                            if (!var607) {
                                                var387 = false;
                                                break;
                                            }
                                            var620 = var386 - var382;
                                            var386 = var620;
                                            if (var620 < 0) {
                                                var53 += var54;
                                                var386 += var379;
                                            }
                                        }
                                    }
                                    var110 = var387;
                                }
                            } else {
                                var624 = var118;
                                var625 = var129;
                                var626 = var138;
                                var627 = var149;
                                if (false) {
                                    var65 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var65 = this.isPositionEmpty;
                                }
                                if (var65(var118, var129) && var65(var138, var149)) {
                                    var631 = var149 - var129;
                                    var632 = var138 - var118;
                                    var634 = (var631 < 0 ? -var631 : var631);
                                    var636 = (var632 < 0 ? -var632 : var632);
                                    var637 = var634 > var636;
                                    if (var634 > var636) {
                                        var624 = var129;
                                        var625 = var118;
                                        var626 = var149;
                                        var627 = var138;
                                    }
                                    if (var626 < var624) {
                                        var638 = var624;
                                        var624 = var626;
                                        var626 = var638;
                                        var639 = var625;
                                        var625 = var627;
                                        var627 = var639;
                                    }
                                    var640 = var626 - var624;
                                    var641 = var627 - var625;
                                    var645 = Math.floor((var627 - var625 < 0 ? -var641 : var641));
                                    var649 = Math.floor(var640 / 2.0);
                                    var650 = var625;
                                    var651 = (var625 < var627 ? 1 : -1);
                                    var652 = true;
                                    if (var637) {
                                        var655 = var626 + 1;
                                        for (var656 in var624...var655) {
                                            if (!var65(var650, var656)) {
                                                var652 = false;
                                                break;
                                            }
                                            var659 = var649 - var645;
                                            var649 = var659;
                                            if (var659 < 0) {
                                                var650 += var651;
                                                var649 += var640;
                                            }
                                        }
                                    } else {
                                        var665 = var626 + 1;
                                        for (var666 in var624...var665) {
                                            if (!var65(var666, var650)) {
                                                var652 = false;
                                                break;
                                            }
                                            var669 = var649 - var645;
                                            var649 = var669;
                                            if (var669 < 0) {
                                                var650 += var651;
                                                var649 += var640;
                                            }
                                        }
                                    }
                                    var110 = var652;
                                } else {
                                    var110 = false;
                                }
                            }
                        }
                        var674 = !var110;
                    } else {
                        var674 = true;
                    }
                } else {
                    var674 = true;
                }
                if (var674) {
                    continue;
                }
                if (this.getDistIntensity(e1) > 0.0) {
                    skill2 = this.skill;
                    this.skill.prepare(null);
                    break;
                }
                if (e1 == null) {
                    var682 = 99999.0;
                } else {
                    cx4 = this.cx;
                    cx5 = this.cx;
                    xr3 = this.xr;
                    var688 = (cx5 + this.xr) * 24.0;
                    cy4 = this.cy;
                    cy5 = this.cy;
                    yr3 = this.yr;
                    var694 = (cy5 + this.yr) * 24.0;
                    hei4 = this.hei;
                    var698 = var694 - this.hei * 0.5;
                    e1Cx5 = e1.cx;
                    e1Cx6 = e1.cx;
                    e1Xr2 = e1.xr;
                    var704 = (e1Cx6 + e1.xr) * 24.0;
                    e1Cy5 = e1.cy;
                    e1Cy6 = e1.cy;
                    e1Yr2 = e1.yr;
                    var710 = (e1Cy6 + e1.yr) * 24.0;
                    e1Hei3 = e1.hei;
                    var713 = var710 - e1.hei * 0.5;
                    var682 = Math.sqrt((var688 - var704) * (var688 - var704) + (var698 - var713) * (var698 - var713));
                }
                if (24.0 * (cast 10) + e1.radius >= var682) {
                    warnLevel2 = this.warnLevel;
                    if (e1 == null) {
                        var729 = 99999.0;
                    } else {
                        if (e1 == null) {
                            var731 = 99999.0;
                        } else {
                            cx6 = this.cx;
                            cx7 = this.cx;
                            xr4 = this.xr;
                            var736 = cx7 + this.xr;
                            e1Cx7 = e1.cx;
                            e1Cx8 = e1.cx;
                            e1Xr3 = e1.xr;
                            var741 = var736 - (e1Cx8 + e1.xr);
                            cy6 = this.cy;
                            cy7 = this.cy;
                            yr4 = this.yr;
                            var745 = cy7 + this.yr;
                            hei2 = this.hei;
                            var747 = var745 - 0.020833333333333332 * this.hei;
                            e1Cy7 = e1.cy;
                            e1Cy8 = e1.cy;
                            e1Yr3 = e1.yr;
                            var751 = e1Cy8 + e1.yr;
                            e1Hei = e1.hei;
                            var754 = var747 - (var751 - 0.020833333333333332 * e1.hei);
                            var731 = var741 * var741 + var754 * var754;
                        }
                        var729 = Math.sqrt(var731);
                    }
                    var769 = 1.0 - (var729 - (cast 4)) / ((cast 10) - (cast 4));
                    if (var769 < warnLevel2) {
                        var770 = warnLevel2;
                    } else {
                        var770 = var769;
                    }
                    this.warnLevel = var770;
                }
            }
        }
        if (this.skill.chargeF > 0.0) {
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                this.tryToApplyForce(e1, 0.13);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.PullBomb.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.PullBomb.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var warnLevel2: Float = this.warnLevel;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), warnLevel2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, warnLevel2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("warnLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.PullBomb.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.warnLevel = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.warnLevel = float;
    }
}
