// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class CastleKnight extends en.Mob {
    public static var __eclids: Array<Int> = [41659, 32068, 38538];

    public var hitArea: tool.Area;
    public var detectArea: tool.Area;
    @:s public var spin: Float;
    public var spinning: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "CastleKnight", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.CastleKnight {
        var e: en.mob.CastleKnight = new en.mob.CastleKnight(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/basher.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.basher_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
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
        var flag2: Bool;
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("atkTornado", 9, null, () -> this.isSpinning());
        this.spr.get_anim().registerStateAnim("land", 3, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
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
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "walk", "rise", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad ", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public function isSpinning(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.cd.has("spinning");
        }
        return false;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "spinning") {
            this.stopSpin();
        }
    }

    public function stopSpin(): Void {
        this.spinning = false;
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("spinning");
        this._level.fx.spinnerEnd(this);
        super.removeAllAffects(6);
        this.diminishingReturns[2] = 0;
        this.diminishingReturnsTimers[2] = 0.0;
        var oldSkill: OldSkill = super.getOldSkill("spin");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "spin";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).startCooldown(null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        {
            var inf: Data.Mob_skill = super.getOldSkillInfos("spin");
            this.hitArea = new tool.Area(inf.radius * 2.0 * 24.0, cast(inf.props.height, Float) * 24.0);
            this.hitArea.setRelativePos(this, 0.0, -(this.hitArea.heiPx - this.hei) * 0.5);
            this.detectArea = new tool.Area(cast(inf.props.range, Int) * 1.5 * 24.0, cast(inf.props.height, Float) * 24.0);
            this.detectArea.setRelativePos(this, 0.0, -(this.detectArea.heiPx - this.hei) * 0.5);
            var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
            atk.areas.push(this.detectArea);
            atk.dynOnChargeStart = () -> {
            var levelMap: LevelMap;
            var cy2: Int;
            var max2: Float;
            var levelMap2: LevelMap;
            var value2: Float;
            var value3: Float;
            var max: Null<Float> = inf.props.height;
            var radius2: Float = inf.radius;
            var radius3: Float = inf.radius;
            var n: Int = this.cx + Std.int(radius3);
            for (x in this.cx - Std.int(radius2)...n) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                cy2 = this.cy;
                if (!(levelMap.hasColl(x, cy2))) {
                    max2 = cast(max, Float);
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    value2 = levelMap2.toCeilY(x, this.cy, null) + 1;
                    if (max2 < value2) {
                        value3 = max2;
                    } else {
                        value3 = value2;
                    }
                    max = value3;
                }
            }
            this.hitArea.heiPx = cast(max, Float) * 24.0;
            this.hitArea.setRelativePos(this, 0.0, -(this.hitArea.heiPx - this.hei) * 0.5);
            this.spr.get_anim().play("atkTornadoLoad", null, null).loop(null);
            atk.playChargeSfx(null, null);
            this.lookAt(this.aTarget);
            this._level.fx.chargeCkSpin(this, inf.charge);
            return;
        };
            atk.dynOnCharging = function(r): Void { this._level.fx.chargePunchGolem(this.__uid, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 200.0, r, 16777215); };
            atk.dynOnExecute = function(r: Float): Void {
                this.spr.get_anim().stopWithStateAnims();
                this.cd.setF("spinning", (cast(inf.props.duration, Float) + 0.01) * this.cd.baseFps, false);
                this.setAffectS(6, this.cd.getF("spinning") / this.cd.baseFps);
                this.lockAiS(this.cd.getF("spinning") / this.cd.baseFps + 0.2);
                this.spinning = true;
                atk.playReleaseSfx(1.0, this.isSpinning, false, 0.5, null);
            };
            atk.canUse = () -> this.aTarget != null;
        }
        {
            var inf2: Data.Mob_skill = super.getOldSkillInfos("cc");
            var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
            atk.addFrontCircle(inf2.radius, false, null);
            atk.dynOnChargeStart = () -> {
            this.spr.get_anim().play("atkLoad", null, null).loop(null);
            atk.playChargeSfx(null, null);
            return;
        };
            atk.dynOnAttackAnim = () -> {
            this.spr.get_anim().play("atk", null, null);
            atk.playReleaseSfx(null, null);
            this._level.fx.playEnmAnim("basherFxAtk/basherFxAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk.getCastSpeed(), null);
            return;
        };
            atk.dynOnTouchEntity = function(inf): Void {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
            };
        }
    }

    public override function fixedUpdate(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        super.fixedUpdate();
        if (this.isSpinning() && !super.isUnconscious() && !this._level.game.hasCinematic()) {
            if (this.affects[23].length <= 0 && !this.cd.has("atkTick")) {
                var inf: Data.Mob_skill = super.getOldSkillInfos("spin");
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.hitArea, null);
                }
                var atk: tool.atk.AttackData;
                atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                atk.addTag(9);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e2: Entity = e.next();
                    var detectArea: tool.Area;
                    detectArea = this.detectArea;
                    var flag: Bool;
                    if (e2.life > 0 && !e2.destroyed) {
                        if (e2.useRectHitbox) {
                            if (detectArea.isCircle) {
                                var value: Float;
                                if (detectArea.relativeTo == null) {
                                    value = detectArea.x;
                                } else {
                                    var relativeTo4: Entity = detectArea.relativeTo;
                                    var cx2: Int = relativeTo4.cx;
                                    var cx3: Float = relativeTo4.cx;
                                    var xr2: Float = relativeTo4.xr;
                                    var value2: Float = (cx3 + relativeTo4.xr) * 24.0;
                                    var relativeTo2: Entity = detectArea.relativeTo;
                                    value = value2 + detectArea.x * detectArea.relativeTo.dir;
                                }
                                var e1Cx: Int = e2.cx;
                                var e1Cx2: Float = e2.cx;
                                var e1Xr: Float = e2.xr;
                                var value3: Float = (e1Cx2 + e2.xr) * 24.0;
                                var e1Radius: Float = e2.radius;
                                var diff: Float = value3 - e2.radius;
                                var widPx2: Float = detectArea.widPx;
                                var flag2: Bool;
                                if (value >= diff - detectArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (detectArea.relativeTo == null) {
                                        value5 = detectArea.x;
                                    } else {
                                        var relativeTo5: Entity = detectArea.relativeTo;
                                        var cx4: Int = relativeTo5.cx;
                                        var cx5: Float = relativeTo5.cx;
                                        var xr4: Float = relativeTo5.xr;
                                        var value6: Float = (cx5 + relativeTo5.xr) * 24.0;
                                        var relativeTo6: Entity = detectArea.relativeTo;
                                        value5 = value6 + detectArea.x * detectArea.relativeTo.dir;
                                    }
                                    var e1Cx3: Int = e2.cx;
                                    var e1Cx4: Float = e2.cx;
                                    var e1Xr2: Float = e2.xr;
                                    var value7: Float = (e1Cx4 + e2.xr) * 24.0;
                                    var e1Radius2: Float = e2.radius;
                                    var value8: Float = value7 + e2.radius;
                                    var widPx3: Float = detectArea.widPx;
                                    flag2 = value5 < value8 + detectArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value9: Float;
                                    if (detectArea.relativeTo == null) {
                                        value9 = detectArea.y;
                                    } else {
                                        var relativeTo7: Entity = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo8: Entity = detectArea.relativeTo;
                                            var cy2: Int = relativeTo8.cy;
                                            var cy3: Float = relativeTo8.cy;
                                            var yr2: Float = relativeTo8.yr;
                                            var value10: Float = (cy3 + relativeTo8.yr) * 24.0;
                                            var relativeTo9: Entity = detectArea.relativeTo;
                                            value9 = value10 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo10: Entity = detectArea.relativeTo;
                                            var cy4: Int = relativeTo10.cy;
                                            var cy5: Float = relativeTo10.cy;
                                            var yr3: Float = relativeTo10.yr;
                                            var value11: Float = (cy5 + relativeTo10.yr) * 24.0;
                                            var hei3: Float = relativeTo10.hei;
                                            value9 = value11 - relativeTo10.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy: Int = e2.cy;
                                    var e1Cy2: Float = e2.cy;
                                    var e1Yr: Float = e2.yr;
                                    var value12: Float = (e1Cy2 + e2.yr) * 24.0;
                                    var e1Hei2: Float = e2.hei;
                                    var value13: Float = value12 - e2.hei * 0.5;
                                    var e1Hei3: Float = e2.hei;
                                    var value14: Float = value13 - e2.hei * 0.5;
                                    var widPx4: Float = detectArea.widPx;
                                    flag3 = value9 >= value14 - detectArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (detectArea.relativeTo == null) {
                                        value15 = detectArea.y;
                                    } else {
                                        var relativeTo11: Entity = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = detectArea.relativeTo;
                                            var cy6: Int = relativeTo12.cy;
                                            var cy7: Float = relativeTo12.cy;
                                            var yr4: Float = relativeTo12.yr;
                                            var value16: Float = (cy7 + relativeTo12.yr) * 24.0;
                                            var relativeTo13: Entity = detectArea.relativeTo;
                                            value15 = value16 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo14: Entity = detectArea.relativeTo;
                                            var cy8: Int = relativeTo14.cy;
                                            var cy9: Float = relativeTo14.cy;
                                            var yr5: Float = relativeTo14.yr;
                                            var value17: Float = (cy9 + relativeTo14.yr) * 24.0;
                                            var hei4: Float = relativeTo14.hei;
                                            value15 = value17 - relativeTo14.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy3: Int = e2.cy;
                                    var e1Cy4: Float = e2.cy;
                                    var e1Yr2: Float = e2.yr;
                                    var value18: Float = (e1Cy4 + e2.yr) * 24.0;
                                    var e1Hei4: Float = e2.hei;
                                    var value20: Float = value18 - e2.hei * 0.5;
                                    var e1Hei5: Float = e2.hei;
                                    var value21: Float = value20 + e2.hei * 0.5;
                                    var widPx5: Float = detectArea.widPx;
                                    flag = value15 < value21 + detectArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value22: Float;
                                if (detectArea.relativeTo == null) {
                                    value22 = detectArea.x;
                                } else {
                                    var relativeTo15: Entity = detectArea.relativeTo;
                                    var cx6: Int = relativeTo15.cx;
                                    var cx7: Float = relativeTo15.cx;
                                    var xr5: Float = relativeTo15.xr;
                                    var value23: Float = (cx7 + relativeTo15.xr) * 24.0;
                                    var relativeTo16: Entity = detectArea.relativeTo;
                                    value22 = value23 + detectArea.x * detectArea.relativeTo.dir;
                                }
                                var e1Cx5: Int = e2.cx;
                                var e1Cx6: Float = e2.cx;
                                var e1Xr3: Float = e2.xr;
                                var value24: Float = (e1Cx6 + e2.xr) * 24.0;
                                var e1Radius3: Float = e2.radius;
                                var diff: Float = value24 - e2.radius;
                                var widPx6: Float = detectArea.widPx;
                                var flag4: Bool;
                                if (value22 >= diff - detectArea.widPx * 0.5) {
                                    var value26: Float;
                                    if (detectArea.relativeTo == null) {
                                        value26 = detectArea.x;
                                    } else {
                                        var relativeTo17: Entity = detectArea.relativeTo;
                                        var cx8: Int = relativeTo17.cx;
                                        var cx9: Float = relativeTo17.cx;
                                        var xr6: Float = relativeTo17.xr;
                                        var value27: Float = (cx9 + relativeTo17.xr) * 24.0;
                                        var relativeTo18: Entity = detectArea.relativeTo;
                                        value26 = value27 + detectArea.x * detectArea.relativeTo.dir;
                                    }
                                    var e1Cx7: Int = e2.cx;
                                    var e1Cx8: Float = e2.cx;
                                    var e1Xr4: Float = e2.xr;
                                    var value28: Float = (e1Cx8 + e2.xr) * 24.0;
                                    var e1Radius4: Float = e2.radius;
                                    var value29: Float = value28 + e2.radius;
                                    var widPx7: Float = detectArea.widPx;
                                    flag4 = value26 < value29 + detectArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value30: Float;
                                    if (detectArea.relativeTo == null) {
                                        value30 = detectArea.y;
                                    } else {
                                        var relativeTo19: Entity = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo20: Entity = detectArea.relativeTo;
                                            var cy10: Int = relativeTo20.cy;
                                            var cy11: Float = relativeTo20.cy;
                                            var yr6: Float = relativeTo20.yr;
                                            var value31: Float = (cy11 + relativeTo20.yr) * 24.0;
                                            var relativeTo21: Entity = detectArea.relativeTo;
                                            value30 = value31 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo22: Entity = detectArea.relativeTo;
                                            var cy12: Int = relativeTo22.cy;
                                            var cy13: Float = relativeTo22.cy;
                                            var yr7: Float = relativeTo22.yr;
                                            var value32: Float = (cy13 + relativeTo22.yr) * 24.0;
                                            var hei5: Float = relativeTo22.hei;
                                            value30 = value32 - relativeTo22.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy5: Int = e2.cy;
                                    var e1Cy6: Float = e2.cy;
                                    var e1Yr3: Float = e2.yr;
                                    var value33: Float = (e1Cy6 + e2.yr) * 24.0;
                                    var e1Hei6: Float = e2.hei;
                                    var value34: Float = value33 - e2.hei * 0.5;
                                    var e1Hei7: Float = e2.hei;
                                    var value35: Float = value34 - e2.hei * 0.5;
                                    var heiPx2: Float = detectArea.heiPx;
                                    flag5 = value30 >= value35 - detectArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value36: Float;
                                    if (detectArea.relativeTo == null) {
                                        value36 = detectArea.y;
                                    } else {
                                        var relativeTo23: Entity = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo24: Entity = detectArea.relativeTo;
                                            var cy14: Int = relativeTo24.cy;
                                            var cy15: Float = relativeTo24.cy;
                                            var yr8: Float = relativeTo24.yr;
                                            var value37: Float = (cy15 + relativeTo24.yr) * 24.0;
                                            var relativeTo25: Entity = detectArea.relativeTo;
                                            value36 = value37 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo26: Entity = detectArea.relativeTo;
                                            var cy16: Int = relativeTo26.cy;
                                            var cy17: Float = relativeTo26.cy;
                                            var yr9: Float = relativeTo26.yr;
                                            var value38: Float = (cy17 + relativeTo26.yr) * 24.0;
                                            var hei6: Float = relativeTo26.hei;
                                            value36 = value38 - relativeTo26.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy7: Int = e2.cy;
                                    var e1Cy8: Float = e2.cy;
                                    var e1Yr4: Float = e2.yr;
                                    var value39: Float = (e1Cy8 + e2.yr) * 24.0;
                                    var e1Hei8: Float = e2.hei;
                                    var value40: Float = value39 - e2.hei * 0.5;
                                    var e1Hei9: Float = e2.hei;
                                    var value41: Float = value40 + e2.hei * 0.5;
                                    var heiPx3: Float = detectArea.heiPx;
                                    flag = value36 < value41 + detectArea.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (detectArea.isCircle) {
                                var value19: Float;
                                if (detectArea.relativeTo == null) {
                                    value19 = detectArea.x;
                                } else {
                                    var relativeTo27: Entity = detectArea.relativeTo;
                                    var cx10: Int = relativeTo27.cx;
                                    var cx11: Float = relativeTo27.cx;
                                    var xr7: Float = relativeTo27.xr;
                                    var value42: Float = cx11 + relativeTo27.xr;
                                    var relativeTo28: Entity = detectArea.relativeTo;
                                    value19 = value42 * 24.0 + detectArea.x * detectArea.relativeTo.dir;
                                }
                                var value43: Float;
                                if (detectArea.relativeTo == null) {
                                    value43 = detectArea.y;
                                } else {
                                    var relativeTo29: Entity = detectArea.relativeTo;
                                    if (detectArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo30: Entity = detectArea.relativeTo;
                                        var cy18: Int = relativeTo30.cy;
                                        var cy19: Float = relativeTo30.cy;
                                        var yr10: Float = relativeTo30.yr;
                                        var value44: Float = cy19 + relativeTo30.yr;
                                        var relativeTo31: Entity = detectArea.relativeTo;
                                        value43 = value44 * 24.0 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                    } else {
                                        var relativeTo32: Entity = detectArea.relativeTo;
                                        var cy20: Int = relativeTo32.cy;
                                        var cy21: Float = relativeTo32.cy;
                                        var yr11: Float = relativeTo32.yr;
                                        var value45: Float = cy21 + relativeTo32.yr;
                                        var hei7: Float = relativeTo32.hei;
                                        value43 = value45 * 24.0 - relativeTo32.hei * 0.5 + detectArea.y;
                                    }
                                }
                                var e1Cx9: Int = e2.cx;
                                var e1Cx10: Float = e2.cx;
                                var e1Xr5: Float = e2.xr;
                                var value46: Float = (e1Cx10 + e2.xr) * 24.0;
                                var e1Cy9: Int = e2.cy;
                                var e1Cy10: Float = e2.cy;
                                var e1Yr5: Float = e2.yr;
                                var value47: Float = (e1Cy10 + e2.yr) * 24.0;
                                var e1Hei10: Float = e2.hei;
                                var value48: Float = value47 - e2.hei * 0.5;
                                var widPx8: Float = detectArea.widPx;
                                var value49: Float = detectArea.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float = e2.radius;
                                var value50: Float = value49 + e2.radius;
                                var widPx9: Float = detectArea.widPx;
                                var wid: Float = detectArea.widPx / 24.0;
                                var e1Radius6: Float = e2.radius;
                                flag = (value19 - value46) * (value19 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value52: Float;
                                if (detectArea.relativeTo == null) {
                                    value52 = detectArea.x;
                                } else {
                                    var relativeTo33: Entity = detectArea.relativeTo;
                                    var cx12: Int = relativeTo33.cx;
                                    var cx13: Float = relativeTo33.cx;
                                    var xr8: Float = relativeTo33.xr;
                                    var value53: Float = cx13 + relativeTo33.xr;
                                    var relativeTo34: Entity = detectArea.relativeTo;
                                    value52 = value53 * 24.0 + detectArea.x * detectArea.relativeTo.dir;
                                }
                                var e1Cx11: Int = e2.cx;
                                var e1Cx12: Float = e2.cx;
                                var e1Xr6: Float = e2.xr;
                                var value54: Float = (e1Cx12 + e2.xr) * 24.0;
                                var widPx10: Float = detectArea.widPx;
                                var value55: Float = value52 - detectArea.widPx * 0.5;
                                var e1Radius7: Float = e2.radius;
                                var flag6: Bool;
                                if (value54 >= value55 - e2.radius * 0.75) {
                                    var value56: Float;
                                    if (detectArea.relativeTo == null) {
                                        value56 = detectArea.x;
                                    } else {
                                        var relativeTo35: Entity = detectArea.relativeTo;
                                        var cx14: Int = relativeTo35.cx;
                                        var cx15: Float = relativeTo35.cx;
                                        var xr9: Float = relativeTo35.xr;
                                        var value57: Float = cx15 + relativeTo35.xr;
                                        var relativeTo36: Entity = detectArea.relativeTo;
                                        value56 = value57 * 24.0 + detectArea.x * detectArea.relativeTo.dir;
                                    }
                                    var e1Cx13: Int = e2.cx;
                                    var e1Cx14: Float = e2.cx;
                                    var e1Xr7: Float = e2.xr;
                                    var value58: Float = e1Cx14 + e2.xr;
                                    var widPx11: Float = detectArea.widPx;
                                    var value59: Float = value56 + detectArea.widPx * 0.5;
                                    var e1Radius8: Float = e2.radius;
                                    flag6 = value58 * 24.0 < value59 + e2.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag9: Bool;
                                if (flag6) {
                                    var value60: Float;
                                    if (detectArea.relativeTo == null) {
                                        value60 = detectArea.y;
                                    } else {
                                        var relativeTo37: Entity = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo38: Entity = detectArea.relativeTo;
                                            var cy22: Int = relativeTo38.cy;
                                            var cy23: Float = relativeTo38.cy;
                                            var yr12: Float = relativeTo38.yr;
                                            var value61: Float = cy23 + relativeTo38.yr;
                                            var relativeTo39: Entity = detectArea.relativeTo;
                                            value60 = value61 * 24.0 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo40: Entity = detectArea.relativeTo;
                                            var cy24: Int = relativeTo40.cy;
                                            var cy25: Float = relativeTo40.cy;
                                            var yr13: Float = relativeTo40.yr;
                                            var value62: Float = cy25 + relativeTo40.yr;
                                            var hei8: Float = relativeTo40.hei;
                                            value60 = value62 * 24.0 - relativeTo40.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy11: Int = e2.cy;
                                    var e1Cy12: Float = e2.cy;
                                    var e1Yr6: Float = e2.yr;
                                    var value63: Float = (e1Cy12 + e2.yr) * 24.0;
                                    var e1Hei11: Float = e2.hei;
                                    var value64: Float = value63 - e2.hei * 0.5;
                                    var heiPx4: Float = detectArea.heiPx;
                                    var value65: Float = value60 - detectArea.heiPx * 0.5;
                                    var e1Radius9: Float = e2.radius;
                                    flag9 = value64 >= value65 - e2.radius * 0.75;
                                } else {
                                    flag9 = false;
                                }
                                if (flag9) {
                                    var value66: Float;
                                    if (detectArea.relativeTo == null) {
                                        value66 = detectArea.y;
                                    } else {
                                        var relativeTo41: Entity = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo42: Entity = detectArea.relativeTo;
                                            var cy26: Int = relativeTo42.cy;
                                            var cy27: Float = relativeTo42.cy;
                                            var yr14: Float = relativeTo42.yr;
                                            var value67: Float = cy27 + relativeTo42.yr;
                                            var relativeTo43: Entity = detectArea.relativeTo;
                                            value66 = value67 * 24.0 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo44: Entity = detectArea.relativeTo;
                                            var cy28: Int = relativeTo44.cy;
                                            var cy29: Float = relativeTo44.cy;
                                            var yr15: Float = relativeTo44.yr;
                                            var value68: Float = cy29 + relativeTo44.yr;
                                            var hei9: Float = relativeTo44.hei;
                                            value66 = value68 * 24.0 - relativeTo44.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy13: Int = e2.cy;
                                    var e1Cy14: Float = e2.cy;
                                    var e1Yr7: Float = e2.yr;
                                    var value69: Float = (e1Cy14 + e2.yr) * 24.0;
                                    var e1Hei12: Float = e2.hei;
                                    var value70: Float = value69 - e2.hei * 0.5;
                                    var heiPx5: Float = detectArea.heiPx;
                                    var value71: Float = value66 + detectArea.heiPx * 0.5;
                                    var e1Radius10: Float = e2.radius;
                                    flag = value70 < value71 + e2.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                    var flag11: Bool;
                    if (flag) {
                        var is2: Bool = Std.is(e2, en.inter.Door);
                        var flag12: Bool;
                        if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                            flag12 = false;
                        } else {
                            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                            var e1Cx15: Int = e2.cx;
                            var e1Cy15: Int = e2.cy;
                            if (e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei) {
                                var wid2: Int = levelMap.wid;
                                flag12 = levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                            } else {
                                flag12 = true;
                            }
                        }
                        var flag13: Bool;
                        if (flag12) {
                            var e1Cx16: Int = e2.cx;
                            var leftECx: Int = e2.cx - 1;
                            var e1Cy16: Int = e2.cy;
                            flag13 = super.sightCheckCase(leftECx, e2.cy, (null : Null<Int>)) || super.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                        } else {
                            var cx16: Int = this.cx;
                            var cx17: Float = this.cx;
                            var xr10: Float = this.xr;
                            var n8: Int = Std.int((cx17 + this.xr) * 24.0 / 24.0);
                            var cy30: Int = this.cy;
                            var cy31: Float = this.cy;
                            var yr16: Float = this.yr;
                            var value72: Float = (cy31 + this.yr) * 24.0;
                            var hei10: Float = this.hei;
                            var y: Int = Std.int((value72 - this.hei * 0.5) / 24.0);
                            var e1Cx17: Int = e2.cx;
                            var e1Cx18: Float = e2.cx;
                            var e1Xr8: Float = e2.xr;
                            var n10: Int = Std.int((e1Cx18 + e2.xr) * 24.0 / 24.0);
                            var e1Cy17: Int = e2.cy;
                            var e1Cy18: Float = e2.cy;
                            var e1Yr8: Float = e2.yr;
                            var value73: Float = (e1Cy18 + e2.yr) * 24.0;
                            var e1Hei13: Float = e2.hei;
                            var y2: Int = Std.int((value73 - e2.hei * 0.5) / 24.0);
                            if (pickLimit != null) {
                                var n12: Int = n8;
                                var n: Int = y;
                                var n2: Int = n10;
                                var n3: Int = y2;
                                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                                var levelMap3: LevelMap;
                                var collisions: Array<Int>;
                                var wid: Int;
                                var n13: Int;
                                var collision: Int;
                                var flag7: Bool;
                                if (n8 >= 0 && n8 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                    var flag16: Bool;
                                    if (n8 >= 0 && n8 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                        var wid3: Int = levelMap2.wid;
                                        flag16 = levelMap2.collisions[n8 + y * levelMap2.wid] & 1 != 0;
                                    } else {
                                        flag16 = true;
                                    }
                                    if (flag16) {
                                        var wid5: Int = levelMap2.wid;
                                        if (levelMap2.collisions[n8 + y * levelMap2.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (this._level == null) {
                                                    levelMap3 = null;
                                                } else {
                                                    levelMap3 = this._level.map;
                                                }
                                                if (n8 >= 0 && n8 < levelMap3.wid && y >= 0 && y < levelMap3.hei) {
                                                    collisions = cast levelMap3.collisions;
                                                    wid = levelMap3.wid;
                                                    n13 = n8 + y * wid;
                                                    collision = collisions[n13];
                                                    if (collision & 8 != 0) {
                                                        if (levelMap3.hasColl(n8, y + 1)) {
                                                            flag7 = ({ var probeY: Int = y - 1; n8 >= 0 && n8 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n8 + probeY * levelMap3.wid] & 512 != 0; });
                                                        } else {
                                                            flag7 = true;
                                                        }
                                                    } else {
                                                        flag7 = false;
                                                    }
                                                } else {
                                                    flag7 = false;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    if (pickFlag) {
                                        if (this._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = this._level.map;
                                        }
                                        if (n8 >= 0 && n8 < levelMap3.wid && y >= 0 && y < levelMap3.hei) {
                                            collisions = cast levelMap3.collisions;
                                            wid = levelMap3.wid;
                                            n13 = n8 + y * wid;
                                            collision = collisions[n13];
                                            if (collision & 8 != 0) {
                                                if (levelMap3.hasColl(n8, y + 1)) {
                                                    flag7 = ({ var probeY: Int = y - 1; n8 >= 0 && n8 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n8 + probeY * levelMap3.wid] & 512 != 0; });
                                                } else {
                                                    flag7 = true;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                }
                                var flag8: Bool;
                                if (!flag7) {
                                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                                    var pickLimit2: Int = cast(pickLimit, Int);
                                    var wid6: Int = levelMap4.wid;
                                    var cellIdx: Int = n8 + y * levelMap4.wid;
                                    if (cellIdx >= levelMap4.fastSpots.length) {
                                        flag8 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags> = cast levelMap4.fastSpots;
                                        var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                        flag8 = fastSpot != null
                                            && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0;
                                    }
                                } else {
                                    flag8 = true;
                                }
                                var flag17: Bool;
                                if (flag8) {
                                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap6: LevelMap;
                                    var collisions2: Array<Int>;
                                    var wid15: Int;
                                    var n15: Int;
                                    var collision2: Int;
                                    var flag10: Bool;
                                    if (n10 >= 0 && n10 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                        var flag18: Bool;
                                        if (n10 >= 0 && n10 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                            var wid7: Int = levelMap5.wid;
                                            flag18 = levelMap5.collisions[n10 + y2 * levelMap5.wid] & 1 != 0;
                                        } else {
                                            flag18 = true;
                                        }
                                        if (flag18) {
                                            var wid8: Int = levelMap5.wid;
                                            if (levelMap5.collisions[n10 + y2 * levelMap5.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap6 = null;
                                                    } else {
                                                        levelMap6 = this._level.map;
                                                    }
                                                    if (n10 >= 0 && n10 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) {
                                                        collisions2 = cast levelMap6.collisions;
                                                        wid15 = levelMap6.wid;
                                                        n15 = n10 + y2 * wid15;
                                                        collision2 = collisions2[n15];
                                                        if (collision2 & 8 != 0) {
                                                            if (levelMap6.hasColl(n10, y2 + 1)) {
                                                                flag10 = ({ var probeY: Int = y2 - 1; n10 >= 0 && n10 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n10 + probeY * levelMap6.wid] & 512 != 0; });
                                                            } else {
                                                                flag10 = true;
                                                            }
                                                        } else {
                                                            flag10 = false;
                                                        }
                                                    } else {
                                                        flag10 = false;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = true;
                                            }
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = this._level.map;
                                            }
                                            if (n10 >= 0 && n10 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) {
                                                collisions2 = cast levelMap6.collisions;
                                                wid15 = levelMap6.wid;
                                                n15 = n10 + y2 * wid15;
                                                collision2 = collisions2[n15];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap6.hasColl(n10, y2 + 1)) {
                                                        flag10 = ({ var probeY: Int = y2 - 1; n10 >= 0 && n10 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n10 + probeY * levelMap6.wid] & 512 != 0; });
                                                    } else {
                                                        flag10 = true;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    }
                                    var flag19: Bool;
                                    if (!flag10) {
                                        var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit3: Int = cast(pickLimit, Int);
                                        var wid9: Int = levelMap7.wid;
                                        var cellIdx: Int = n10 + y2 * levelMap7.wid;
                                        if (cellIdx >= levelMap7.fastSpots.length) {
                                            flag19 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags> = cast levelMap7.fastSpots;
                                            var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                            flag19 = fastSpot2 != null
                                                && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0;
                                        }
                                    } else {
                                        flag19 = true;
                                    }
                                    flag17 = !flag19;
                                } else {
                                    flag17 = true;
                                }
                                if (flag17) {
                                    flag13 = false;
                                } else {
                                    var dy: Int = y2 - y;
                                    var diff: Int = n10 - n8;
                                    var absDy: Int = (dy < 0 ? -dy : dy);
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var flag20: Bool = absDy > absDiff;
                                    if (flag20) {
                                        n12 = y;
                                        n = n8;
                                        n2 = y2;
                                        n3 = n10;
                                    }
                                    if (n2 < n12) {
                                        var n21: Int = n12;
                                        n12 = n2;
                                        n2 = n21;
                                        var n22: Int = n;
                                        n = n3;
                                        n3 = n22;
                                    }
                                    var diff2: Int = n2 - n12;
                                    var diff3: Int = n3 - n;
                                    var absDiff3: Int;
                                    var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                    absDiff3 = Math.floor(absDiff2);
                                    var n27: Int = Math.floor(diff2 / 2.0);
                                    var n4: Int = n;
                                    var n5: Int = (n < n3 ? 1 : -1);
                                    var flag21: Bool = true;
                                    if (flag20) {
                                        var n6: Int = n2 + 1;
                                        for (i in n12...n6) {
                                            var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                            var levelMap9: LevelMap;
                                            var collisions3: Array<Int>;
                                            var wid16: Int;
                                            var n28: Int;
                                            var collision3: Int;
                                            var flag14: Bool;
                                            if (n4 >= 0 && n4 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                                var flag22: Bool;
                                                if (n4 >= 0 && n4 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                                    var wid4: Int = levelMap8.wid;
                                                    flag22 = levelMap8.collisions[n4 + i * levelMap8.wid] & 1 != 0;
                                                } else {
                                                    flag22 = true;
                                                }
                                                if (flag22) {
                                                    var wid10: Int = levelMap8.wid;
                                                    if (levelMap8.collisions[n4 + i * levelMap8.wid] & 4 == 0) {
                                                        if (pickFlag) {
                                                            if (this._level == null) {
                                                                levelMap9 = null;
                                                            } else {
                                                                levelMap9 = this._level.map;
                                                            }
                                                            if (n4 >= 0 && n4 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                                collisions3 = cast levelMap9.collisions;
                                                                wid16 = levelMap9.wid;
                                                                n28 = n4 + i * wid16;
                                                                collision3 = collisions3[n28];
                                                                if (collision3 & 8 != 0) {
                                                                    if (levelMap9.hasColl(n4, i + 1)) {
                                                                        flag14 = ({ var probeY: Int = i - 1; n4 >= 0 && n4 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n4 + probeY * levelMap9.wid] & 512 != 0; });
                                                                    } else {
                                                                        flag14 = true;
                                                                    }
                                                                } else {
                                                                    flag14 = false;
                                                                }
                                                            } else {
                                                                flag14 = false;
                                                            }
                                                        } else {
                                                            flag14 = false;
                                                        }
                                                    } else {
                                                        flag14 = true;
                                                    }
                                                } else {
                                                    flag14 = true;
                                                }
                                            } else {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = this._level.map;
                                                    }
                                                    if (n4 >= 0 && n4 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        collisions3 = cast levelMap9.collisions;
                                                        wid16 = levelMap9.wid;
                                                        n28 = n4 + i * wid16;
                                                        collision3 = collisions3[n28];
                                                        if (collision3 & 8 != 0) {
                                                            if (levelMap9.hasColl(n4, i + 1)) {
                                                                flag14 = ({ var probeY: Int = i - 1; n4 >= 0 && n4 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n4 + probeY * levelMap9.wid] & 512 != 0; });
                                                            } else {
                                                                flag14 = true;
                                                            }
                                                        } else {
                                                            flag14 = false;
                                                        }
                                                    } else {
                                                        flag14 = false;
                                                    }
                                                } else {
                                                    flag14 = false;
                                                }
                                            }
                                            var flag15: Bool;
                                            if (!flag14) {
                                                var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                                var pickLimit4: Int = cast(pickLimit, Int);
                                                var wid11: Int = levelMap10.wid;
                                                var cellIdx: Int = n4 + i * levelMap10.wid;
                                                if (cellIdx >= levelMap10.fastSpots.length) {
                                                    flag15 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags> = cast levelMap10.fastSpots;
                                                    var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                                    flag15 = fastSpot3 != null
                                                        && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0;
                                                }
                                            } else {
                                                flag15 = true;
                                            }
                                            if (!flag15) {
                                                flag21 = false;
                                                break;
                                            }
                                            var diff: Int = n27 - absDiff3;
                                            n27 = diff;
                                            if (diff < 0) {
                                                n4 += n5;
                                                n27 += diff2;
                                            }
                                        }
                                    } else {
                                        var n31: Int = n2 + 1;
                                        for (i2 in n12...n31) {
                                            var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                            var levelMap12: LevelMap;
                                            var collisions4: Array<Int>;
                                            var wid17: Int;
                                            var n32: Int;
                                            var collision4: Int;
                                            var flag23: Bool;
                                            if (i2 >= 0 && i2 < levelMap11.wid && n4 >= 0 && n4 < levelMap11.hei) {
                                                var flag24: Bool;
                                                if (i2 >= 0 && i2 < levelMap11.wid && n4 >= 0 && n4 < levelMap11.hei) {
                                                    var wid12: Int = levelMap11.wid;
                                                    flag24 = levelMap11.collisions[i2 + n4 * levelMap11.wid] & 1 != 0;
                                                } else {
                                                    flag24 = true;
                                                }
                                                if (flag24) {
                                                    var wid13: Int = levelMap11.wid;
                                                    if (levelMap11.collisions[i2 + n4 * levelMap11.wid] & 4 == 0) {
                                                        if (pickFlag) {
                                                            if (this._level == null) {
                                                                levelMap12 = null;
                                                            } else {
                                                                levelMap12 = this._level.map;
                                                            }
                                                            if (i2 >= 0 && i2 < levelMap12.wid && n4 >= 0 && n4 < levelMap12.hei) {
                                                                collisions4 = cast levelMap12.collisions;
                                                                wid17 = levelMap12.wid;
                                                                n32 = i2 + n4 * wid17;
                                                                collision4 = collisions4[n32];
                                                                if (collision4 & 8 != 0) {
                                                                    if (levelMap12.hasColl(i2, n4 + 1)) {
                                                                        flag23 = ({ var probeY: Int = n4 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                                    } else {
                                                                        flag23 = true;
                                                                    }
                                                                } else {
                                                                    flag23 = false;
                                                                }
                                                            } else {
                                                                flag23 = false;
                                                            }
                                                        } else {
                                                            flag23 = false;
                                                        }
                                                    } else {
                                                        flag23 = true;
                                                    }
                                                } else {
                                                    flag23 = true;
                                                }
                                            } else {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = this._level.map;
                                                    }
                                                    if (i2 >= 0 && i2 < levelMap12.wid && n4 >= 0 && n4 < levelMap12.hei) {
                                                        collisions4 = cast levelMap12.collisions;
                                                        wid17 = levelMap12.wid;
                                                        n32 = i2 + n4 * wid17;
                                                        collision4 = collisions4[n32];
                                                        if (collision4 & 8 != 0) {
                                                            if (levelMap12.hasColl(i2, n4 + 1)) {
                                                                flag23 = ({ var probeY: Int = n4 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                            } else {
                                                                flag23 = true;
                                                            }
                                                        } else {
                                                            flag23 = false;
                                                        }
                                                    } else {
                                                        flag23 = false;
                                                    }
                                                } else {
                                                    flag23 = false;
                                                }
                                            }
                                            var flag25: Bool;
                                            if (!flag23) {
                                                var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                                var pickLimit5: Int = cast(pickLimit, Int);
                                                var wid14: Int = levelMap13.wid;
                                                var cellIdx: Int = i2 + n4 * levelMap13.wid;
                                                if (cellIdx >= levelMap13.fastSpots.length) {
                                                    flag25 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags> = cast levelMap13.fastSpots;
                                                    var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                                    flag25 = fastSpot4 != null
                                                        && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0;
                                                }
                                            } else {
                                                flag25 = true;
                                            }
                                            if (!flag25) {
                                                flag21 = false;
                                                break;
                                            }
                                            var diff: Int = n27 - absDiff3;
                                            n27 = diff;
                                            if (diff < 0) {
                                                n4 += n5;
                                                n27 += diff2;
                                            }
                                        }
                                    }
                                    flag13 = flag21;
                                }
                            } else {
                                var n35: Int = n8;
                                var n36: Int = y;
                                var n37: Int = n10;
                                var n38: Int = y2;
                                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (isPositionEmptyWithoutOneWay(n8, y) && isPositionEmptyWithoutOneWay(n10, y2)) {
                                    var dy: Int = y2 - y;
                                    var diff: Int = n10 - n8;
                                    var absDy: Int = (dy < 0 ? -dy : dy);
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var flag26: Bool = absDy > absDiff;
                                    if (flag26) {
                                        n35 = y;
                                        n36 = n8;
                                        n37 = y2;
                                        n38 = n10;
                                    }
                                    if (n37 < n35) {
                                        var n43: Int = n35;
                                        n35 = n37;
                                        n37 = n43;
                                        var n44: Int = n36;
                                        n36 = n38;
                                        n38 = n44;
                                    }
                                    var diff2: Int = n37 - n35;
                                    var diff3: Int = n38 - n36;
                                    var absDiff3: Int;
                                    var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                    absDiff3 = Math.floor(absDiff2);
                                    var n49: Int = Math.floor(diff2 / 2.0);
                                    var n50: Int = n36;
                                    var n51: Int = (n36 < n38 ? 1 : -1);
                                    var flag27: Bool = true;
                                    if (flag26) {
                                        var n52: Int = n37 + 1;
                                        for (i3 in n35...n52) {
                                            var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(n50, i3);
                                            if (!isPositionEmptyWithoutOneWay2) {
                                                flag27 = false;
                                                break;
                                            }
                                            var diff: Int = n49 - absDiff3;
                                            n49 = diff;
                                            if (diff < 0) {
                                                n50 += n51;
                                                n49 += diff2;
                                            }
                                        }
                                    } else {
                                        var n54: Int = n37 + 1;
                                        for (i4 in n35...n54) {
                                            var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(i4, n50);
                                            if (!isPositionEmptyWithoutOneWay2) {
                                                flag27 = false;
                                                break;
                                            }
                                            var diff: Int = n49 - absDiff3;
                                            n49 = diff;
                                            if (diff < 0) {
                                                n50 += n51;
                                                n49 += diff2;
                                            }
                                        }
                                    }
                                    flag13 = flag27;
                                } else {
                                    flag13 = false;
                                }
                            }
                        }
                        flag11 = !flag13;
                    } else {
                        flag11 = true;
                    }
                    if (flag11) {
                        continue;
                    }
                    e2.setAffectS(68, 0.1);
                    var e1Dx: Float = e2.dx;
                    var e1Cx19: Int = e2.cx;
                    var e1Cx20: Float = e2.cx;
                    var e1Xr9: Float = e2.xr;
                    var value74: Float = e1Cx20 + e2.xr;
                    var cx18: Int = this.cx;
                    var cx19: Float = this.cx;
                    var xr11: Float = this.xr;
                    var n56: Int = ((cx19 + this.xr) * 24.0 < value74 * 24.0 ? -1 : 1);
                    var e1Cx21: Int = e2.cx;
                    var e1Cx22: Float = e2.cx;
                    var e1Xr10: Float = e2.xr;
                    var value75: Float = e1Cx22 + e2.xr;
                    var cx20: Int = this.cx;
                    var cx21: Float = this.cx;
                    var xr12: Float = this.xr;
                    var value76: Float = value75 - (cx21 + this.xr);
                    var e1Cy19: Int = e2.cy;
                    var e1Cy20: Float = e2.cy;
                    var e1Yr9: Float = e2.yr;
                    var value77: Float = e1Cy20 + e2.yr;
                    var e1Hei14: Float = e2.hei;
                    var value78: Float = value77 - 0.020833333333333332 * e2.hei;
                    var cy32: Int = this.cy;
                    var cy33: Float = this.cy;
                    var yr17: Float = this.yr;
                    var value79: Float = cy33 + this.yr;
                    var hei11: Float = this.hei;
                    var value80: Float = value79 - 0.020833333333333332 * this.hei;
                    var dist: Float = Math.sqrt(value76 * value76 + (value78 - value80) * (value78 - value80));
                    var infProps: Data.Mob_skill_props = inf.props;
                    var value82: Float = 1.0 - dist / cast(inf.props.range, Int);
                    e2.dx = e1Dx + 0.3 * n56 * (value82 < 0.0 ? 0.0 : value82);
                    var is3: Bool = Std.is(e2, en.Hero);
                    var flag30: Bool;
                    if (is3) {
                        var e1Cx23: Int = e2.cx;
                        var e1Cx24: Float = e2.cx;
                        var e1Xr11: Float = e2.xr;
                        var value83: Float = e1Cx24 + e2.xr;
                        var cx22: Int = this.cx;
                        var cx23: Float = this.cx;
                        var xr3: Float = this.xr;
                        var value84: Float = value83 - (cx23 + this.xr);
                        var e1Cy21: Int = e2.cy;
                        var e1Cy22: Float = e2.cy;
                        var e1Yr10: Float = e2.yr;
                        var value85: Float = e1Cy22 + e2.yr;
                        var e1Hei: Float = e2.hei;
                        var value86: Float = value85 - 0.020833333333333332 * e2.hei;
                        var cy34: Int = this.cy;
                        var cy35: Float = this.cy;
                        var yr18: Float = this.yr;
                        var value87: Float = cy35 + this.yr;
                        var hei2: Float = this.hei;
                        var value88: Float = value87 - 0.020833333333333332 * this.hei;
                        var dist: Float = Math.sqrt(value84 * value84 + (value86 - value88) * (value86 - value88));
                        var infProps2: Data.Mob_skill_props = inf.props;
                        flag30 = dist <= cast(inf.props.range, Int);
                    } else {
                        flag30 = false;
                    }
                    if (flag30) {
                        var e1_2: en.Hero = (cast e2 : en.Hero);
                        var cd4: tool.Cooldown = e1_2.cd;
                        var exists: Bool = e1_2.cd.has("wallMaintain");
                        var flag31: Bool;
                        if (exists) {
                            var cd5: tool.Cooldown = e1_2.cd;
                            var get2: Dynamic = e1_2.cd.fastCheck.get(e1_2.cd.key("wallMaintain"));
                            var toolCdInst: tool.Cooldown.ToolCdInst = get2;
                            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                            var cd6: tool.Cooldown = e1_2.cd;
                            flag31 = frames / e1_2.cd.baseFps <= 0.1;
                        } else {
                            flag31 = true;
                        }
                        if (!flag31) {
                            var cd7: tool.Cooldown = e1_2.cd;
                            var cd2: tool.Cooldown = e1_2.cd;
                            var cd3: tool.Cooldown = e1_2.cd;
                            var get3: Dynamic = e1_2.cd.fastCheck.get(e1_2.cd.key("wallMaintain"));
                            var toolCdInst: tool.Cooldown.ToolCdInst = get3;
                            var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                            var cd8: tool.Cooldown = e1_2.cd;
                            var value90: Float = frames2 / e1_2.cd.baseFps - 0.1;
                            var baseFps: Float;
                            baseFps = cd2.baseFps;
                            cd7.setF("wallMaintain", value90 * cd2.baseFps, false);
                        }
                    }
                    var hitArea: tool.Area;
                    hitArea = this.hitArea;
                    var flag32: Bool;
                    if (e2.life > 0 && !e2.destroyed) {
                        if (e2.useRectHitbox) {
                            if (hitArea.isCircle) {
                                var value91: Float;
                                if (hitArea.relativeTo == null) {
                                    value91 = hitArea.x;
                                } else {
                                    var relativeTo45: Entity = hitArea.relativeTo;
                                    var cx24: Int = relativeTo45.cx;
                                    var cx25: Float = relativeTo45.cx;
                                    var xr13: Float = relativeTo45.xr;
                                    var value92: Float = (cx25 + relativeTo45.xr) * 24.0;
                                    var relativeTo3: Entity = hitArea.relativeTo;
                                    value91 = value92 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx25: Int = e2.cx;
                                var e1Cx26: Float = e2.cx;
                                var e1Xr12: Float = e2.xr;
                                var value93: Float = (e1Cx26 + e2.xr) * 24.0;
                                var e1Radius11: Float = e2.radius;
                                var diff: Float = value93 - e2.radius;
                                var widPx12: Float = hitArea.widPx;
                                var flag33: Bool;
                                if (value91 >= diff - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value95: Float;
                                    if (hitArea.relativeTo == null) {
                                        value95 = hitArea.x;
                                    } else {
                                        var relativeTo46: Entity = hitArea.relativeTo;
                                        var cx26: Int = relativeTo46.cx;
                                        var cx27: Float = relativeTo46.cx;
                                        var xr14: Float = relativeTo46.xr;
                                        var value96: Float = (cx27 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity = hitArea.relativeTo;
                                        value95 = value96 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx27: Int = e2.cx;
                                    var e1Cx28: Float = e2.cx;
                                    var e1Xr13: Float = e2.xr;
                                    var value97: Float = (e1Cx28 + e2.xr) * 24.0;
                                    var e1Radius12: Float = e2.radius;
                                    var value98: Float = value97 + e2.radius;
                                    var widPx13: Float = hitArea.widPx;
                                    flag33 = value95 < value98 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag33 = false;
                                }
                                var flag34: Bool;
                                if (flag33) {
                                    var value99: Float;
                                    if (hitArea.relativeTo == null) {
                                        value99 = hitArea.y;
                                    } else {
                                        var relativeTo48: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity = hitArea.relativeTo;
                                            var cy36: Int = relativeTo49.cy;
                                            var cy37: Float = relativeTo49.cy;
                                            var yr19: Float = relativeTo49.yr;
                                            var value100: Float = (cy37 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity = hitArea.relativeTo;
                                            value99 = value100 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo51: Entity = hitArea.relativeTo;
                                            var cy38: Int = relativeTo51.cy;
                                            var cy39: Float = relativeTo51.cy;
                                            var yr20: Float = relativeTo51.yr;
                                            var value101: Float = (cy39 + relativeTo51.yr) * 24.0;
                                            var hei12: Float = relativeTo51.hei;
                                            value99 = value101 - relativeTo51.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy23: Int = e2.cy;
                                    var e1Cy24: Float = e2.cy;
                                    var e1Yr11: Float = e2.yr;
                                    var value102: Float = (e1Cy24 + e2.yr) * 24.0;
                                    var e1Hei15: Float = e2.hei;
                                    var value103: Float = value102 - e2.hei * 0.5;
                                    var e1Hei16: Float = e2.hei;
                                    var value104: Float = value103 - e2.hei * 0.5;
                                    var widPx14: Float = hitArea.widPx;
                                    flag34 = value99 >= value104 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag34 = false;
                                }
                                if (flag34) {
                                    var value105: Float;
                                    if (hitArea.relativeTo == null) {
                                        value105 = hitArea.y;
                                    } else {
                                        var relativeTo52: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity = hitArea.relativeTo;
                                            var cy40: Int = relativeTo53.cy;
                                            var cy41: Float = relativeTo53.cy;
                                            var yr21: Float = relativeTo53.yr;
                                            var value106: Float = (cy41 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity = hitArea.relativeTo;
                                            value105 = value106 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo55: Entity = hitArea.relativeTo;
                                            var cy42: Int = relativeTo55.cy;
                                            var cy43: Float = relativeTo55.cy;
                                            var yr22: Float = relativeTo55.yr;
                                            var value107: Float = (cy43 + relativeTo55.yr) * 24.0;
                                            var hei13: Float = relativeTo55.hei;
                                            value105 = value107 - relativeTo55.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy25: Int = e2.cy;
                                    var e1Cy26: Float = e2.cy;
                                    var e1Yr12: Float = e2.yr;
                                    var value108: Float = (e1Cy26 + e2.yr) * 24.0;
                                    var e1Hei17: Float = e2.hei;
                                    var value109: Float = value108 - e2.hei * 0.5;
                                    var e1Hei18: Float = e2.hei;
                                    var value110: Float = value109 + e2.hei * 0.5;
                                    var widPx15: Float = hitArea.widPx;
                                    flag32 = value105 < value110 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag32 = false;
                                }
                            } else {
                                var value111: Float;
                                if (hitArea.relativeTo == null) {
                                    value111 = hitArea.x;
                                } else {
                                    var relativeTo56: Entity = hitArea.relativeTo;
                                    var cx28: Int = relativeTo56.cx;
                                    var cx29: Float = relativeTo56.cx;
                                    var xr15: Float = relativeTo56.xr;
                                    var value112: Float = (cx29 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity = hitArea.relativeTo;
                                    value111 = value112 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx29: Int = e2.cx;
                                var e1Cx30: Float = e2.cx;
                                var e1Xr14: Float = e2.xr;
                                var value113: Float = (e1Cx30 + e2.xr) * 24.0;
                                var e1Radius13: Float = e2.radius;
                                var diff: Float = value113 - e2.radius;
                                var widPx16: Float = hitArea.widPx;
                                var flag35: Bool;
                                if (value111 >= diff - hitArea.widPx * 0.5) {
                                    var value115: Float;
                                    if (hitArea.relativeTo == null) {
                                        value115 = hitArea.x;
                                    } else {
                                        var relativeTo58: Entity = hitArea.relativeTo;
                                        var cx30: Int = relativeTo58.cx;
                                        var cx31: Float = relativeTo58.cx;
                                        var xr16: Float = relativeTo58.xr;
                                        var value116: Float = (cx31 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity = hitArea.relativeTo;
                                        value115 = value116 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx31: Int = e2.cx;
                                    var e1Cx32: Float = e2.cx;
                                    var e1Xr15: Float = e2.xr;
                                    var value117: Float = (e1Cx32 + e2.xr) * 24.0;
                                    var e1Radius14: Float = e2.radius;
                                    var value118: Float = value117 + e2.radius;
                                    var widPx17: Float = hitArea.widPx;
                                    flag35 = value115 < value118 + hitArea.widPx * 0.5;
                                } else {
                                    flag35 = false;
                                }
                                var flag36: Bool;
                                if (flag35) {
                                    var value119: Float;
                                    if (hitArea.relativeTo == null) {
                                        value119 = hitArea.y;
                                    } else {
                                        var relativeTo60: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity = hitArea.relativeTo;
                                            var cy44: Int = relativeTo61.cy;
                                            var cy45: Float = relativeTo61.cy;
                                            var yr23: Float = relativeTo61.yr;
                                            var value120: Float = (cy45 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity = hitArea.relativeTo;
                                            value119 = value120 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo63: Entity = hitArea.relativeTo;
                                            var cy46: Int = relativeTo63.cy;
                                            var cy47: Float = relativeTo63.cy;
                                            var yr24: Float = relativeTo63.yr;
                                            var value121: Float = (cy47 + relativeTo63.yr) * 24.0;
                                            var hei14: Float = relativeTo63.hei;
                                            value119 = value121 - relativeTo63.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy27: Int = e2.cy;
                                    var e1Cy28: Float = e2.cy;
                                    var e1Yr13: Float = e2.yr;
                                    var value122: Float = (e1Cy28 + e2.yr) * 24.0;
                                    var e1Hei19: Float = e2.hei;
                                    var value123: Float = value122 - e2.hei * 0.5;
                                    var e1Hei20: Float = e2.hei;
                                    var value124: Float = value123 - e2.hei * 0.5;
                                    var heiPx6: Float = hitArea.heiPx;
                                    flag36 = value119 >= value124 - hitArea.heiPx * 0.5;
                                } else {
                                    flag36 = false;
                                }
                                if (flag36) {
                                    var value125: Float;
                                    if (hitArea.relativeTo == null) {
                                        value125 = hitArea.y;
                                    } else {
                                        var relativeTo64: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity = hitArea.relativeTo;
                                            var cy48: Int = relativeTo65.cy;
                                            var cy49: Float = relativeTo65.cy;
                                            var yr25: Float = relativeTo65.yr;
                                            var value126: Float = (cy49 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity = hitArea.relativeTo;
                                            value125 = value126 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo67: Entity = hitArea.relativeTo;
                                            var cy50: Int = relativeTo67.cy;
                                            var cy51: Float = relativeTo67.cy;
                                            var yr26: Float = relativeTo67.yr;
                                            var value127: Float = (cy51 + relativeTo67.yr) * 24.0;
                                            var hei15: Float = relativeTo67.hei;
                                            value125 = value127 - relativeTo67.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy29: Int = e2.cy;
                                    var e1Cy30: Float = e2.cy;
                                    var e1Yr14: Float = e2.yr;
                                    var value128: Float = (e1Cy30 + e2.yr) * 24.0;
                                    var e1Hei21: Float = e2.hei;
                                    var value129: Float = value128 - e2.hei * 0.5;
                                    var e1Hei22: Float = e2.hei;
                                    var value130: Float = value129 + e2.hei * 0.5;
                                    var heiPx7: Float = hitArea.heiPx;
                                    flag32 = value125 < value130 + hitArea.heiPx * 0.5;
                                } else {
                                    flag32 = false;
                                }
                            }
                        } else {
                            if (hitArea.isCircle) {
                                var value131: Float;
                                if (hitArea.relativeTo == null) {
                                    value131 = hitArea.x;
                                } else {
                                    var relativeTo68: Entity = hitArea.relativeTo;
                                    var cx32: Int = relativeTo68.cx;
                                    var cx33: Float = relativeTo68.cx;
                                    var xr17: Float = relativeTo68.xr;
                                    var value132: Float = cx33 + relativeTo68.xr;
                                    var relativeTo69: Entity = hitArea.relativeTo;
                                    value131 = value132 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var value133: Float;
                                if (hitArea.relativeTo == null) {
                                    value133 = hitArea.y;
                                } else {
                                    var relativeTo70: Entity = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity = hitArea.relativeTo;
                                        var cy52: Int = relativeTo71.cy;
                                        var cy53: Float = relativeTo71.cy;
                                        var yr27: Float = relativeTo71.yr;
                                        var value134: Float = cy53 + relativeTo71.yr;
                                        var relativeTo72: Entity = hitArea.relativeTo;
                                        value133 = value134 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo73: Entity = hitArea.relativeTo;
                                        var cy54: Int = relativeTo73.cy;
                                        var cy55: Float = relativeTo73.cy;
                                        var yr28: Float = relativeTo73.yr;
                                        var value135: Float = cy55 + relativeTo73.yr;
                                        var hei16: Float = relativeTo73.hei;
                                        value133 = value135 * 24.0 - relativeTo73.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cx33: Int = e2.cx;
                                var e1Cx34: Float = e2.cx;
                                var e1Xr16: Float = e2.xr;
                                var value136: Float = (e1Cx34 + e2.xr) * 24.0;
                                var e1Cy31: Int = e2.cy;
                                var e1Cy32: Float = e2.cy;
                                var e1Yr15: Float = e2.yr;
                                var value137: Float = (e1Cy32 + e2.yr) * 24.0;
                                var e1Hei23: Float = e2.hei;
                                var value138: Float = value137 - e2.hei * 0.5;
                                var widPx18: Float = hitArea.widPx;
                                var value139: Float = hitArea.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius15: Float = e2.radius;
                                var value140: Float = value139 + e2.radius;
                                var widPx19: Float = hitArea.widPx;
                                var wid: Float = hitArea.widPx / 24.0;
                                var e1Radius16: Float = e2.radius;
                                flag32 = (value131 - value136) * (value131 - value136) + (value133 - value138) * (value133 - value138) <= value140 * (wid * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value142: Float;
                                if (hitArea.relativeTo == null) {
                                    value142 = hitArea.x;
                                } else {
                                    var relativeTo74: Entity = hitArea.relativeTo;
                                    var cx34: Int = relativeTo74.cx;
                                    var cx35: Float = relativeTo74.cx;
                                    var xr18: Float = relativeTo74.xr;
                                    var value143: Float = cx35 + relativeTo74.xr;
                                    var relativeTo75: Entity = hitArea.relativeTo;
                                    value142 = value143 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx35: Int = e2.cx;
                                var e1Cx36: Float = e2.cx;
                                var e1Xr17: Float = e2.xr;
                                var value144: Float = (e1Cx36 + e2.xr) * 24.0;
                                var widPx20: Float = hitArea.widPx;
                                var value145: Float = value142 - hitArea.widPx * 0.5;
                                var e1Radius17: Float = e2.radius;
                                var flag37: Bool;
                                if (value144 >= value145 - e2.radius * 0.75) {
                                    var value146: Float;
                                    if (hitArea.relativeTo == null) {
                                        value146 = hitArea.x;
                                    } else {
                                        var relativeTo76: Entity = hitArea.relativeTo;
                                        var cx36: Int = relativeTo76.cx;
                                        var cx37: Float = relativeTo76.cx;
                                        var xr19: Float = relativeTo76.xr;
                                        var value147: Float = cx37 + relativeTo76.xr;
                                        var relativeTo77: Entity = hitArea.relativeTo;
                                        value146 = value147 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx37: Int = e2.cx;
                                    var e1Cx38: Float = e2.cx;
                                    var e1Xr18: Float = e2.xr;
                                    var value148: Float = e1Cx38 + e2.xr;
                                    var widPx21: Float = hitArea.widPx;
                                    var value149: Float = value146 + hitArea.widPx * 0.5;
                                    var e1Radius18: Float = e2.radius;
                                    flag37 = value148 * 24.0 < value149 + e2.radius * 0.75;
                                } else {
                                    flag37 = false;
                                }
                                var flag38: Bool;
                                if (flag37) {
                                    var value150: Float;
                                    if (hitArea.relativeTo == null) {
                                        value150 = hitArea.y;
                                    } else {
                                        var relativeTo78: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity = hitArea.relativeTo;
                                            var cy56: Int = relativeTo79.cy;
                                            var cy57: Float = relativeTo79.cy;
                                            var yr29: Float = relativeTo79.yr;
                                            var value151: Float = cy57 + relativeTo79.yr;
                                            var relativeTo80: Entity = hitArea.relativeTo;
                                            value150 = value151 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo81: Entity = hitArea.relativeTo;
                                            var cy58: Int = relativeTo81.cy;
                                            var cy59: Float = relativeTo81.cy;
                                            var yr30: Float = relativeTo81.yr;
                                            var value152: Float = cy59 + relativeTo81.yr;
                                            var hei17: Float = relativeTo81.hei;
                                            value150 = value152 * 24.0 - relativeTo81.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy33: Int = e2.cy;
                                    var e1Cy34: Float = e2.cy;
                                    var e1Yr16: Float = e2.yr;
                                    var value153: Float = (e1Cy34 + e2.yr) * 24.0;
                                    var e1Hei24: Float = e2.hei;
                                    var value154: Float = value153 - e2.hei * 0.5;
                                    var heiPx8: Float = hitArea.heiPx;
                                    var value155: Float = value150 - hitArea.heiPx * 0.5;
                                    var e1Radius19: Float = e2.radius;
                                    flag38 = value154 >= value155 - e2.radius * 0.75;
                                } else {
                                    flag38 = false;
                                }
                                if (flag38) {
                                    var value156: Float;
                                    if (hitArea.relativeTo == null) {
                                        value156 = hitArea.y;
                                    } else {
                                        var relativeTo82: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity = hitArea.relativeTo;
                                            var cy60: Int = relativeTo83.cy;
                                            var cy61: Float = relativeTo83.cy;
                                            var yr31: Float = relativeTo83.yr;
                                            var value157: Float = cy61 + relativeTo83.yr;
                                            var relativeTo84: Entity = hitArea.relativeTo;
                                            value156 = value157 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo85: Entity = hitArea.relativeTo;
                                            var cy62: Int = relativeTo85.cy;
                                            var cy63: Float = relativeTo85.cy;
                                            var yr32: Float = relativeTo85.yr;
                                            var value158: Float = cy63 + relativeTo85.yr;
                                            var hei18: Float = relativeTo85.hei;
                                            value156 = value158 * 24.0 - relativeTo85.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy35: Int = e2.cy;
                                    var e1Cy36: Float = e2.cy;
                                    var e1Yr17: Float = e2.yr;
                                    var value159: Float = (e1Cy36 + e2.yr) * 24.0;
                                    var e1Hei25: Float = e2.hei;
                                    var value160: Float = value159 - e2.hei * 0.5;
                                    var heiPx9: Float = hitArea.heiPx;
                                    var value161: Float = value156 + hitArea.heiPx * 0.5;
                                    var e1Radius20: Float = e2.radius;
                                    flag32 = value160 < value161 + e2.radius * 0.75;
                                } else {
                                    flag32 = false;
                                }
                            }
                        }
                    } else {
                        flag32 = false;
                    }
                    if (flag32) {
                        var cd9: tool.Cooldown = this.cd;
                        var infProps3: Data.Mob_skill_props = inf.props;
                        var propsTick: Float = cast(inf.props.tick, Float);
                        var cd10: tool.Cooldown = this.cd;
                        cd9.setF("atkTick", propsTick * this.cd.baseFps, false);
                        tool.atk.AttackUtils.hit(atk, e2);
                        if (atk.isSuccess()) {
                            var dir: Int;
                            dir = this.dir;
                            e2.bump(this.dir * 0.05, 0.0, null);
                        }
                    }
                }
            }
        }
        if (this.cd.has("spinning")) {
            if (!super.isUnconscious()) {
                if (this.affects[23].length > 0) {
                    this.stopSpin();
                }
            } else {
                this.stopSpin();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isSpinning()) {
            var spr: HSprite = this.spr;
            spr.scaleX = -1.0;
            this.spin += super.get_tmod();
            if (!this.cd.hasSetF("fxTornado", 0.03 * this.cd.baseFps, false)) {
                this._level.fx.tornadoCK(this, super.getOldSkillInfos("spin").radius * 24.0, this.hitArea.heiPx / 24.0 * 24.0, 0.0, 13224393, 15465860);
            }
        } else {
            this.spin = 0.0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.CastleKnight.__eclids;
    }
}
