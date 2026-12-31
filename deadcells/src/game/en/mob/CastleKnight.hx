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
        e.init();
        return e;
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
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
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
        var flag: Bool;
        var levelMap3: LevelMap;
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
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("spin");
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
                var spin = this.cd.fastCheck.get(this.cd.key("spinning"));
                this.setAffectS(6, (spin == null ? 0.0 : spin.frames) / this.cd.baseFps);
                var lock = this.cd.fastCheck.get(this.cd.key("spinning"));
                this.lockAiS((lock == null ? 0.0 : lock.frames) / this.cd.baseFps + 0.2);
                this.spinning = true;
                atk.playReleaseSfx(1.0, this.isSpinning, false, 0.5, null);
            };
            atk.canUse = () -> this.aTarget != null;
        }
        {
            var inf2: Rows.MobSkillRow = super.getOldSkillInfos("cc");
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
                var inf: Rows.MobSkillRow;
                inf = super.getOldSkillInfos("spin");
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
                    var team: tool.Team;
                    team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e2: Entity;
                    e2 = e.next();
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
                                    var relativeTo4: Entity;
                                    relativeTo4 = detectArea.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo4.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo4.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo4.xr;
                                    var value2: Float;
                                    value2 = (cx3 + relativeTo4.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = detectArea.relativeTo;
                                    value = value2 + detectArea.x * detectArea.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e2.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e2.cx;
                                var e1Xr: Float;
                                e1Xr = e2.xr;
                                var value3: Float;
                                value3 = (e1Cx2 + e2.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e2.radius;
                                var diff: Float;
                                diff = value3 - e2.radius;
                                var widPx2: Float;
                                widPx2 = detectArea.widPx;
                                var flag2: Bool;
                                if (value >= diff - detectArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (detectArea.relativeTo == null) {
                                        value5 = detectArea.x;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = detectArea.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo5.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo5.cx;
                                        var xr4: Float;
                                        xr4 = relativeTo5.xr;
                                        var value6: Float;
                                        value6 = (cx5 + relativeTo5.xr) * 24.0;
                                        var relativeTo6: Entity;
                                        relativeTo6 = detectArea.relativeTo;
                                        value5 = value6 + detectArea.x * detectArea.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e2.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e2.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e2.xr;
                                    var value7: Float;
                                    value7 = (e1Cx4 + e2.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e2.radius;
                                    var value8: Float;
                                    value8 = value7 + e2.radius;
                                    var widPx3: Float;
                                    widPx3 = detectArea.widPx;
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
                                        var relativeTo7: Entity;
                                        relativeTo7 = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo8: Entity;
                                            relativeTo8 = detectArea.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo8.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo8.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo8.yr;
                                            var value10: Float;
                                            value10 = (cy3 + relativeTo8.yr) * 24.0;
                                            var relativeTo9: Entity;
                                            relativeTo9 = detectArea.relativeTo;
                                            value9 = value10 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo10: Entity;
                                            relativeTo10 = detectArea.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo10.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo10.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo10.yr;
                                            var value11: Float;
                                            value11 = (cy5 + relativeTo10.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo10.hei;
                                            value9 = value11 - relativeTo10.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e2.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e2.cy;
                                    var e1Yr: Float;
                                    e1Yr = e2.yr;
                                    var value12: Float;
                                    value12 = (e1Cy2 + e2.yr) * 24.0;
                                    var e1Hei2: Float;
                                    e1Hei2 = e2.hei;
                                    var value13: Float;
                                    value13 = value12 - e2.hei * 0.5;
                                    var e1Hei3: Float;
                                    e1Hei3 = e2.hei;
                                    var value14: Float;
                                    value14 = value13 - e2.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = detectArea.widPx;
                                    flag3 = value9 >= value14 - detectArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (detectArea.relativeTo == null) {
                                        value15 = detectArea.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = detectArea.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo12.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo12.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo12.yr;
                                            var value16: Float;
                                            value16 = (cy7 + relativeTo12.yr) * 24.0;
                                            var relativeTo13: Entity;
                                            relativeTo13 = detectArea.relativeTo;
                                            value15 = value16 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo14: Entity;
                                            relativeTo14 = detectArea.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo14.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo14.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo14.yr;
                                            var value17: Float;
                                            value17 = (cy9 + relativeTo14.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo14.hei;
                                            value15 = value17 - relativeTo14.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e2.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e2.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e2.yr;
                                    var value18: Float;
                                    value18 = (e1Cy4 + e2.yr) * 24.0;
                                    var e1Hei4: Float;
                                    e1Hei4 = e2.hei;
                                    var value20: Float;
                                    value20 = value18 - e2.hei * 0.5;
                                    var e1Hei5: Float;
                                    e1Hei5 = e2.hei;
                                    var value21: Float;
                                    value21 = value20 + e2.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = detectArea.widPx;
                                    flag = value15 < value21 + detectArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value22: Float;
                                if (detectArea.relativeTo == null) {
                                    value22 = detectArea.x;
                                } else {
                                    var relativeTo15: Entity;
                                    relativeTo15 = detectArea.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo15.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = relativeTo15.xr;
                                    var value23: Float;
                                    value23 = (cx7 + relativeTo15.xr) * 24.0;
                                    var relativeTo16: Entity;
                                    relativeTo16 = detectArea.relativeTo;
                                    value22 = value23 + detectArea.x * detectArea.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e2.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e2.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e2.xr;
                                var value24: Float;
                                value24 = (e1Cx6 + e2.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e2.radius;
                                var diff: Float;
                                diff = value24 - e2.radius;
                                var widPx6: Float;
                                widPx6 = detectArea.widPx;
                                var flag4: Bool;
                                if (value22 >= diff - detectArea.widPx * 0.5) {
                                    var value26: Float;
                                    if (detectArea.relativeTo == null) {
                                        value26 = detectArea.x;
                                    } else {
                                        var relativeTo17: Entity;
                                        relativeTo17 = detectArea.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo17.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo17.cx;
                                        var xr6: Float;
                                        xr6 = relativeTo17.xr;
                                        var value27: Float;
                                        value27 = (cx9 + relativeTo17.xr) * 24.0;
                                        var relativeTo18: Entity;
                                        relativeTo18 = detectArea.relativeTo;
                                        value26 = value27 + detectArea.x * detectArea.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e2.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e2.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e2.xr;
                                    var value28: Float;
                                    value28 = (e1Cx8 + e2.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e2.radius;
                                    var value29: Float;
                                    value29 = value28 + e2.radius;
                                    var widPx7: Float;
                                    widPx7 = detectArea.widPx;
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
                                        var relativeTo19: Entity;
                                        relativeTo19 = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo20: Entity;
                                            relativeTo20 = detectArea.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo20.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo20.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo20.yr;
                                            var value31: Float;
                                            value31 = (cy11 + relativeTo20.yr) * 24.0;
                                            var relativeTo21: Entity;
                                            relativeTo21 = detectArea.relativeTo;
                                            value30 = value31 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = detectArea.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo22.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo22.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo22.yr;
                                            var value32: Float;
                                            value32 = (cy13 + relativeTo22.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo22.hei;
                                            value30 = value32 - relativeTo22.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e2.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e2.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e2.yr;
                                    var value33: Float;
                                    value33 = (e1Cy6 + e2.yr) * 24.0;
                                    var e1Hei6: Float;
                                    e1Hei6 = e2.hei;
                                    var value34: Float;
                                    value34 = value33 - e2.hei * 0.5;
                                    var e1Hei7: Float;
                                    e1Hei7 = e2.hei;
                                    var value35: Float;
                                    value35 = value34 - e2.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = detectArea.heiPx;
                                    flag5 = value30 >= value35 - detectArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value36: Float;
                                    if (detectArea.relativeTo == null) {
                                        value36 = detectArea.y;
                                    } else {
                                        var relativeTo23: Entity;
                                        relativeTo23 = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo24: Entity;
                                            relativeTo24 = detectArea.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo24.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo24.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo24.yr;
                                            var value37: Float;
                                            value37 = (cy15 + relativeTo24.yr) * 24.0;
                                            var relativeTo25: Entity;
                                            relativeTo25 = detectArea.relativeTo;
                                            value36 = value37 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo26: Entity;
                                            relativeTo26 = detectArea.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo26.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo26.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo26.yr;
                                            var value38: Float;
                                            value38 = (cy17 + relativeTo26.yr) * 24.0;
                                            var hei6: Float;
                                            hei6 = relativeTo26.hei;
                                            value36 = value38 - relativeTo26.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e2.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e2.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e2.yr;
                                    var value39: Float;
                                    value39 = (e1Cy8 + e2.yr) * 24.0;
                                    var e1Hei8: Float;
                                    e1Hei8 = e2.hei;
                                    var value40: Float;
                                    value40 = value39 - e2.hei * 0.5;
                                    var e1Hei9: Float;
                                    e1Hei9 = e2.hei;
                                    var value41: Float;
                                    value41 = value40 + e2.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = detectArea.heiPx;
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
                                    var relativeTo27: Entity;
                                    relativeTo27 = detectArea.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo27.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo27.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo27.xr;
                                    var value42: Float;
                                    value42 = cx11 + relativeTo27.xr;
                                    var relativeTo28: Entity;
                                    relativeTo28 = detectArea.relativeTo;
                                    value19 = value42 * 24.0 + detectArea.x * detectArea.relativeTo.dir;
                                }
                                var value43: Float;
                                if (detectArea.relativeTo == null) {
                                    value43 = detectArea.y;
                                } else {
                                    var relativeTo29: Entity;
                                    relativeTo29 = detectArea.relativeTo;
                                    if (detectArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo30: Entity;
                                        relativeTo30 = detectArea.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo30.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo30.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo30.yr;
                                        var value44: Float;
                                        value44 = cy19 + relativeTo30.yr;
                                        var relativeTo31: Entity;
                                        relativeTo31 = detectArea.relativeTo;
                                        value43 = value44 * 24.0 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = detectArea.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo32.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo32.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo32.yr;
                                        var value45: Float;
                                        value45 = cy21 + relativeTo32.yr;
                                        var hei7: Float;
                                        hei7 = relativeTo32.hei;
                                        value43 = value45 * 24.0 - relativeTo32.hei * 0.5 + detectArea.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e2.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e2.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e2.xr;
                                var value46: Float;
                                value46 = (e1Cx10 + e2.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e2.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e2.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e2.yr;
                                var value47: Float;
                                value47 = (e1Cy10 + e2.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e2.hei;
                                var value48: Float;
                                value48 = value47 - e2.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = detectArea.widPx;
                                var value49: Float;
                                value49 = detectArea.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e2.radius;
                                var value50: Float;
                                value50 = value49 + e2.radius;
                                var widPx9: Float;
                                widPx9 = detectArea.widPx;
                                var wid: Float;
                                wid = detectArea.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e2.radius;
                                flag = (value19 - value46) * (value19 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value52: Float;
                                if (detectArea.relativeTo == null) {
                                    value52 = detectArea.x;
                                } else {
                                    var relativeTo33: Entity;
                                    relativeTo33 = detectArea.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo33.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = relativeTo33.xr;
                                    var value53: Float;
                                    value53 = cx13 + relativeTo33.xr;
                                    var relativeTo34: Entity;
                                    relativeTo34 = detectArea.relativeTo;
                                    value52 = value53 * 24.0 + detectArea.x * detectArea.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e2.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e2.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e2.xr;
                                var value54: Float;
                                value54 = (e1Cx12 + e2.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = detectArea.widPx;
                                var value55: Float;
                                value55 = value52 - detectArea.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e2.radius;
                                var flag6: Bool;
                                if (value54 >= value55 - e2.radius * 0.75) {
                                    var value56: Float;
                                    if (detectArea.relativeTo == null) {
                                        value56 = detectArea.x;
                                    } else {
                                        var relativeTo35: Entity;
                                        relativeTo35 = detectArea.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo35.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo35.cx;
                                        var xr9: Float;
                                        xr9 = relativeTo35.xr;
                                        var value57: Float;
                                        value57 = cx15 + relativeTo35.xr;
                                        var relativeTo36: Entity;
                                        relativeTo36 = detectArea.relativeTo;
                                        value56 = value57 * 24.0 + detectArea.x * detectArea.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e2.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e2.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e2.xr;
                                    var value58: Float;
                                    value58 = e1Cx14 + e2.xr;
                                    var widPx11: Float;
                                    widPx11 = detectArea.widPx;
                                    var value59: Float;
                                    value59 = value56 + detectArea.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e2.radius;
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
                                        var relativeTo37: Entity;
                                        relativeTo37 = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo38: Entity;
                                            relativeTo38 = detectArea.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo38.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo38.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo38.yr;
                                            var value61: Float;
                                            value61 = cy23 + relativeTo38.yr;
                                            var relativeTo39: Entity;
                                            relativeTo39 = detectArea.relativeTo;
                                            value60 = value61 * 24.0 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo40: Entity;
                                            relativeTo40 = detectArea.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo40.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo40.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo40.yr;
                                            var value62: Float;
                                            value62 = cy25 + relativeTo40.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo40.hei;
                                            value60 = value62 * 24.0 - relativeTo40.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e2.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e2.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e2.yr;
                                    var value63: Float;
                                    value63 = (e1Cy12 + e2.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e2.hei;
                                    var value64: Float;
                                    value64 = value63 - e2.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = detectArea.heiPx;
                                    var value65: Float;
                                    value65 = value60 - detectArea.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e2.radius;
                                    flag9 = value64 >= value65 - e2.radius * 0.75;
                                } else {
                                    flag9 = false;
                                }
                                if (flag9) {
                                    var value66: Float;
                                    if (detectArea.relativeTo == null) {
                                        value66 = detectArea.y;
                                    } else {
                                        var relativeTo41: Entity;
                                        relativeTo41 = detectArea.relativeTo;
                                        if (detectArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo42: Entity;
                                            relativeTo42 = detectArea.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo42.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo42.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo42.yr;
                                            var value67: Float;
                                            value67 = cy27 + relativeTo42.yr;
                                            var relativeTo43: Entity;
                                            relativeTo43 = detectArea.relativeTo;
                                            value66 = value67 * 24.0 - detectArea.relativeTo.hei * 0.5 + detectArea.y;
                                        } else {
                                            var relativeTo44: Entity;
                                            relativeTo44 = detectArea.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo44.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo44.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo44.yr;
                                            var value68: Float;
                                            value68 = cy29 + relativeTo44.yr;
                                            var hei9: Float;
                                            hei9 = relativeTo44.hei;
                                            value66 = value68 * 24.0 - relativeTo44.hei * 0.5 + detectArea.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e2.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e2.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e2.yr;
                                    var value69: Float;
                                    value69 = (e1Cy14 + e2.yr) * 24.0;
                                    var e1Hei12: Float;
                                    e1Hei12 = e2.hei;
                                    var value70: Float;
                                    value70 = value69 - e2.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = detectArea.heiPx;
                                    var value71: Float;
                                    value71 = value66 + detectArea.heiPx * 0.5;
                                    var e1Radius10: Float;
                                    e1Radius10 = e2.radius;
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
                        var is2: Bool;
                        is2 = Std.is(e2, en.inter.Door);
                        var flag12: Bool;
                        if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                            flag12 = false;
                        } else {
                            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                            var e1Cx15: Int;
                            e1Cx15 = e2.cx;
                            var e1Cy15: Int;
                            e1Cy15 = e2.cy;
                            if (e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei) {
                                var wid2: Int;
                                wid2 = levelMap.wid;
                                flag12 = levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                            } else {
                                flag12 = true;
                            }
                        }
                        var flag13: Bool;
                        if (flag12) {
                            var e1Cx16: Int;
                            e1Cx16 = e2.cx;
                            var leftECx: Int;
                            leftECx = e2.cx - 1;
                            var e1Cy16: Int;
                            e1Cy16 = e2.cy;
                            flag13 = super.sightCheckCase(leftECx, e2.cy, (null : Null<Int>)) || super.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                        } else {
                            var cx16: Int;
                            cx16 = this.cx;
                            var cx17: Float;
                            cx17 = this.cx;
                            var xr10: Float;
                            xr10 = this.xr;
                            var n8: Int;
                            n8 = Std.int((cx17 + this.xr) * 24.0 / 24.0);
                            var cy30: Int;
                            cy30 = this.cy;
                            var cy31: Float;
                            cy31 = this.cy;
                            var yr16: Float;
                            yr16 = this.yr;
                            var value72: Float;
                            value72 = (cy31 + this.yr) * 24.0;
                            var hei10: Float;
                            hei10 = this.hei;
                            var y: Int;
                            y = Std.int((value72 - this.hei * 0.5) / 24.0);
                            var e1Cx17: Int;
                            e1Cx17 = e2.cx;
                            var e1Cx18: Float;
                            e1Cx18 = e2.cx;
                            var e1Xr8: Float;
                            e1Xr8 = e2.xr;
                            var n10: Int;
                            n10 = Std.int((e1Cx18 + e2.xr) * 24.0 / 24.0);
                            var e1Cy17: Int;
                            e1Cy17 = e2.cy;
                            var e1Cy18: Float;
                            e1Cy18 = e2.cy;
                            var e1Yr8: Float;
                            e1Yr8 = e2.yr;
                            var value73: Float;
                            value73 = (e1Cy18 + e2.yr) * 24.0;
                            var e1Hei13: Float;
                            e1Hei13 = e2.hei;
                            var y2: Int;
                            y2 = Std.int((value73 - e2.hei * 0.5) / 24.0);
                            if (pickLimit != null) {
                                var n12: Int;
                                n12 = n8;
                                var n: Int;
                                n = y;
                                var n2: Int;
                                n2 = n10;
                                var n3: Int;
                                n3 = y2;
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
                                        var wid3: Int;
                                        wid3 = levelMap2.wid;
                                        flag16 = levelMap2.collisions[n8 + y * levelMap2.wid] & 1 != 0;
                                    } else {
                                        flag16 = true;
                                    }
                                    if (flag16) {
                                        var wid5: Int;
                                        wid5 = levelMap2.wid;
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
                                    var pickLimit2: Int;
                                    pickLimit2 = cast(pickLimit, Int);
                                    var wid6: Int;
                                    wid6 = levelMap4.wid;
                                    var cellIdx: Int;
                                    cellIdx = n8 + y * levelMap4.wid;
                                    if (cellIdx >= levelMap4.fastSpots.length) {
                                        flag8 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast levelMap4.fastSpots;
                                        var fastSpot: SpotFlags;
                                        fastSpot = levelMap4.fastSpots[cellIdx];
                                        if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag8 = true; } else { flag8 = false; }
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
                                            var wid7: Int;
                                            wid7 = levelMap5.wid;
                                            flag18 = levelMap5.collisions[n10 + y2 * levelMap5.wid] & 1 != 0;
                                        } else {
                                            flag18 = true;
                                        }
                                        if (flag18) {
                                            var wid8: Int;
                                            wid8 = levelMap5.wid;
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
                                        var pickLimit3: Int;
                                        pickLimit3 = cast(pickLimit, Int);
                                        var wid9: Int;
                                        wid9 = levelMap7.wid;
                                        var cellIdx: Int;
                                        cellIdx = n10 + y2 * levelMap7.wid;
                                        if (cellIdx >= levelMap7.fastSpots.length) {
                                            flag19 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast levelMap7.fastSpots;
                                            var fastSpot2: SpotFlags;
                                            fastSpot2 = levelMap7.fastSpots[cellIdx];
                                            if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag19 = true; } else { flag19 = false; }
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
                                    var dy: Int;
                                    dy = y2 - y;
                                    var diff: Int;
                                    diff = n10 - n8;
                                    var absDy: Int;
                                    absDy = (dy < 0 ? -dy : dy);
                                    var absDiff: Int;
                                    absDiff = (diff < 0 ? -diff : diff);
                                    var flag20: Bool;
                                    flag20 = absDy > absDiff;
                                    if (flag20) {
                                        n12 = y;
                                        n = n8;
                                        n2 = y2;
                                        n3 = n10;
                                    }
                                    if (n2 < n12) {
                                        var n21: Int;
                                        n21 = n12;
                                        n12 = n2;
                                        n2 = n21;
                                        var n22: Int;
                                        n22 = n;
                                        n = n3;
                                        n3 = n22;
                                    }
                                    var diff2: Int;
                                    diff2 = n2 - n12;
                                    var diff3: Int;
                                    diff3 = n3 - n;
                                    var absDiff3: Int;
                                    var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                    absDiff3 = Math.floor(absDiff2);
                                    var n27: Int;
                                    n27 = Math.floor(diff2 / 2.0);
                                    var n4: Int;
                                    n4 = n;
                                    var n5: Int;
                                    n5 = (n < n3 ? 1 : -1);
                                    var flag21: Bool;
                                    flag21 = true;
                                    if (flag20) {
                                        var n6: Int;
                                        n6 = n2 + 1;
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
                                                    var wid4: Int;
                                                    wid4 = levelMap8.wid;
                                                    flag22 = levelMap8.collisions[n4 + i * levelMap8.wid] & 1 != 0;
                                                } else {
                                                    flag22 = true;
                                                }
                                                if (flag22) {
                                                    var wid10: Int;
                                                    wid10 = levelMap8.wid;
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
                                                var pickLimit4: Int;
                                                pickLimit4 = cast(pickLimit, Int);
                                                var wid11: Int;
                                                wid11 = levelMap10.wid;
                                                var cellIdx: Int;
                                                cellIdx = n4 + i * levelMap10.wid;
                                                if (cellIdx >= levelMap10.fastSpots.length) {
                                                    flag15 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast levelMap10.fastSpots;
                                                    var fastSpot3: SpotFlags;
                                                    fastSpot3 = levelMap10.fastSpots[cellIdx];
                                                    if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag15 = true; } else { flag15 = false; }
                                                }
                                            } else {
                                                flag15 = true;
                                            }
                                            if (!flag15) {
                                                flag21 = false;
                                                break;
                                            }
                                            var diff: Int;
                                            diff = n27 - absDiff3;
                                            n27 = diff;
                                            if (diff < 0) {
                                                n4 += n5;
                                                n27 += diff2;
                                            }
                                        }
                                    } else {
                                        var n31: Int;
                                        n31 = n2 + 1;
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
                                                    var wid12: Int;
                                                    wid12 = levelMap11.wid;
                                                    flag24 = levelMap11.collisions[i2 + n4 * levelMap11.wid] & 1 != 0;
                                                } else {
                                                    flag24 = true;
                                                }
                                                if (flag24) {
                                                    var wid13: Int;
                                                    wid13 = levelMap11.wid;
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
                                                var pickLimit5: Int;
                                                pickLimit5 = cast(pickLimit, Int);
                                                var wid14: Int;
                                                wid14 = levelMap13.wid;
                                                var cellIdx: Int;
                                                cellIdx = i2 + n4 * levelMap13.wid;
                                                if (cellIdx >= levelMap13.fastSpots.length) {
                                                    flag25 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast levelMap13.fastSpots;
                                                    var fastSpot4: SpotFlags;
                                                    fastSpot4 = levelMap13.fastSpots[cellIdx];
                                                    if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag25 = true; } else { flag25 = false; }
                                                }
                                            } else {
                                                flag25 = true;
                                            }
                                            if (!flag25) {
                                                flag21 = false;
                                                break;
                                            }
                                            var diff: Int;
                                            diff = n27 - absDiff3;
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
                                var n35: Int;
                                n35 = n8;
                                var n36: Int;
                                n36 = y;
                                var n37: Int;
                                n37 = n10;
                                var n38: Int;
                                n38 = y2;
                                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (isPositionEmptyWithoutOneWay(n8, y) && isPositionEmptyWithoutOneWay(n10, y2)) {
                                    var dy: Int;
                                    dy = y2 - y;
                                    var diff: Int;
                                    diff = n10 - n8;
                                    var absDy: Int;
                                    absDy = (dy < 0 ? -dy : dy);
                                    var absDiff: Int;
                                    absDiff = (diff < 0 ? -diff : diff);
                                    var flag26: Bool;
                                    flag26 = absDy > absDiff;
                                    if (flag26) {
                                        n35 = y;
                                        n36 = n8;
                                        n37 = y2;
                                        n38 = n10;
                                    }
                                    if (n37 < n35) {
                                        var n43: Int;
                                        n43 = n35;
                                        n35 = n37;
                                        n37 = n43;
                                        var n44: Int;
                                        n44 = n36;
                                        n36 = n38;
                                        n38 = n44;
                                    }
                                    var diff2: Int;
                                    diff2 = n37 - n35;
                                    var diff3: Int;
                                    diff3 = n38 - n36;
                                    var absDiff3: Int;
                                    var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                    absDiff3 = Math.floor(absDiff2);
                                    var n49: Int;
                                    n49 = Math.floor(diff2 / 2.0);
                                    var n50: Int;
                                    n50 = n36;
                                    var n51: Int;
                                    n51 = (n36 < n38 ? 1 : -1);
                                    var flag27: Bool;
                                    flag27 = true;
                                    if (flag26) {
                                        var n52: Int;
                                        n52 = n37 + 1;
                                        for (i3 in n35...n52) {
                                            var isPositionEmptyWithoutOneWay2: Bool;
                                            isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n50, i3);
                                            if (!isPositionEmptyWithoutOneWay2) {
                                                flag27 = false;
                                                break;
                                            }
                                            var diff: Int;
                                            diff = n49 - absDiff3;
                                            n49 = diff;
                                            if (diff < 0) {
                                                n50 += n51;
                                                n49 += diff2;
                                            }
                                        }
                                    } else {
                                        var n54: Int;
                                        n54 = n37 + 1;
                                        for (i4 in n35...n54) {
                                            var isPositionEmptyWithoutOneWay2: Bool;
                                            isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n50);
                                            if (!isPositionEmptyWithoutOneWay2) {
                                                flag27 = false;
                                                break;
                                            }
                                            var diff: Int;
                                            diff = n49 - absDiff3;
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
                    var e1Dx: Float;
                    e1Dx = e2.dx;
                    var e1Cx19: Int;
                    e1Cx19 = e2.cx;
                    var e1Cx20: Float;
                    e1Cx20 = e2.cx;
                    var e1Xr9: Float;
                    e1Xr9 = e2.xr;
                    var value74: Float;
                    value74 = e1Cx20 + e2.xr;
                    var cx18: Int;
                    cx18 = this.cx;
                    var cx19: Float;
                    cx19 = this.cx;
                    var xr11: Float;
                    xr11 = this.xr;
                    var n56: Int;
                    n56 = ((cx19 + this.xr) * 24.0 < value74 * 24.0 ? -1 : 1);
                    var e1Cx21: Int;
                    e1Cx21 = e2.cx;
                    var e1Cx22: Float;
                    e1Cx22 = e2.cx;
                    var e1Xr10: Float;
                    e1Xr10 = e2.xr;
                    var value75: Float;
                    value75 = e1Cx22 + e2.xr;
                    var cx20: Int;
                    cx20 = this.cx;
                    var cx21: Float;
                    cx21 = this.cx;
                    var xr12: Float;
                    xr12 = this.xr;
                    var value76: Float;
                    value76 = value75 - (cx21 + this.xr);
                    var e1Cy19: Int;
                    e1Cy19 = e2.cy;
                    var e1Cy20: Float;
                    e1Cy20 = e2.cy;
                    var e1Yr9: Float;
                    e1Yr9 = e2.yr;
                    var value77: Float;
                    value77 = e1Cy20 + e2.yr;
                    var e1Hei14: Float;
                    e1Hei14 = e2.hei;
                    var value78: Float;
                    value78 = value77 - 0.020833333333333332 * e2.hei;
                    var cy32: Int;
                    cy32 = this.cy;
                    var cy33: Float;
                    cy33 = this.cy;
                    var yr17: Float;
                    yr17 = this.yr;
                    var value79: Float;
                    value79 = cy33 + this.yr;
                    var hei11: Float;
                    hei11 = this.hei;
                    var value80: Float;
                    value80 = value79 - 0.020833333333333332 * this.hei;
                    var dist: Float;
                    dist = Math.sqrt(value76 * value76 + (value78 - value80) * (value78 - value80));
                    var infProps: Rows.MobSkillRowProps;
                    infProps = inf.props;
                    var value82: Float;
                    value82 = 1.0 - dist / cast(inf.props.range, Int);
                    e2.dx = e1Dx + 0.3 * n56 * (value82 < 0.0 ? 0.0 : value82);
                    var is3: Bool;
                    is3 = Std.is(e2, en.Hero);
                    var flag30: Bool;
                    if (is3) {
                        var e1Cx23: Int;
                        e1Cx23 = e2.cx;
                        var e1Cx24: Float;
                        e1Cx24 = e2.cx;
                        var e1Xr11: Float;
                        e1Xr11 = e2.xr;
                        var value83: Float;
                        value83 = e1Cx24 + e2.xr;
                        var cx22: Int;
                        cx22 = this.cx;
                        var cx23: Float;
                        cx23 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var value84: Float;
                        value84 = value83 - (cx23 + this.xr);
                        var e1Cy21: Int;
                        e1Cy21 = e2.cy;
                        var e1Cy22: Float;
                        e1Cy22 = e2.cy;
                        var e1Yr10: Float;
                        e1Yr10 = e2.yr;
                        var value85: Float;
                        value85 = e1Cy22 + e2.yr;
                        var e1Hei: Float;
                        e1Hei = e2.hei;
                        var value86: Float;
                        value86 = value85 - 0.020833333333333332 * e2.hei;
                        var cy34: Int;
                        cy34 = this.cy;
                        var cy35: Float;
                        cy35 = this.cy;
                        var yr18: Float;
                        yr18 = this.yr;
                        var value87: Float;
                        value87 = cy35 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var value88: Float;
                        value88 = value87 - 0.020833333333333332 * this.hei;
                        var dist: Float;
                        dist = Math.sqrt(value84 * value84 + (value86 - value88) * (value86 - value88));
                        var infProps2: Rows.MobSkillRowProps;
                        infProps2 = inf.props;
                        flag30 = dist <= cast(inf.props.range, Int);
                    } else {
                        flag30 = false;
                    }
                    if (flag30) {
                        var e1_2: en.Hero;
                        e1_2 = (cast e2 : en.Hero);
                        var cd4: tool.Cooldown;
                        cd4 = e1_2.cd;
                        var exists: Bool;
                        exists = e1_2.cd.has("wallMaintain");
                        var flag31: Bool;
                        if (exists) {
                            var cd5: tool.Cooldown;
                            cd5 = e1_2.cd;
                            var get2: Dynamic;
                            get2 = e1_2.cd.fastCheck.get(e1_2.cd.key("wallMaintain"));
                            var toolCdInst: tool.Cooldown.ToolCdInst;
                            toolCdInst = get2;
                            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                            var cd6: tool.Cooldown;
                            cd6 = e1_2.cd;
                            flag31 = frames / e1_2.cd.baseFps <= 0.1;
                        } else {
                            flag31 = true;
                        }
                        if (!flag31) {
                            var cd7: tool.Cooldown;
                            cd7 = e1_2.cd;
                            var cd2: tool.Cooldown;
                            cd2 = e1_2.cd;
                            var cd3: tool.Cooldown;
                            cd3 = e1_2.cd;
                            var get3: Dynamic;
                            get3 = e1_2.cd.fastCheck.get(e1_2.cd.key("wallMaintain"));
                            var toolCdInst: tool.Cooldown.ToolCdInst;
                            toolCdInst = get3;
                            var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                            var cd8: tool.Cooldown;
                            cd8 = e1_2.cd;
                            var value90: Float;
                            value90 = frames2 / e1_2.cd.baseFps - 0.1;
                            var baseFps: Float;
                            baseFps = cd2.baseFps;
                            var ffloor: Float;
                            ffloor = Math.ffloor(value90 * cd2.baseFps * 1000.0);
                            var frames3: Float;
                            frames3 = ffloor / 1000.0;
                            var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                            fastCheck2 = cd7.fastCheck;
                            var get4: Dynamic;
                            get4 = cd7.fastCheck.get(cd7.key("wallMaintain"));
                            var toolCdInst2: tool.Cooldown.ToolCdInst;
                            toolCdInst2 = get4;
                            if (toolCdInst2 == null || !(frames3 < toolCdInst2.frames) || !false) {
                                if (frames3 <= 0.0 && toolCdInst2 != null) {
                                    if (toolCdInst2 != null) {
                                        var cdList2: Array<tool.Cooldown.ToolCdInst>;
                                        cdList2 = cast cd7.cdList;
                                        cd7.cdList.remove(toolCdInst2);
                                        toolCdInst2.frames = 0.0;
                                        cd7.fastCheck.remove(toolCdInst2.k);
                                    }
                                } else {
                                    if (toolCdInst2 != null) {
                                        toolCdInst2.frames = frames3;
                                    } else {
                                        var cdInst: tool.Cooldown.ToolCdInst;
                                        cdInst = new tool.Cooldown.ToolCdInst(-1830813696, frames3);
                                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                                        fastCheck3 = cd7.fastCheck;
                                        cd7.fastCheck.set(cd7.key("wallMaintain"), cdInst);
                                        cd7.cdList.push(cdInst);
                                    }
                                }
                            }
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
                                    var relativeTo45: Entity;
                                    relativeTo45 = hitArea.relativeTo;
                                    var cx24: Int;
                                    cx24 = relativeTo45.cx;
                                    var cx25: Float;
                                    cx25 = relativeTo45.cx;
                                    var xr13: Float;
                                    xr13 = relativeTo45.xr;
                                    var value92: Float;
                                    value92 = (cx25 + relativeTo45.xr) * 24.0;
                                    var relativeTo3: Entity;
                                    relativeTo3 = hitArea.relativeTo;
                                    value91 = value92 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx25: Int;
                                e1Cx25 = e2.cx;
                                var e1Cx26: Float;
                                e1Cx26 = e2.cx;
                                var e1Xr12: Float;
                                e1Xr12 = e2.xr;
                                var value93: Float;
                                value93 = (e1Cx26 + e2.xr) * 24.0;
                                var e1Radius11: Float;
                                e1Radius11 = e2.radius;
                                var diff: Float;
                                diff = value93 - e2.radius;
                                var widPx12: Float;
                                widPx12 = hitArea.widPx;
                                var flag33: Bool;
                                if (value91 >= diff - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value95: Float;
                                    if (hitArea.relativeTo == null) {
                                        value95 = hitArea.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = hitArea.relativeTo;
                                        var cx26: Int;
                                        cx26 = relativeTo46.cx;
                                        var cx27: Float;
                                        cx27 = relativeTo46.cx;
                                        var xr14: Float;
                                        xr14 = relativeTo46.xr;
                                        var value96: Float;
                                        value96 = (cx27 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity;
                                        relativeTo47 = hitArea.relativeTo;
                                        value95 = value96 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx27: Int;
                                    e1Cx27 = e2.cx;
                                    var e1Cx28: Float;
                                    e1Cx28 = e2.cx;
                                    var e1Xr13: Float;
                                    e1Xr13 = e2.xr;
                                    var value97: Float;
                                    value97 = (e1Cx28 + e2.xr) * 24.0;
                                    var e1Radius12: Float;
                                    e1Radius12 = e2.radius;
                                    var value98: Float;
                                    value98 = value97 + e2.radius;
                                    var widPx13: Float;
                                    widPx13 = hitArea.widPx;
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
                                        var relativeTo48: Entity;
                                        relativeTo48 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity;
                                            relativeTo49 = hitArea.relativeTo;
                                            var cy36: Int;
                                            cy36 = relativeTo49.cy;
                                            var cy37: Float;
                                            cy37 = relativeTo49.cy;
                                            var yr19: Float;
                                            yr19 = relativeTo49.yr;
                                            var value100: Float;
                                            value100 = (cy37 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity;
                                            relativeTo50 = hitArea.relativeTo;
                                            value99 = value100 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = hitArea.relativeTo;
                                            var cy38: Int;
                                            cy38 = relativeTo51.cy;
                                            var cy39: Float;
                                            cy39 = relativeTo51.cy;
                                            var yr20: Float;
                                            yr20 = relativeTo51.yr;
                                            var value101: Float;
                                            value101 = (cy39 + relativeTo51.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = relativeTo51.hei;
                                            value99 = value101 - relativeTo51.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy23: Int;
                                    e1Cy23 = e2.cy;
                                    var e1Cy24: Float;
                                    e1Cy24 = e2.cy;
                                    var e1Yr11: Float;
                                    e1Yr11 = e2.yr;
                                    var value102: Float;
                                    value102 = (e1Cy24 + e2.yr) * 24.0;
                                    var e1Hei15: Float;
                                    e1Hei15 = e2.hei;
                                    var value103: Float;
                                    value103 = value102 - e2.hei * 0.5;
                                    var e1Hei16: Float;
                                    e1Hei16 = e2.hei;
                                    var value104: Float;
                                    value104 = value103 - e2.hei * 0.5;
                                    var widPx14: Float;
                                    widPx14 = hitArea.widPx;
                                    flag34 = value99 >= value104 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag34 = false;
                                }
                                if (flag34) {
                                    var value105: Float;
                                    if (hitArea.relativeTo == null) {
                                        value105 = hitArea.y;
                                    } else {
                                        var relativeTo52: Entity;
                                        relativeTo52 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity;
                                            relativeTo53 = hitArea.relativeTo;
                                            var cy40: Int;
                                            cy40 = relativeTo53.cy;
                                            var cy41: Float;
                                            cy41 = relativeTo53.cy;
                                            var yr21: Float;
                                            yr21 = relativeTo53.yr;
                                            var value106: Float;
                                            value106 = (cy41 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity;
                                            relativeTo54 = hitArea.relativeTo;
                                            value105 = value106 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = hitArea.relativeTo;
                                            var cy42: Int;
                                            cy42 = relativeTo55.cy;
                                            var cy43: Float;
                                            cy43 = relativeTo55.cy;
                                            var yr22: Float;
                                            yr22 = relativeTo55.yr;
                                            var value107: Float;
                                            value107 = (cy43 + relativeTo55.yr) * 24.0;
                                            var hei13: Float;
                                            hei13 = relativeTo55.hei;
                                            value105 = value107 - relativeTo55.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy25: Int;
                                    e1Cy25 = e2.cy;
                                    var e1Cy26: Float;
                                    e1Cy26 = e2.cy;
                                    var e1Yr12: Float;
                                    e1Yr12 = e2.yr;
                                    var value108: Float;
                                    value108 = (e1Cy26 + e2.yr) * 24.0;
                                    var e1Hei17: Float;
                                    e1Hei17 = e2.hei;
                                    var value109: Float;
                                    value109 = value108 - e2.hei * 0.5;
                                    var e1Hei18: Float;
                                    e1Hei18 = e2.hei;
                                    var value110: Float;
                                    value110 = value109 + e2.hei * 0.5;
                                    var widPx15: Float;
                                    widPx15 = hitArea.widPx;
                                    flag32 = value105 < value110 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag32 = false;
                                }
                            } else {
                                var value111: Float;
                                if (hitArea.relativeTo == null) {
                                    value111 = hitArea.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = hitArea.relativeTo;
                                    var cx28: Int;
                                    cx28 = relativeTo56.cx;
                                    var cx29: Float;
                                    cx29 = relativeTo56.cx;
                                    var xr15: Float;
                                    xr15 = relativeTo56.xr;
                                    var value112: Float;
                                    value112 = (cx29 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity;
                                    relativeTo57 = hitArea.relativeTo;
                                    value111 = value112 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx29: Int;
                                e1Cx29 = e2.cx;
                                var e1Cx30: Float;
                                e1Cx30 = e2.cx;
                                var e1Xr14: Float;
                                e1Xr14 = e2.xr;
                                var value113: Float;
                                value113 = (e1Cx30 + e2.xr) * 24.0;
                                var e1Radius13: Float;
                                e1Radius13 = e2.radius;
                                var diff: Float;
                                diff = value113 - e2.radius;
                                var widPx16: Float;
                                widPx16 = hitArea.widPx;
                                var flag35: Bool;
                                if (value111 >= diff - hitArea.widPx * 0.5) {
                                    var value115: Float;
                                    if (hitArea.relativeTo == null) {
                                        value115 = hitArea.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = hitArea.relativeTo;
                                        var cx30: Int;
                                        cx30 = relativeTo58.cx;
                                        var cx31: Float;
                                        cx31 = relativeTo58.cx;
                                        var xr16: Float;
                                        xr16 = relativeTo58.xr;
                                        var value116: Float;
                                        value116 = (cx31 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity;
                                        relativeTo59 = hitArea.relativeTo;
                                        value115 = value116 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx31: Int;
                                    e1Cx31 = e2.cx;
                                    var e1Cx32: Float;
                                    e1Cx32 = e2.cx;
                                    var e1Xr15: Float;
                                    e1Xr15 = e2.xr;
                                    var value117: Float;
                                    value117 = (e1Cx32 + e2.xr) * 24.0;
                                    var e1Radius14: Float;
                                    e1Radius14 = e2.radius;
                                    var value118: Float;
                                    value118 = value117 + e2.radius;
                                    var widPx17: Float;
                                    widPx17 = hitArea.widPx;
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
                                        var relativeTo60: Entity;
                                        relativeTo60 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity;
                                            relativeTo61 = hitArea.relativeTo;
                                            var cy44: Int;
                                            cy44 = relativeTo61.cy;
                                            var cy45: Float;
                                            cy45 = relativeTo61.cy;
                                            var yr23: Float;
                                            yr23 = relativeTo61.yr;
                                            var value120: Float;
                                            value120 = (cy45 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity;
                                            relativeTo62 = hitArea.relativeTo;
                                            value119 = value120 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = hitArea.relativeTo;
                                            var cy46: Int;
                                            cy46 = relativeTo63.cy;
                                            var cy47: Float;
                                            cy47 = relativeTo63.cy;
                                            var yr24: Float;
                                            yr24 = relativeTo63.yr;
                                            var value121: Float;
                                            value121 = (cy47 + relativeTo63.yr) * 24.0;
                                            var hei14: Float;
                                            hei14 = relativeTo63.hei;
                                            value119 = value121 - relativeTo63.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy27: Int;
                                    e1Cy27 = e2.cy;
                                    var e1Cy28: Float;
                                    e1Cy28 = e2.cy;
                                    var e1Yr13: Float;
                                    e1Yr13 = e2.yr;
                                    var value122: Float;
                                    value122 = (e1Cy28 + e2.yr) * 24.0;
                                    var e1Hei19: Float;
                                    e1Hei19 = e2.hei;
                                    var value123: Float;
                                    value123 = value122 - e2.hei * 0.5;
                                    var e1Hei20: Float;
                                    e1Hei20 = e2.hei;
                                    var value124: Float;
                                    value124 = value123 - e2.hei * 0.5;
                                    var heiPx6: Float;
                                    heiPx6 = hitArea.heiPx;
                                    flag36 = value119 >= value124 - hitArea.heiPx * 0.5;
                                } else {
                                    flag36 = false;
                                }
                                if (flag36) {
                                    var value125: Float;
                                    if (hitArea.relativeTo == null) {
                                        value125 = hitArea.y;
                                    } else {
                                        var relativeTo64: Entity;
                                        relativeTo64 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity;
                                            relativeTo65 = hitArea.relativeTo;
                                            var cy48: Int;
                                            cy48 = relativeTo65.cy;
                                            var cy49: Float;
                                            cy49 = relativeTo65.cy;
                                            var yr25: Float;
                                            yr25 = relativeTo65.yr;
                                            var value126: Float;
                                            value126 = (cy49 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity;
                                            relativeTo66 = hitArea.relativeTo;
                                            value125 = value126 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = hitArea.relativeTo;
                                            var cy50: Int;
                                            cy50 = relativeTo67.cy;
                                            var cy51: Float;
                                            cy51 = relativeTo67.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo67.yr;
                                            var value127: Float;
                                            value127 = (cy51 + relativeTo67.yr) * 24.0;
                                            var hei15: Float;
                                            hei15 = relativeTo67.hei;
                                            value125 = value127 - relativeTo67.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy29: Int;
                                    e1Cy29 = e2.cy;
                                    var e1Cy30: Float;
                                    e1Cy30 = e2.cy;
                                    var e1Yr14: Float;
                                    e1Yr14 = e2.yr;
                                    var value128: Float;
                                    value128 = (e1Cy30 + e2.yr) * 24.0;
                                    var e1Hei21: Float;
                                    e1Hei21 = e2.hei;
                                    var value129: Float;
                                    value129 = value128 - e2.hei * 0.5;
                                    var e1Hei22: Float;
                                    e1Hei22 = e2.hei;
                                    var value130: Float;
                                    value130 = value129 + e2.hei * 0.5;
                                    var heiPx7: Float;
                                    heiPx7 = hitArea.heiPx;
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
                                    var relativeTo68: Entity;
                                    relativeTo68 = hitArea.relativeTo;
                                    var cx32: Int;
                                    cx32 = relativeTo68.cx;
                                    var cx33: Float;
                                    cx33 = relativeTo68.cx;
                                    var xr17: Float;
                                    xr17 = relativeTo68.xr;
                                    var value132: Float;
                                    value132 = cx33 + relativeTo68.xr;
                                    var relativeTo69: Entity;
                                    relativeTo69 = hitArea.relativeTo;
                                    value131 = value132 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var value133: Float;
                                if (hitArea.relativeTo == null) {
                                    value133 = hitArea.y;
                                } else {
                                    var relativeTo70: Entity;
                                    relativeTo70 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity;
                                        relativeTo71 = hitArea.relativeTo;
                                        var cy52: Int;
                                        cy52 = relativeTo71.cy;
                                        var cy53: Float;
                                        cy53 = relativeTo71.cy;
                                        var yr27: Float;
                                        yr27 = relativeTo71.yr;
                                        var value134: Float;
                                        value134 = cy53 + relativeTo71.yr;
                                        var relativeTo72: Entity;
                                        relativeTo72 = hitArea.relativeTo;
                                        value133 = value134 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = hitArea.relativeTo;
                                        var cy54: Int;
                                        cy54 = relativeTo73.cy;
                                        var cy55: Float;
                                        cy55 = relativeTo73.cy;
                                        var yr28: Float;
                                        yr28 = relativeTo73.yr;
                                        var value135: Float;
                                        value135 = cy55 + relativeTo73.yr;
                                        var hei16: Float;
                                        hei16 = relativeTo73.hei;
                                        value133 = value135 * 24.0 - relativeTo73.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cx33: Int;
                                e1Cx33 = e2.cx;
                                var e1Cx34: Float;
                                e1Cx34 = e2.cx;
                                var e1Xr16: Float;
                                e1Xr16 = e2.xr;
                                var value136: Float;
                                value136 = (e1Cx34 + e2.xr) * 24.0;
                                var e1Cy31: Int;
                                e1Cy31 = e2.cy;
                                var e1Cy32: Float;
                                e1Cy32 = e2.cy;
                                var e1Yr15: Float;
                                e1Yr15 = e2.yr;
                                var value137: Float;
                                value137 = (e1Cy32 + e2.yr) * 24.0;
                                var e1Hei23: Float;
                                e1Hei23 = e2.hei;
                                var value138: Float;
                                value138 = value137 - e2.hei * 0.5;
                                var widPx18: Float;
                                widPx18 = hitArea.widPx;
                                var value139: Float;
                                value139 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius15: Float;
                                e1Radius15 = e2.radius;
                                var value140: Float;
                                value140 = value139 + e2.radius;
                                var widPx19: Float;
                                widPx19 = hitArea.widPx;
                                var wid: Float;
                                wid = hitArea.widPx / 24.0;
                                var e1Radius16: Float;
                                e1Radius16 = e2.radius;
                                flag32 = (value131 - value136) * (value131 - value136) + (value133 - value138) * (value133 - value138) <= value140 * (wid * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value142: Float;
                                if (hitArea.relativeTo == null) {
                                    value142 = hitArea.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = hitArea.relativeTo;
                                    var cx34: Int;
                                    cx34 = relativeTo74.cx;
                                    var cx35: Float;
                                    cx35 = relativeTo74.cx;
                                    var xr18: Float;
                                    xr18 = relativeTo74.xr;
                                    var value143: Float;
                                    value143 = cx35 + relativeTo74.xr;
                                    var relativeTo75: Entity;
                                    relativeTo75 = hitArea.relativeTo;
                                    value142 = value143 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx35: Int;
                                e1Cx35 = e2.cx;
                                var e1Cx36: Float;
                                e1Cx36 = e2.cx;
                                var e1Xr17: Float;
                                e1Xr17 = e2.xr;
                                var value144: Float;
                                value144 = (e1Cx36 + e2.xr) * 24.0;
                                var widPx20: Float;
                                widPx20 = hitArea.widPx;
                                var value145: Float;
                                value145 = value142 - hitArea.widPx * 0.5;
                                var e1Radius17: Float;
                                e1Radius17 = e2.radius;
                                var flag37: Bool;
                                if (value144 >= value145 - e2.radius * 0.75) {
                                    var value146: Float;
                                    if (hitArea.relativeTo == null) {
                                        value146 = hitArea.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = hitArea.relativeTo;
                                        var cx36: Int;
                                        cx36 = relativeTo76.cx;
                                        var cx37: Float;
                                        cx37 = relativeTo76.cx;
                                        var xr19: Float;
                                        xr19 = relativeTo76.xr;
                                        var value147: Float;
                                        value147 = cx37 + relativeTo76.xr;
                                        var relativeTo77: Entity;
                                        relativeTo77 = hitArea.relativeTo;
                                        value146 = value147 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx37: Int;
                                    e1Cx37 = e2.cx;
                                    var e1Cx38: Float;
                                    e1Cx38 = e2.cx;
                                    var e1Xr18: Float;
                                    e1Xr18 = e2.xr;
                                    var value148: Float;
                                    value148 = e1Cx38 + e2.xr;
                                    var widPx21: Float;
                                    widPx21 = hitArea.widPx;
                                    var value149: Float;
                                    value149 = value146 + hitArea.widPx * 0.5;
                                    var e1Radius18: Float;
                                    e1Radius18 = e2.radius;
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
                                        var relativeTo78: Entity;
                                        relativeTo78 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity;
                                            relativeTo79 = hitArea.relativeTo;
                                            var cy56: Int;
                                            cy56 = relativeTo79.cy;
                                            var cy57: Float;
                                            cy57 = relativeTo79.cy;
                                            var yr29: Float;
                                            yr29 = relativeTo79.yr;
                                            var value151: Float;
                                            value151 = cy57 + relativeTo79.yr;
                                            var relativeTo80: Entity;
                                            relativeTo80 = hitArea.relativeTo;
                                            value150 = value151 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = hitArea.relativeTo;
                                            var cy58: Int;
                                            cy58 = relativeTo81.cy;
                                            var cy59: Float;
                                            cy59 = relativeTo81.cy;
                                            var yr30: Float;
                                            yr30 = relativeTo81.yr;
                                            var value152: Float;
                                            value152 = cy59 + relativeTo81.yr;
                                            var hei17: Float;
                                            hei17 = relativeTo81.hei;
                                            value150 = value152 * 24.0 - relativeTo81.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy33: Int;
                                    e1Cy33 = e2.cy;
                                    var e1Cy34: Float;
                                    e1Cy34 = e2.cy;
                                    var e1Yr16: Float;
                                    e1Yr16 = e2.yr;
                                    var value153: Float;
                                    value153 = (e1Cy34 + e2.yr) * 24.0;
                                    var e1Hei24: Float;
                                    e1Hei24 = e2.hei;
                                    var value154: Float;
                                    value154 = value153 - e2.hei * 0.5;
                                    var heiPx8: Float;
                                    heiPx8 = hitArea.heiPx;
                                    var value155: Float;
                                    value155 = value150 - hitArea.heiPx * 0.5;
                                    var e1Radius19: Float;
                                    e1Radius19 = e2.radius;
                                    flag38 = value154 >= value155 - e2.radius * 0.75;
                                } else {
                                    flag38 = false;
                                }
                                if (flag38) {
                                    var value156: Float;
                                    if (hitArea.relativeTo == null) {
                                        value156 = hitArea.y;
                                    } else {
                                        var relativeTo82: Entity;
                                        relativeTo82 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity;
                                            relativeTo83 = hitArea.relativeTo;
                                            var cy60: Int;
                                            cy60 = relativeTo83.cy;
                                            var cy61: Float;
                                            cy61 = relativeTo83.cy;
                                            var yr31: Float;
                                            yr31 = relativeTo83.yr;
                                            var value157: Float;
                                            value157 = cy61 + relativeTo83.yr;
                                            var relativeTo84: Entity;
                                            relativeTo84 = hitArea.relativeTo;
                                            value156 = value157 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = hitArea.relativeTo;
                                            var cy62: Int;
                                            cy62 = relativeTo85.cy;
                                            var cy63: Float;
                                            cy63 = relativeTo85.cy;
                                            var yr32: Float;
                                            yr32 = relativeTo85.yr;
                                            var value158: Float;
                                            value158 = cy63 + relativeTo85.yr;
                                            var hei18: Float;
                                            hei18 = relativeTo85.hei;
                                            value156 = value158 * 24.0 - relativeTo85.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy35: Int;
                                    e1Cy35 = e2.cy;
                                    var e1Cy36: Float;
                                    e1Cy36 = e2.cy;
                                    var e1Yr17: Float;
                                    e1Yr17 = e2.yr;
                                    var value159: Float;
                                    value159 = (e1Cy36 + e2.yr) * 24.0;
                                    var e1Hei25: Float;
                                    e1Hei25 = e2.hei;
                                    var value160: Float;
                                    value160 = value159 - e2.hei * 0.5;
                                    var heiPx9: Float;
                                    heiPx9 = hitArea.heiPx;
                                    var value161: Float;
                                    value161 = value156 + hitArea.heiPx * 0.5;
                                    var e1Radius20: Float;
                                    e1Radius20 = e2.radius;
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
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var infProps3: Rows.MobSkillRowProps;
                        infProps3 = inf.props;
                        var propsTick: Float;
                        propsTick = cast(inf.props.tick, Float);
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var ffloor2: Float;
                        ffloor2 = Math.ffloor(propsTick * this.cd.baseFps * 1000.0);
                        var frames4: Float;
                        frames4 = ffloor2 / 1000.0;
                        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                        fastCheck4 = cd9.fastCheck;
                        var get5: Dynamic;
                        get5 = cd9.fastCheck.get(cd9.key("atkTick"));
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = get5;
                        if (toolCdInst == null || !(frames4 < toolCdInst.frames) || !false) {
                            if (frames4 <= 0.0 && toolCdInst != null) {
                                if (toolCdInst != null) {
                                    var cdList3: Array<tool.Cooldown.ToolCdInst>;
                                    cdList3 = cast cd9.cdList;
                                    cd9.cdList.remove(toolCdInst);
                                    toolCdInst.frames = 0.0;
                                    cd9.fastCheck.remove(toolCdInst.k);
                                }
                            } else {
                                if (toolCdInst != null) {
                                    toolCdInst.frames = frames4;
                                } else {
                                    var cdInst2: tool.Cooldown.ToolCdInst;
                                    cdInst2 = new tool.Cooldown.ToolCdInst(-2086666240, frames4);
                                    var fastCheck5: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                                    fastCheck5 = cd9.fastCheck;
                                    cd9.fastCheck.set(cd9.key("atkTick"), cdInst2);
                                    cd9.cdList.push(cdInst2);
                                }
                            }
                        }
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
