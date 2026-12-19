// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12672;
class CastleKnight extends en.Mob {
    public static var __eclids: Array<Int> = [41659, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.CastleKnight);

    public var hitArea: tool.Area;
    public var detectArea: tool.Area;
    public var spin: Float;
    public var spinning: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "CastleKnight", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.CastleKnight {
        var e: en.mob.CastleKnight = new en.mob.CastleKnight(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/basher.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/basher_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("atkTornado", 9, null, () -> this.isSpinning());
        this.spr.get_anim().registerStateAnim("land", 3, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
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
            return this.cd.fastCheck.exists(25165824);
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
        cd2._unsetK(25165824);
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spin");
        this.hitArea = new tool.Area(inf.radius * 2.0 * 24.0, cast(inf.props.height, Float) * 24.0);
        this.hitArea.setRelativePos(this, 0.0, -(this.hitArea.heiPx - this.hei) * 0.5);
        this.detectArea = new tool.Area(cast(inf.props.range, Int) * 1.5 * 24.0, cast(inf.props.height, Float) * 24.0);
        this.detectArea.setRelativePos(this, 0.0, -(this.detectArea.heiPx - this.hei) * 0.5);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.areas.push(this.detectArea);
        atk.dynOnChargeStart = () -> {
        var var13: LevelMap;
        var cy2: Int;
        var var11: Float;
        var var18: LevelMap;
        var var24: Float;
        var var25: Float;
        var max: Null<Float> = inf.props.height;
        var radius2: Float = inf.radius;
        var radius3: Float = inf.radius;
        var var45: Int = this.cx + Std.int(radius3);
        for (x in this.cx - Std.int(radius2)...var45) {
            if (this._level == null) {
                var13 = null;
            } else {
                var13 = this._level.map;
            }
            cy2 = this.cy;
            if (!(x < 0 || x >= var13.wid || cy2 < 0 || cy2 >= var13.hei || var13.collisions[x + cy2 * var13.wid] & 1 != 0)) {
                var11 = cast(max, Float);
                if (this._level == null) {
                    var18 = null;
                } else {
                    var18 = this._level.map;
                }
                var24 = var18.toCeilY(x, this.cy, null) + 1;
                if (var11 < var24) {
                    var25 = var11;
                } else {
                    var25 = var24;
                }
                max = var25;
            }
        }
        this.hitArea.heiPx = cast(max, Float) * 24.0;
        this.hitArea.setRelativePos(this, 0.0, -(this.hitArea.heiPx - this.hei) * 0.5);
        this.spr.get_anim().play("atkTornadoLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        this._level.fx.chargeCkSpin(this, inf.charge);
        return;
    };
        atk.dynOnCharging = function(r): Void { this._level.fx.chargePunchGolem(this.__uid, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 200.0, r, 16777215); };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_27672(__ClosureCtx_12672.Ctx(inf, atk, this), __lam0); };
        atk.canUse = () -> this.aTarget != null;
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, false, null);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atk", null, null);
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.playEnmAnim("basherFxAtk/basherFxAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk1.getCastSpeed(), null);
        return;
    };
        atk1.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        };
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isSpinning() && !super.isUnconscious() && !this._level.game.hasCinematic()) {
            if (this.affects[23].length <= 0 && !this.cd.fastCheck.exists(-2086666240)) {
                var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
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
                    var var111: tool.Team;
                    var111 = this._team;
                    e = var111.opponentsIterator.reset(var111);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var detectArea2: tool.Area;
                    detectArea2 = this.detectArea;
                    var var119: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (detectArea2.isCircle) {
                                var var29: Float;
                                if (detectArea2.relativeTo == null) {
                                    var29 = detectArea2.x;
                                } else {
                                    var relativeTo4: Entity;
                                    relativeTo4 = detectArea2.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo4.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo4.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo4.xr;
                                    var var127: Float;
                                    var127 = (cx3 + relativeTo4.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = detectArea2.relativeTo;
                                    var29 = var127 + detectArea2.x * detectArea2.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var var136: Float;
                                var136 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var var138: Float;
                                var138 = var136 - e1.radius;
                                var widPx2: Float;
                                widPx2 = detectArea2.widPx;
                                var var34: Bool;
                                if (var29 >= var138 - detectArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var149: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var149 = detectArea2.x;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = detectArea2.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo5.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo5.cx;
                                        var xr4: Float;
                                        xr4 = relativeTo5.xr;
                                        var var156: Float;
                                        var156 = (cx5 + relativeTo5.xr) * 24.0;
                                        var relativeTo6: Entity;
                                        relativeTo6 = detectArea2.relativeTo;
                                        var149 = var156 + detectArea2.x * detectArea2.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var var167: Float;
                                    var167 = (e1Cx4 + e1.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var var169: Float;
                                    var169 = var167 + e1.radius;
                                    var widPx3: Float;
                                    widPx3 = detectArea2.widPx;
                                    var34 = var149 < var169 + detectArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var34 = false;
                                }
                                var var36: Bool;
                                if (var34) {
                                    var var180: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var180 = detectArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo8: Entity;
                                            relativeTo8 = detectArea2.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo8.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo8.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo8.yr;
                                            var var196: Float;
                                            var196 = (cy3 + relativeTo8.yr) * 24.0;
                                            var relativeTo9: Entity;
                                            relativeTo9 = detectArea2.relativeTo;
                                            var180 = var196 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            var relativeTo10: Entity;
                                            relativeTo10 = detectArea2.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo10.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo10.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo10.yr;
                                            var var209: Float;
                                            var209 = (cy5 + relativeTo10.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo10.hei;
                                            var180 = var209 - relativeTo10.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var var220: Float;
                                    var220 = (e1Cy2 + e1.yr) * 24.0;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var var224: Float;
                                    var224 = var220 - e1.hei * 0.5;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var var228: Float;
                                    var228 = var224 - e1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = detectArea2.widPx;
                                    var36 = var180 >= var228 - detectArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                if (var36) {
                                    var var240: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var240 = detectArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = detectArea2.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo12.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo12.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo12.yr;
                                            var var256: Float;
                                            var256 = (cy7 + relativeTo12.yr) * 24.0;
                                            var relativeTo13: Entity;
                                            relativeTo13 = detectArea2.relativeTo;
                                            var240 = var256 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            var relativeTo14: Entity;
                                            relativeTo14 = detectArea2.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo14.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo14.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo14.yr;
                                            var var269: Float;
                                            var269 = (cy9 + relativeTo14.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo14.hei;
                                            var240 = var269 - relativeTo14.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var var280: Float;
                                    var280 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var var284: Float;
                                    var284 = var280 - e1.hei * 0.5;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var var288: Float;
                                    var288 = var284 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = detectArea2.widPx;
                                    var119 = var240 < var288 + detectArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var119 = false;
                                }
                            } else {
                                var var302: Float;
                                if (detectArea2.relativeTo == null) {
                                    var302 = detectArea2.x;
                                } else {
                                    var relativeTo15: Entity;
                                    relativeTo15 = detectArea2.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo15.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = relativeTo15.xr;
                                    var var309: Float;
                                    var309 = (cx7 + relativeTo15.xr) * 24.0;
                                    var relativeTo16: Entity;
                                    relativeTo16 = detectArea2.relativeTo;
                                    var302 = var309 + detectArea2.x * detectArea2.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var var320: Float;
                                var320 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var var322: Float;
                                var322 = var320 - e1.radius;
                                var widPx6: Float;
                                widPx6 = detectArea2.widPx;
                                var var353: Bool;
                                if (var302 >= var322 - detectArea2.widPx * 0.5) {
                                    var var328: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var328 = detectArea2.x;
                                    } else {
                                        var relativeTo17: Entity;
                                        relativeTo17 = detectArea2.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo17.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo17.cx;
                                        var xr6: Float;
                                        xr6 = relativeTo17.xr;
                                        var var335: Float;
                                        var335 = (cx9 + relativeTo17.xr) * 24.0;
                                        var relativeTo18: Entity;
                                        relativeTo18 = detectArea2.relativeTo;
                                        var328 = var335 + detectArea2.x * detectArea2.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var var346: Float;
                                    var346 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var var348: Float;
                                    var348 = var346 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = detectArea2.widPx;
                                    var353 = var328 < var348 + detectArea2.widPx * 0.5;
                                } else {
                                    var353 = false;
                                }
                                var var408: Bool;
                                if (var353) {
                                    var var355: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var355 = detectArea2.y;
                                    } else {
                                        var relativeTo19: Entity;
                                        relativeTo19 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo20: Entity;
                                            relativeTo20 = detectArea2.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo20.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo20.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo20.yr;
                                            var var371: Float;
                                            var371 = (cy11 + relativeTo20.yr) * 24.0;
                                            var relativeTo21: Entity;
                                            relativeTo21 = detectArea2.relativeTo;
                                            var355 = var371 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = detectArea2.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo22.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo22.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo22.yr;
                                            var var384: Float;
                                            var384 = (cy13 + relativeTo22.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo22.hei;
                                            var355 = var384 - relativeTo22.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var var395: Float;
                                    var395 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var var399: Float;
                                    var399 = var395 - e1.hei * 0.5;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var var403: Float;
                                    var403 = var399 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = detectArea2.heiPx;
                                    var408 = var355 >= var403 - detectArea2.heiPx * 0.5;
                                } else {
                                    var408 = false;
                                }
                                if (var408) {
                                    var var410: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var410 = detectArea2.y;
                                    } else {
                                        var relativeTo23: Entity;
                                        relativeTo23 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo24: Entity;
                                            relativeTo24 = detectArea2.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo24.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo24.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo24.yr;
                                            var var426: Float;
                                            var426 = (cy15 + relativeTo24.yr) * 24.0;
                                            var relativeTo25: Entity;
                                            relativeTo25 = detectArea2.relativeTo;
                                            var410 = var426 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            var relativeTo26: Entity;
                                            relativeTo26 = detectArea2.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo26.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo26.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo26.yr;
                                            var var439: Float;
                                            var439 = (cy17 + relativeTo26.yr) * 24.0;
                                            var hei6: Float;
                                            hei6 = relativeTo26.hei;
                                            var410 = var439 - relativeTo26.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var var450: Float;
                                    var450 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var var454: Float;
                                    var454 = var450 - e1.hei * 0.5;
                                    var e1Hei9: Float;
                                    e1Hei9 = e1.hei;
                                    var var458: Float;
                                    var458 = var454 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = detectArea2.heiPx;
                                    var119 = var410 < var458 + detectArea2.heiPx * 0.5;
                                } else {
                                    var119 = false;
                                }
                            }
                        } else {
                            if (detectArea2.isCircle) {
                                var var28: Float;
                                if (detectArea2.relativeTo == null) {
                                    var28 = detectArea2.x;
                                } else {
                                    var relativeTo27: Entity;
                                    relativeTo27 = detectArea2.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo27.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo27.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo27.xr;
                                    var var472: Float;
                                    var472 = cx11 + relativeTo27.xr;
                                    var relativeTo28: Entity;
                                    relativeTo28 = detectArea2.relativeTo;
                                    var28 = var472 * 24.0 + detectArea2.x * detectArea2.relativeTo.dir;
                                }
                                var var483: Float;
                                if (detectArea2.relativeTo == null) {
                                    var483 = detectArea2.y;
                                } else {
                                    var relativeTo29: Entity;
                                    relativeTo29 = detectArea2.relativeTo;
                                    if (detectArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo30: Entity;
                                        relativeTo30 = detectArea2.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo30.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo30.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo30.yr;
                                        var var497: Float;
                                        var497 = cy19 + relativeTo30.yr;
                                        var relativeTo31: Entity;
                                        relativeTo31 = detectArea2.relativeTo;
                                        var483 = var497 * 24.0 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = detectArea2.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo32.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo32.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo32.yr;
                                        var var511: Float;
                                        var511 = cy21 + relativeTo32.yr;
                                        var hei7: Float;
                                        hei7 = relativeTo32.hei;
                                        var483 = var511 * 24.0 - relativeTo32.hei * 0.5 + detectArea2.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var var525: Float;
                                var525 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var var531: Float;
                                var531 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e1.hei;
                                var var535: Float;
                                var535 = var531 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = detectArea2.widPx;
                                var var548: Float;
                                var548 = detectArea2.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var var550: Float;
                                var550 = var548 + e1.radius;
                                var widPx9: Float;
                                widPx9 = detectArea2.widPx;
                                var var552: Float;
                                var552 = detectArea2.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                var119 = (var28 - var525) * (var28 - var525) + (var483 - var535) * (var483 - var535) <= var550 * (var552 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var563: Float;
                                if (detectArea2.relativeTo == null) {
                                    var563 = detectArea2.x;
                                } else {
                                    var relativeTo33: Entity;
                                    relativeTo33 = detectArea2.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo33.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = relativeTo33.xr;
                                    var var568: Float;
                                    var568 = cx13 + relativeTo33.xr;
                                    var relativeTo34: Entity;
                                    relativeTo34 = detectArea2.relativeTo;
                                    var563 = var568 * 24.0 + detectArea2.x * detectArea2.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var var582: Float;
                                var582 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = detectArea2.widPx;
                                var var586: Float;
                                var586 = var563 - detectArea2.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var var621: Bool;
                                if (var582 >= var586 - e1.radius * 0.75) {
                                    var var593: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var593 = detectArea2.x;
                                    } else {
                                        var relativeTo35: Entity;
                                        relativeTo35 = detectArea2.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo35.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo35.cx;
                                        var xr9: Float;
                                        xr9 = relativeTo35.xr;
                                        var var598: Float;
                                        var598 = cx15 + relativeTo35.xr;
                                        var relativeTo36: Entity;
                                        relativeTo36 = detectArea2.relativeTo;
                                        var593 = var598 * 24.0 + detectArea2.x * detectArea2.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var var610: Float;
                                    var610 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = detectArea2.widPx;
                                    var var616: Float;
                                    var616 = var593 + detectArea2.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    var621 = var610 * 24.0 < var616 + e1.radius * 0.75;
                                } else {
                                    var621 = false;
                                }
                                var var679: Bool;
                                if (var621) {
                                    var var624: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var624 = detectArea2.y;
                                    } else {
                                        var relativeTo37: Entity;
                                        relativeTo37 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo38: Entity;
                                            relativeTo38 = detectArea2.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo38.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo38.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo38.yr;
                                            var var638: Float;
                                            var638 = cy23 + relativeTo38.yr;
                                            var relativeTo39: Entity;
                                            relativeTo39 = detectArea2.relativeTo;
                                            var624 = var638 * 24.0 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            var relativeTo40: Entity;
                                            relativeTo40 = detectArea2.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo40.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo40.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo40.yr;
                                            var var652: Float;
                                            var652 = cy25 + relativeTo40.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo40.hei;
                                            var624 = var652 * 24.0 - relativeTo40.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var var666: Float;
                                    var666 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var var670: Float;
                                    var670 = var666 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = detectArea2.heiPx;
                                    var var674: Float;
                                    var674 = var624 - detectArea2.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    var679 = var670 >= var674 - e1.radius * 0.75;
                                } else {
                                    var679 = false;
                                }
                                if (var679) {
                                    var var682: Float;
                                    if (detectArea2.relativeTo == null) {
                                        var682 = detectArea2.y;
                                    } else {
                                        var relativeTo41: Entity;
                                        relativeTo41 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo42: Entity;
                                            relativeTo42 = detectArea2.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo42.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo42.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo42.yr;
                                            var var696: Float;
                                            var696 = cy27 + relativeTo42.yr;
                                            var relativeTo43: Entity;
                                            relativeTo43 = detectArea2.relativeTo;
                                            var682 = var696 * 24.0 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            var relativeTo44: Entity;
                                            relativeTo44 = detectArea2.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo44.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo44.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo44.yr;
                                            var var710: Float;
                                            var710 = cy29 + relativeTo44.yr;
                                            var hei9: Float;
                                            hei9 = relativeTo44.hei;
                                            var682 = var710 * 24.0 - relativeTo44.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var var724: Float;
                                    var724 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei12: Float;
                                    e1Hei12 = e1.hei;
                                    var var728: Float;
                                    var728 = var724 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = detectArea2.heiPx;
                                    var var732: Float;
                                    var732 = var682 + detectArea2.heiPx * 0.5;
                                    var e1Radius10: Float;
                                    e1Radius10 = e1.radius;
                                    var119 = var728 < var732 + e1.radius * 0.75;
                                } else {
                                    var119 = false;
                                }
                            }
                        }
                    } else {
                        var119 = false;
                    }
                    var var1341: Bool;
                    if (var119) {
                        var is2: Bool;
                        is2 = Std.is(e1, en.inter.Door);
                        var var759: Bool;
                        if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                            var759 = false;
                        } else {
                            var var41: LevelMap;
                            if (this._level == null) {
                                var41 = null;
                            } else {
                                var41 = this._level.map;
                            }
                            var e1Cx15: Int;
                            e1Cx15 = e1.cx;
                            var e1Cy15: Int;
                            e1Cy15 = e1.cy;
                            if (e1Cx15 >= 0 && e1Cx15 < var41.wid && e1Cy15 >= 0 && e1Cy15 < var41.hei) {
                                var wid2: Int;
                                wid2 = var41.wid;
                                var759 = var41.collisions[e1Cx15 + e1Cy15 * var41.wid] & 1 != 0;
                            } else {
                                var759 = true;
                            }
                        }
                        var var772: Bool;
                        if (var759) {
                            var e1Cx16: Int;
                            e1Cx16 = e1.cx;
                            var var762: Int;
                            var762 = e1.cx - 1;
                            var e1Cy16: Int;
                            e1Cy16 = e1.cy;
                            var772 = super.sightCheckCase(var762, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                        } else {
                            var cx16: Int;
                            cx16 = this.cx;
                            var cx17: Float;
                            cx17 = this.cx;
                            var xr10: Float;
                            xr10 = this.xr;
                            var var781: Int;
                            var781 = Std.int((cx17 + this.xr) * 24.0 / 24.0);
                            var cy30: Int;
                            cy30 = this.cy;
                            var cy31: Float;
                            cy31 = this.cy;
                            var yr16: Float;
                            yr16 = this.yr;
                            var var787: Float;
                            var787 = (cy31 + this.yr) * 24.0;
                            var hei10: Float;
                            hei10 = this.hei;
                            var var794: Int;
                            var794 = Std.int((var787 - this.hei * 0.5) / 24.0);
                            var e1Cx17: Int;
                            e1Cx17 = e1.cx;
                            var e1Cx18: Float;
                            e1Cx18 = e1.cx;
                            var e1Xr8: Float;
                            e1Xr8 = e1.xr;
                            var var803: Int;
                            var803 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                            var e1Cy17: Int;
                            e1Cy17 = e1.cy;
                            var e1Cy18: Float;
                            e1Cy18 = e1.cy;
                            var e1Yr8: Float;
                            e1Yr8 = e1.yr;
                            var var809: Float;
                            var809 = (e1Cy18 + e1.yr) * 24.0;
                            var e1Hei13: Float;
                            e1Hei13 = e1.hei;
                            var var816: Int;
                            var816 = Std.int((var809 - e1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var817: Int;
                                var817 = var781;
                                var var51: Int;
                                var51 = var794;
                                var var52: Int;
                                var52 = var803;
                                var var53: Int;
                                var53 = var816;
                                var var819: LevelMap;
                                if (this._level == null) {
                                    var819 = null;
                                } else {
                                    var819 = this._level.map;
                                }
                                var var44: LevelMap;
                                var var857: Array<Int>;
                                var var858: Int;
                                var var860: Int;
                                var var862: Int;
                                var var59: Bool;
                                if (var781 >= 0 && var781 < var819.wid && var794 >= 0 && var794 < var819.hei) {
                                    var var838: Bool;
                                    if (var781 >= 0 && var781 < var819.wid && var794 >= 0 && var794 < var819.hei) {
                                        var wid3: Int;
                                        wid3 = var819.wid;
                                        var838 = var819.collisions[var781 + var794 * var819.wid] & 1 != 0;
                                    } else {
                                        var838 = true;
                                    }
                                    if (var838) {
                                        var wid5: Int;
                                        wid5 = var819.wid;
                                        if (var819.collisions[var781 + var794 * var819.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var44 = null;
                                                } else {
                                                    var44 = this._level.map;
                                                }
                                                if (var781 >= 0 && var781 < var44.wid && var794 >= 0 && var794 < var44.hei) {
                                                    var857 = var44.collisions;
                                                    var858 = var44.wid;
                                                    var860 = var781 + var794 * var858;
                                                    var862 = var857[var860];
                                                    if (var862 & 8 != 0) {
                                                        if (var781 < 0 || var781 >= var44.wid || var794 + 1 < 0 || var794 + 1 >= var44.hei || var44.collisions[var781 + (var794 + 1) * var44.wid] & 1 != 0) {
                                                            var59 = var781 >= 0 && var781 < var44.wid && var794 - 1 >= 0 && var794 - 1 < var44.hei && var44.collisions[var781 + (var794 - 1) * var44.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var44 = null;
                                        } else {
                                            var44 = this._level.map;
                                        }
                                        if (var781 >= 0 && var781 < var44.wid && var794 >= 0 && var794 < var44.hei) {
                                            var857 = var44.collisions;
                                            var858 = var44.wid;
                                            var860 = var781 + var794 * var858;
                                            var862 = var857[var860];
                                            if (var862 & 8 != 0) {
                                                if (var781 < 0 || var781 >= var44.wid || var794 + 1 < 0 || var794 + 1 >= var44.hei || var44.collisions[var781 + (var794 + 1) * var44.wid] & 1 != 0) {
                                                    var59 = var781 >= 0 && var781 < var44.wid && var794 - 1 >= 0 && var794 - 1 < var44.hei && var44.collisions[var781 + (var794 - 1) * var44.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                var var61: Bool;
                                if (!var59) {
                                    var var905: LevelMap;
                                    if (this._level == null) {
                                        var905 = null;
                                    } else {
                                        var905 = this._level.map;
                                    }
                                    var var907: Int;
                                    var907 = cast(null, Int);
                                    var wid6: Int;
                                    wid6 = var905.wid;
                                    var var910: Int;
                                    var910 = var781 + var794 * var905.wid;
                                    if (var910 >= var905.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var905.fastSpots;
                                        var var62: SpotFlags;
                                        var62 = var905.fastSpots[var910];
                                        if (var62 != null) {
                                            var var918: Int;
                                            if (var907 > 31) {
                                                var918 = var62.high;
                                            } else {
                                                var918 = var62.low;
                                            }
                                            var61 = var918 & 1 << var907 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                var var1034: Bool;
                                if (var61) {
                                    var var924: LevelMap;
                                    if (this._level == null) {
                                        var924 = null;
                                    } else {
                                        var924 = this._level.map;
                                    }
                                    var var57: LevelMap;
                                    var var965: Array<Int>;
                                    var var966: Int;
                                    var var968: Int;
                                    var var970: Int;
                                    var var63: Bool;
                                    if (var803 >= 0 && var803 < var924.wid && var816 >= 0 && var816 < var924.hei) {
                                        var var946: Bool;
                                        if (var803 >= 0 && var803 < var924.wid && var816 >= 0 && var816 < var924.hei) {
                                            var wid7: Int;
                                            wid7 = var924.wid;
                                            var946 = var924.collisions[var803 + var816 * var924.wid] & 1 != 0;
                                        } else {
                                            var946 = true;
                                        }
                                        if (var946) {
                                            var wid8: Int;
                                            wid8 = var924.wid;
                                            if (var924.collisions[var803 + var816 * var924.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var57 = null;
                                                    } else {
                                                        var57 = this._level.map;
                                                    }
                                                    if (var803 >= 0 && var803 < var57.wid && var816 >= 0 && var816 < var57.hei) {
                                                        var965 = var57.collisions;
                                                        var966 = var57.wid;
                                                        var968 = var803 + var816 * var966;
                                                        var970 = var965[var968];
                                                        if (var970 & 8 != 0) {
                                                            if (var803 < 0 || var803 >= var57.wid || var816 + 1 < 0 || var816 + 1 >= var57.hei || var57.collisions[var803 + (var816 + 1) * var57.wid] & 1 != 0) {
                                                                var63 = var803 >= 0 && var803 < var57.wid && var816 - 1 >= 0 && var816 - 1 < var57.hei && var57.collisions[var803 + (var816 - 1) * var57.wid] & 512 != 0;
                                                            } else {
                                                                var63 = true;
                                                            }
                                                        } else {
                                                            var63 = false;
                                                        }
                                                    } else {
                                                        var63 = false;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var57 = null;
                                            } else {
                                                var57 = this._level.map;
                                            }
                                            if (var803 >= 0 && var803 < var57.wid && var816 >= 0 && var816 < var57.hei) {
                                                var965 = var57.collisions;
                                                var966 = var57.wid;
                                                var968 = var803 + var816 * var966;
                                                var970 = var965[var968];
                                                if (var970 & 8 != 0) {
                                                    if (var803 < 0 || var803 >= var57.wid || var816 + 1 < 0 || var816 + 1 >= var57.hei || var57.collisions[var803 + (var816 + 1) * var57.wid] & 1 != 0) {
                                                        var63 = var803 >= 0 && var803 < var57.wid && var816 - 1 >= 0 && var816 - 1 < var57.hei && var57.collisions[var803 + (var816 - 1) * var57.wid] & 512 != 0;
                                                    } else {
                                                        var63 = true;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                    var var64: Bool;
                                    if (!var63) {
                                        var var1015: LevelMap;
                                        if (this._level == null) {
                                            var1015 = null;
                                        } else {
                                            var1015 = this._level.map;
                                        }
                                        var var1017: Int;
                                        var1017 = cast(null, Int);
                                        var wid9: Int;
                                        wid9 = var1015.wid;
                                        var var1020: Int;
                                        var1020 = var803 + var816 * var1015.wid;
                                        if (var1020 >= var1015.fastSpots.length) {
                                            var64 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var1015.fastSpots;
                                            var var1025: SpotFlags;
                                            var1025 = var1015.fastSpots[var1020];
                                            if (var1025 != null) {
                                                var var1029: Int;
                                                if (var1017 > 31) {
                                                    var1029 = var1025.high;
                                                } else {
                                                    var1029 = var1025.low;
                                                }
                                                var64 = var1029 & 1 << var1017 != 0;
                                            } else {
                                                var64 = false;
                                            }
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                    var1034 = !var64;
                                } else {
                                    var1034 = true;
                                }
                                if (var1034) {
                                    var772 = false;
                                } else {
                                    var var1037: Int;
                                    var1037 = var816 - var794;
                                    var var1038: Int;
                                    var1038 = var803 - var781;
                                    var var1040: Int;
                                    var1040 = (var1037 < 0 ? -var1037 : var1037);
                                    var var1042: Int;
                                    var1042 = (var1038 < 0 ? -var1038 : var1038);
                                    var var1043: Bool;
                                    var1043 = var1040 > var1042;
                                    if (var1040 > var1042) {
                                        var817 = var794;
                                        var51 = var781;
                                        var52 = var816;
                                        var53 = var803;
                                    }
                                    if (var52 < var817) {
                                        var var1044: Int;
                                        var1044 = var817;
                                        var817 = var52;
                                        var52 = var1044;
                                        var var1045: Int;
                                        var1045 = var51;
                                        var51 = var53;
                                        var53 = var1045;
                                    }
                                    var var1046: Int;
                                    var1046 = var52 - var817;
                                    var var1047: Int;
                                    var1047 = var53 - var51;
                                    var var1049: Int;
                                    var1049 = Math.floor((var53 - var51 < 0 ? -var1047 : var1047));
                                    var var1053: Int;
                                    var1053 = Math.floor(var1046 / 2.0);
                                    var var68: Int;
                                    var68 = var51;
                                    var var69: Int;
                                    var69 = (var51 < var53 ? 1 : -1);
                                    var var1054: Bool;
                                    var1054 = true;
                                    if (var1043) {
                                        var var71: Int;
                                        var71 = var52 + 1;
                                        for (var1055 in var817...var71) {
                                            var var1057: LevelMap;
                                            if (this._level == null) {
                                                var1057 = null;
                                            } else {
                                                var1057 = this._level.map;
                                            }
                                            var var1090: LevelMap;
                                            var var1096: Array<Int>;
                                            var var1097: Int;
                                            var var1099: Int;
                                            var var1101: Int;
                                            var var77: Bool;
                                            if (var68 >= 0 && var68 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) {
                                                var var1076: Bool;
                                                if (var68 >= 0 && var68 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) {
                                                    var wid4: Int;
                                                    wid4 = var1057.wid;
                                                    var1076 = var1057.collisions[var68 + var1055 * var1057.wid] & 1 != 0;
                                                } else {
                                                    var1076 = true;
                                                }
                                                if (var1076) {
                                                    var wid10: Int;
                                                    wid10 = var1057.wid;
                                                    if (var1057.collisions[var68 + var1055 * var1057.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var1090 = null;
                                                            } else {
                                                                var1090 = this._level.map;
                                                            }
                                                            if (var68 >= 0 && var68 < var1090.wid && var1055 >= 0 && var1055 < var1090.hei) {
                                                                var1096 = var1090.collisions;
                                                                var1097 = var1090.wid;
                                                                var1099 = var68 + var1055 * var1097;
                                                                var1101 = var1096[var1099];
                                                                if (var1101 & 8 != 0) {
                                                                    if (var68 < 0 || var68 >= var1090.wid || var1055 + 1 < 0 || var1055 + 1 >= var1090.hei || var1090.collisions[var68 + (var1055 + 1) * var1090.wid] & 1 != 0) {
                                                                        var77 = var68 >= 0 && var68 < var1090.wid && var1055 - 1 >= 0 && var1055 - 1 < var1090.hei && var1090.collisions[var68 + (var1055 - 1) * var1090.wid] & 512 != 0;
                                                                    } else {
                                                                        var77 = true;
                                                                    }
                                                                } else {
                                                                    var77 = false;
                                                                }
                                                            } else {
                                                                var77 = false;
                                                            }
                                                        } else {
                                                            var77 = false;
                                                        }
                                                    } else {
                                                        var77 = true;
                                                    }
                                                } else {
                                                    var77 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1090 = null;
                                                    } else {
                                                        var1090 = this._level.map;
                                                    }
                                                    if (var68 >= 0 && var68 < var1090.wid && var1055 >= 0 && var1055 < var1090.hei) {
                                                        var1096 = var1090.collisions;
                                                        var1097 = var1090.wid;
                                                        var1099 = var68 + var1055 * var1097;
                                                        var1101 = var1096[var1099];
                                                        if (var1101 & 8 != 0) {
                                                            if (var68 < 0 || var68 >= var1090.wid || var1055 + 1 < 0 || var1055 + 1 >= var1090.hei || var1090.collisions[var68 + (var1055 + 1) * var1090.wid] & 1 != 0) {
                                                                var77 = var68 >= 0 && var68 < var1090.wid && var1055 - 1 >= 0 && var1055 - 1 < var1090.hei && var1090.collisions[var68 + (var1055 - 1) * var1090.wid] & 512 != 0;
                                                            } else {
                                                                var77 = true;
                                                            }
                                                        } else {
                                                            var77 = false;
                                                        }
                                                    } else {
                                                        var77 = false;
                                                    }
                                                } else {
                                                    var77 = false;
                                                }
                                            }
                                            var var79: Bool;
                                            if (!var77) {
                                                var var1144: LevelMap;
                                                if (this._level == null) {
                                                    var1144 = null;
                                                } else {
                                                    var1144 = this._level.map;
                                                }
                                                var var1146: Int;
                                                var1146 = cast(null, Int);
                                                var wid11: Int;
                                                wid11 = var1144.wid;
                                                var var1149: Int;
                                                var1149 = var68 + var1055 * var1144.wid;
                                                if (var1149 >= var1144.fastSpots.length) {
                                                    var79 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var1144.fastSpots;
                                                    var var1154: SpotFlags;
                                                    var1154 = var1144.fastSpots[var1149];
                                                    if (var1154 != null) {
                                                        var var1158: Int;
                                                        if (var1146 > 31) {
                                                            var1158 = var1154.high;
                                                        } else {
                                                            var1158 = var1154.low;
                                                        }
                                                        var79 = var1158 & 1 << var1146 != 0;
                                                    } else {
                                                        var79 = false;
                                                    }
                                                }
                                            } else {
                                                var79 = true;
                                            }
                                            if (!var79) {
                                                var1054 = false;
                                                break;
                                            }
                                            var var1164: Int;
                                            var1164 = var1053 - var1049;
                                            var1053 = var1164;
                                            if (var1164 < 0) {
                                                var68 += var69;
                                                var1053 += var1046;
                                            }
                                        }
                                    } else {
                                        var var1170: Int;
                                        var1170 = var52 + 1;
                                        for (var1171 in var817...var1170) {
                                            var var1173: LevelMap;
                                            if (this._level == null) {
                                                var1173 = null;
                                            } else {
                                                var1173 = this._level.map;
                                            }
                                            var var1209: LevelMap;
                                            var var1215: Array<Int>;
                                            var var1216: Int;
                                            var var1218: Int;
                                            var var1220: Int;
                                            var var1264: Bool;
                                            if (var1171 >= 0 && var1171 < var1173.wid && var68 >= 0 && var68 < var1173.hei) {
                                                var var1195: Bool;
                                                if (var1171 >= 0 && var1171 < var1173.wid && var68 >= 0 && var68 < var1173.hei) {
                                                    var wid12: Int;
                                                    wid12 = var1173.wid;
                                                    var1195 = var1173.collisions[var1171 + var68 * var1173.wid] & 1 != 0;
                                                } else {
                                                    var1195 = true;
                                                }
                                                if (var1195) {
                                                    var wid13: Int;
                                                    wid13 = var1173.wid;
                                                    if (var1173.collisions[var1171 + var68 * var1173.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var1209 = null;
                                                            } else {
                                                                var1209 = this._level.map;
                                                            }
                                                            if (var1171 >= 0 && var1171 < var1209.wid && var68 >= 0 && var68 < var1209.hei) {
                                                                var1215 = var1209.collisions;
                                                                var1216 = var1209.wid;
                                                                var1218 = var1171 + var68 * var1216;
                                                                var1220 = var1215[var1218];
                                                                if (var1220 & 8 != 0) {
                                                                    if (var1171 < 0 || var1171 >= var1209.wid || var68 + 1 < 0 || var68 + 1 >= var1209.hei || var1209.collisions[var1171 + (var68 + 1) * var1209.wid] & 1 != 0) {
                                                                        var1264 = var1171 >= 0 && var1171 < var1209.wid && var68 - 1 >= 0 && var68 - 1 < var1209.hei && var1209.collisions[var1171 + (var68 - 1) * var1209.wid] & 512 != 0;
                                                                    } else {
                                                                        var1264 = true;
                                                                    }
                                                                } else {
                                                                    var1264 = false;
                                                                }
                                                            } else {
                                                                var1264 = false;
                                                            }
                                                        } else {
                                                            var1264 = false;
                                                        }
                                                    } else {
                                                        var1264 = true;
                                                    }
                                                } else {
                                                    var1264 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1209 = null;
                                                    } else {
                                                        var1209 = this._level.map;
                                                    }
                                                    if (var1171 >= 0 && var1171 < var1209.wid && var68 >= 0 && var68 < var1209.hei) {
                                                        var1215 = var1209.collisions;
                                                        var1216 = var1209.wid;
                                                        var1218 = var1171 + var68 * var1216;
                                                        var1220 = var1215[var1218];
                                                        if (var1220 & 8 != 0) {
                                                            if (var1171 < 0 || var1171 >= var1209.wid || var68 + 1 < 0 || var68 + 1 >= var1209.hei || var1209.collisions[var1171 + (var68 + 1) * var1209.wid] & 1 != 0) {
                                                                var1264 = var1171 >= 0 && var1171 < var1209.wid && var68 - 1 >= 0 && var68 - 1 < var1209.hei && var1209.collisions[var1171 + (var68 - 1) * var1209.wid] & 512 != 0;
                                                            } else {
                                                                var1264 = true;
                                                            }
                                                        } else {
                                                            var1264 = false;
                                                        }
                                                    } else {
                                                        var1264 = false;
                                                    }
                                                } else {
                                                    var1264 = false;
                                                }
                                            }
                                            var var1274: Bool;
                                            if (!var1264) {
                                                var var1266: LevelMap;
                                                if (this._level == null) {
                                                    var1266 = null;
                                                } else {
                                                    var1266 = this._level.map;
                                                }
                                                var var1268: Int;
                                                var1268 = cast(null, Int);
                                                var wid14: Int;
                                                wid14 = var1266.wid;
                                                var var1271: Int;
                                                var1271 = var1171 + var68 * var1266.wid;
                                                if (var1271 >= var1266.fastSpots.length) {
                                                    var1274 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var1266.fastSpots;
                                                    var var1277: SpotFlags;
                                                    var1277 = var1266.fastSpots[var1271];
                                                    if (var1277 != null) {
                                                        var var1281: Int;
                                                        if (var1268 > 31) {
                                                            var1281 = var1277.high;
                                                        } else {
                                                            var1281 = var1277.low;
                                                        }
                                                        var1274 = var1281 & 1 << var1268 != 0;
                                                    } else {
                                                        var1274 = false;
                                                    }
                                                }
                                            } else {
                                                var1274 = true;
                                            }
                                            if (!var1274) {
                                                var1054 = false;
                                                break;
                                            }
                                            var var1287: Int;
                                            var1287 = var1053 - var1049;
                                            var1053 = var1287;
                                            if (var1287 < 0) {
                                                var68 += var69;
                                                var1053 += var1046;
                                            }
                                        }
                                    }
                                    var772 = var1054;
                                }
                            } else {
                                var var1291: Int;
                                var1291 = var781;
                                var var1292: Int;
                                var1292 = var794;
                                var var1293: Int;
                                var1293 = var803;
                                var var1294: Int;
                                var1294 = var816;
                                var var80: ((Int, Int) -> Bool);
                                if (false) {
                                    var80 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var80 = this.isPositionEmpty;
                                }
                                if (var80(var781, var794) && var80(var803, var816)) {
                                    var var1298: Int;
                                    var1298 = var816 - var794;
                                    var var1299: Int;
                                    var1299 = var803 - var781;
                                    var var1301: Int;
                                    var1301 = (var1298 < 0 ? -var1298 : var1298);
                                    var var1303: Int;
                                    var1303 = (var1299 < 0 ? -var1299 : var1299);
                                    var var1304: Bool;
                                    var1304 = var1301 > var1303;
                                    if (var1301 > var1303) {
                                        var1291 = var794;
                                        var1292 = var781;
                                        var1293 = var816;
                                        var1294 = var803;
                                    }
                                    if (var1293 < var1291) {
                                        var var1305: Int;
                                        var1305 = var1291;
                                        var1291 = var1293;
                                        var1293 = var1305;
                                        var var1306: Int;
                                        var1306 = var1292;
                                        var1292 = var1294;
                                        var1294 = var1306;
                                    }
                                    var var1307: Int;
                                    var1307 = var1293 - var1291;
                                    var var1308: Int;
                                    var1308 = var1294 - var1292;
                                    var var1312: Int;
                                    var1312 = Math.floor((var1294 - var1292 < 0 ? -var1308 : var1308));
                                    var var1316: Int;
                                    var1316 = Math.floor(var1307 / 2.0);
                                    var var1317: Int;
                                    var1317 = var1292;
                                    var var1318: Int;
                                    var1318 = (var1292 < var1294 ? 1 : -1);
                                    var var1319: Bool;
                                    var1319 = true;
                                    if (var1304) {
                                        var var1322: Int;
                                        var1322 = var1293 + 1;
                                        for (var1323 in var1291...var1322) {
                                            var var1324: Bool;
                                            var1324 = var80(var1317, var1323);
                                            if (!var1324) {
                                                var1319 = false;
                                                break;
                                            }
                                            var var1326: Int;
                                            var1326 = var1316 - var1312;
                                            var1316 = var1326;
                                            if (var1326 < 0) {
                                                var1317 += var1318;
                                                var1316 += var1307;
                                            }
                                        }
                                    } else {
                                        var var1332: Int;
                                        var1332 = var1293 + 1;
                                        for (var1333 in var1291...var1332) {
                                            var var1334: Bool;
                                            var1334 = var80(var1333, var1317);
                                            if (!var1334) {
                                                var1319 = false;
                                                break;
                                            }
                                            var var1336: Int;
                                            var1336 = var1316 - var1312;
                                            var1316 = var1336;
                                            if (var1336 < 0) {
                                                var1317 += var1318;
                                                var1316 += var1307;
                                            }
                                        }
                                    }
                                    var772 = var1319;
                                } else {
                                    var772 = false;
                                }
                            }
                        }
                        var1341 = !var772;
                    } else {
                        var1341 = true;
                    }
                    if (var1341) {
                        continue;
                    }
                    e1.setAffectS(68, 0.1);
                    var e1Dx: Float;
                    e1Dx = e1.dx;
                    var e1Cx19: Int;
                    e1Cx19 = e1.cx;
                    var e1Cx20: Float;
                    e1Cx20 = e1.cx;
                    var e1Xr9: Float;
                    e1Xr9 = e1.xr;
                    var var1349: Float;
                    var1349 = e1Cx20 + e1.xr;
                    var cx18: Int;
                    cx18 = this.cx;
                    var cx19: Float;
                    cx19 = this.cx;
                    var xr11: Float;
                    xr11 = this.xr;
                    var var1358: Int;
                    var1358 = ((cx19 + this.xr) * 24.0 < var1349 * 24.0 ? -1 : 1);
                    var e1Cx21: Int;
                    e1Cx21 = e1.cx;
                    var e1Cx22: Float;
                    e1Cx22 = e1.cx;
                    var e1Xr10: Float;
                    e1Xr10 = e1.xr;
                    var var1363: Float;
                    var1363 = e1Cx22 + e1.xr;
                    var cx20: Int;
                    cx20 = this.cx;
                    var cx21: Float;
                    cx21 = this.cx;
                    var xr12: Float;
                    xr12 = this.xr;
                    var var1368: Float;
                    var1368 = var1363 - (cx21 + this.xr);
                    var e1Cy19: Int;
                    e1Cy19 = e1.cy;
                    var e1Cy20: Float;
                    e1Cy20 = e1.cy;
                    var e1Yr9: Float;
                    e1Yr9 = e1.yr;
                    var var1372: Float;
                    var1372 = e1Cy20 + e1.yr;
                    var e1Hei14: Float;
                    e1Hei14 = e1.hei;
                    var var1375: Float;
                    var1375 = var1372 - 0.020833333333333332 * e1.hei;
                    var cy32: Int;
                    cy32 = this.cy;
                    var cy33: Float;
                    cy33 = this.cy;
                    var yr17: Float;
                    yr17 = this.yr;
                    var var1379: Float;
                    var1379 = cy33 + this.yr;
                    var hei11: Float;
                    hei11 = this.hei;
                    var var1382: Float;
                    var1382 = var1379 - 0.020833333333333332 * this.hei;
                    var var1388: Float;
                    var1388 = Math.sqrt(var1368 * var1368 + (var1375 - var1382) * (var1375 - var1382));
                    var infProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    infProps = inf.props;
                    var var1393: Float;
                    var1393 = 1.0 - var1388 / cast(inf.props.range, Int);
                    e1.dx = e1Dx + 0.3 * var1358 * (var1393 < 0.0 ? 0.0 : var1393);
                    var is3: Bool;
                    is3 = Std.is(e1, en.Hero);
                    var var1432: Bool;
                    if (is3) {
                        var e1Cx23: Int;
                        e1Cx23 = e1.cx;
                        var e1Cx24: Float;
                        e1Cx24 = e1.cx;
                        var e1Xr11: Float;
                        e1Xr11 = e1.xr;
                        var var1406: Float;
                        var1406 = e1Cx24 + e1.xr;
                        var cx22: Int;
                        cx22 = this.cx;
                        var cx23: Float;
                        cx23 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var1410: Float;
                        var1410 = var1406 - (cx23 + this.xr);
                        var e1Cy21: Int;
                        e1Cy21 = e1.cy;
                        var e1Cy22: Float;
                        e1Cy22 = e1.cy;
                        var e1Yr10: Float;
                        e1Yr10 = e1.yr;
                        var var1414: Float;
                        var1414 = e1Cy22 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var1416: Float;
                        var1416 = var1414 - 0.020833333333333332 * e1.hei;
                        var cy34: Int;
                        cy34 = this.cy;
                        var cy35: Float;
                        cy35 = this.cy;
                        var yr18: Float;
                        yr18 = this.yr;
                        var var1420: Float;
                        var1420 = cy35 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var1422: Float;
                        var1422 = var1420 - 0.020833333333333332 * this.hei;
                        var var1427: Float;
                        var1427 = Math.sqrt(var1410 * var1410 + (var1416 - var1422) * (var1416 - var1422));
                        var infProps2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                        infProps2 = inf.props;
                        var1432 = var1427 <= cast(inf.props.range, Int);
                    } else {
                        var1432 = false;
                    }
                    if (var1432) {
                        var var88: en.Hero;
                        var88 = (cast e1 : en.Hero);
                        var cd4: tool.Cooldown;
                        cd4 = var88.cd;
                        var exists2: Bool;
                        exists2 = var88.cd.fastCheck.exists(-1830813696);
                        var var1446: Bool;
                        if (exists2) {
                            var cd5: tool.Cooldown;
                            cd5 = var88.cd;
                            var get2: Dynamic;
                            get2 = var88.cd.fastCheck.get(-1830813696);
                            var var89: tool.Cooldown.CdInst;
                            var89 = get2;
                            var var1441: Float;
                            if (var89 == null) {
                                var1441 = 0.0;
                            } else {
                                var1441 = var89.frames;
                            }
                            var cd6: tool.Cooldown;
                            cd6 = var88.cd;
                            var1446 = var1441 / var88.cd.baseFps <= 0.1;
                        } else {
                            var1446 = true;
                        }
                        if (!var1446) {
                            var cd7: tool.Cooldown;
                            cd7 = var88.cd;
                            var cd2: tool.Cooldown;
                            cd2 = var88.cd;
                            var cd3: tool.Cooldown;
                            cd3 = var88.cd;
                            var get3: Dynamic;
                            get3 = var88.cd.fastCheck.get(-1830813696);
                            var var1451: tool.Cooldown.CdInst;
                            var1451 = get3;
                            var var1452: Float;
                            if (var1451 == null) {
                                var1452 = 0.0;
                            } else {
                                var1452 = var1451.frames;
                            }
                            var cd8: tool.Cooldown;
                            cd8 = var88.cd;
                            var var1457: Float;
                            var1457 = var1452 / var88.cd.baseFps - 0.1;
                            var baseFps2: Float;
                            baseFps2 = cd2.baseFps;
                            var var1462: Float;
                            var1462 = Math.ffloor(var1457 * cd2.baseFps * 1000.0);
                            var var1464: Float;
                            var1464 = var1462 / 1000.0;
                            var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                            fastCheck2 = cd7.fastCheck;
                            var get4: Dynamic;
                            get4 = cd7.fastCheck.get(-1830813696);
                            var var90: tool.Cooldown.CdInst;
                            var90 = get4;
                            if (var90 == null || !(var1464 < var90.frames) || !false) {
                                if (var1464 <= 0.0 && var90 != null) {
                                    if (var90 != null) {
                                        var cdList2: Array<tool.Cooldown.CdInst>;
                                        cdList2 = cast cd7.cdList;
                                        cd7.cdList.remove(var90);
                                        var90.frames = 0.0;
                                        cd7.fastCheck.remove(var90.k);
                                    }
                                } else {
                                    if (var90 != null) {
                                        var90.frames = var1464;
                                    } else {
                                        var cdInst: tool.Cooldown.CdInst;
                                        cdInst = new tool.Cooldown.CdInst(-1830813696, var1464);
                                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                                        fastCheck3 = cd7.fastCheck;
                                        cd7.fastCheck.set(-1830813696, cdInst);
                                        cd7.cdList.push(cdInst);
                                    }
                                }
                            }
                        }
                    }
                    var hitArea2: tool.Area;
                    hitArea2 = this.hitArea;
                    var var1486: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea2.isCircle) {
                                var var1490: Float;
                                if (hitArea2.relativeTo == null) {
                                    var1490 = hitArea2.x;
                                } else {
                                    var relativeTo45: Entity;
                                    relativeTo45 = hitArea2.relativeTo;
                                    var cx24: Int;
                                    cx24 = relativeTo45.cx;
                                    var cx25: Float;
                                    cx25 = relativeTo45.cx;
                                    var xr13: Float;
                                    xr13 = relativeTo45.xr;
                                    var var1497: Float;
                                    var1497 = (cx25 + relativeTo45.xr) * 24.0;
                                    var relativeTo3: Entity;
                                    relativeTo3 = hitArea2.relativeTo;
                                    var1490 = var1497 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var e1Cx25: Int;
                                e1Cx25 = e1.cx;
                                var e1Cx26: Float;
                                e1Cx26 = e1.cx;
                                var e1Xr12: Float;
                                e1Xr12 = e1.xr;
                                var var1507: Float;
                                var1507 = (e1Cx26 + e1.xr) * 24.0;
                                var e1Radius11: Float;
                                e1Radius11 = e1.radius;
                                var var1509: Float;
                                var1509 = var1507 - e1.radius;
                                var widPx12: Float;
                                widPx12 = hitArea2.widPx;
                                var var1552: Bool;
                                if (var1490 >= var1509 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var1521: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var1521 = hitArea2.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = hitArea2.relativeTo;
                                        var cx26: Int;
                                        cx26 = relativeTo46.cx;
                                        var cx27: Float;
                                        cx27 = relativeTo46.cx;
                                        var xr14: Float;
                                        xr14 = relativeTo46.xr;
                                        var var1528: Float;
                                        var1528 = (cx27 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity;
                                        relativeTo47 = hitArea2.relativeTo;
                                        var1521 = var1528 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var e1Cx27: Int;
                                    e1Cx27 = e1.cx;
                                    var e1Cx28: Float;
                                    e1Cx28 = e1.cx;
                                    var e1Xr13: Float;
                                    e1Xr13 = e1.xr;
                                    var var1539: Float;
                                    var1539 = (e1Cx28 + e1.xr) * 24.0;
                                    var e1Radius12: Float;
                                    e1Radius12 = e1.radius;
                                    var var1541: Float;
                                    var1541 = var1539 + e1.radius;
                                    var widPx13: Float;
                                    widPx13 = hitArea2.widPx;
                                    var1552 = var1521 < var1541 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1552 = false;
                                }
                                var var1613: Bool;
                                if (var1552) {
                                    var var1554: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var1554 = hitArea2.y;
                                    } else {
                                        var relativeTo48: Entity;
                                        relativeTo48 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity;
                                            relativeTo49 = hitArea2.relativeTo;
                                            var cy36: Int;
                                            cy36 = relativeTo49.cy;
                                            var cy37: Float;
                                            cy37 = relativeTo49.cy;
                                            var yr19: Float;
                                            yr19 = relativeTo49.yr;
                                            var var1570: Float;
                                            var1570 = (cy37 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity;
                                            relativeTo50 = hitArea2.relativeTo;
                                            var1554 = var1570 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = hitArea2.relativeTo;
                                            var cy38: Int;
                                            cy38 = relativeTo51.cy;
                                            var cy39: Float;
                                            cy39 = relativeTo51.cy;
                                            var yr20: Float;
                                            yr20 = relativeTo51.yr;
                                            var var1583: Float;
                                            var1583 = (cy39 + relativeTo51.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = relativeTo51.hei;
                                            var1554 = var1583 - relativeTo51.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy23: Int;
                                    e1Cy23 = e1.cy;
                                    var e1Cy24: Float;
                                    e1Cy24 = e1.cy;
                                    var e1Yr11: Float;
                                    e1Yr11 = e1.yr;
                                    var var1594: Float;
                                    var1594 = (e1Cy24 + e1.yr) * 24.0;
                                    var e1Hei15: Float;
                                    e1Hei15 = e1.hei;
                                    var var1598: Float;
                                    var1598 = var1594 - e1.hei * 0.5;
                                    var e1Hei16: Float;
                                    e1Hei16 = e1.hei;
                                    var var1602: Float;
                                    var1602 = var1598 - e1.hei * 0.5;
                                    var widPx14: Float;
                                    widPx14 = hitArea2.widPx;
                                    var1613 = var1554 >= var1602 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1613 = false;
                                }
                                if (var1613) {
                                    var var1615: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var1615 = hitArea2.y;
                                    } else {
                                        var relativeTo52: Entity;
                                        relativeTo52 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity;
                                            relativeTo53 = hitArea2.relativeTo;
                                            var cy40: Int;
                                            cy40 = relativeTo53.cy;
                                            var cy41: Float;
                                            cy41 = relativeTo53.cy;
                                            var yr21: Float;
                                            yr21 = relativeTo53.yr;
                                            var var1631: Float;
                                            var1631 = (cy41 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity;
                                            relativeTo54 = hitArea2.relativeTo;
                                            var1615 = var1631 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = hitArea2.relativeTo;
                                            var cy42: Int;
                                            cy42 = relativeTo55.cy;
                                            var cy43: Float;
                                            cy43 = relativeTo55.cy;
                                            var yr22: Float;
                                            yr22 = relativeTo55.yr;
                                            var var1644: Float;
                                            var1644 = (cy43 + relativeTo55.yr) * 24.0;
                                            var hei13: Float;
                                            hei13 = relativeTo55.hei;
                                            var1615 = var1644 - relativeTo55.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy25: Int;
                                    e1Cy25 = e1.cy;
                                    var e1Cy26: Float;
                                    e1Cy26 = e1.cy;
                                    var e1Yr12: Float;
                                    e1Yr12 = e1.yr;
                                    var var1655: Float;
                                    var1655 = (e1Cy26 + e1.yr) * 24.0;
                                    var e1Hei17: Float;
                                    e1Hei17 = e1.hei;
                                    var var1659: Float;
                                    var1659 = var1655 - e1.hei * 0.5;
                                    var e1Hei18: Float;
                                    e1Hei18 = e1.hei;
                                    var var1663: Float;
                                    var1663 = var1659 + e1.hei * 0.5;
                                    var widPx15: Float;
                                    widPx15 = hitArea2.widPx;
                                    var1486 = var1615 < var1663 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1486 = false;
                                }
                            } else {
                                var var1677: Float;
                                if (hitArea2.relativeTo == null) {
                                    var1677 = hitArea2.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = hitArea2.relativeTo;
                                    var cx28: Int;
                                    cx28 = relativeTo56.cx;
                                    var cx29: Float;
                                    cx29 = relativeTo56.cx;
                                    var xr15: Float;
                                    xr15 = relativeTo56.xr;
                                    var var1684: Float;
                                    var1684 = (cx29 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity;
                                    relativeTo57 = hitArea2.relativeTo;
                                    var1677 = var1684 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var e1Cx29: Int;
                                e1Cx29 = e1.cx;
                                var e1Cx30: Float;
                                e1Cx30 = e1.cx;
                                var e1Xr14: Float;
                                e1Xr14 = e1.xr;
                                var var1695: Float;
                                var1695 = (e1Cx30 + e1.xr) * 24.0;
                                var e1Radius13: Float;
                                e1Radius13 = e1.radius;
                                var var1697: Float;
                                var1697 = var1695 - e1.radius;
                                var widPx16: Float;
                                widPx16 = hitArea2.widPx;
                                var var1728: Bool;
                                if (var1677 >= var1697 - hitArea2.widPx * 0.5) {
                                    var var1703: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var1703 = hitArea2.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = hitArea2.relativeTo;
                                        var cx30: Int;
                                        cx30 = relativeTo58.cx;
                                        var cx31: Float;
                                        cx31 = relativeTo58.cx;
                                        var xr16: Float;
                                        xr16 = relativeTo58.xr;
                                        var var1710: Float;
                                        var1710 = (cx31 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity;
                                        relativeTo59 = hitArea2.relativeTo;
                                        var1703 = var1710 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var e1Cx31: Int;
                                    e1Cx31 = e1.cx;
                                    var e1Cx32: Float;
                                    e1Cx32 = e1.cx;
                                    var e1Xr15: Float;
                                    e1Xr15 = e1.xr;
                                    var var1721: Float;
                                    var1721 = (e1Cx32 + e1.xr) * 24.0;
                                    var e1Radius14: Float;
                                    e1Radius14 = e1.radius;
                                    var var1723: Float;
                                    var1723 = var1721 + e1.radius;
                                    var widPx17: Float;
                                    widPx17 = hitArea2.widPx;
                                    var1728 = var1703 < var1723 + hitArea2.widPx * 0.5;
                                } else {
                                    var1728 = false;
                                }
                                var var1783: Bool;
                                if (var1728) {
                                    var var1730: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var1730 = hitArea2.y;
                                    } else {
                                        var relativeTo60: Entity;
                                        relativeTo60 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity;
                                            relativeTo61 = hitArea2.relativeTo;
                                            var cy44: Int;
                                            cy44 = relativeTo61.cy;
                                            var cy45: Float;
                                            cy45 = relativeTo61.cy;
                                            var yr23: Float;
                                            yr23 = relativeTo61.yr;
                                            var var1746: Float;
                                            var1746 = (cy45 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity;
                                            relativeTo62 = hitArea2.relativeTo;
                                            var1730 = var1746 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = hitArea2.relativeTo;
                                            var cy46: Int;
                                            cy46 = relativeTo63.cy;
                                            var cy47: Float;
                                            cy47 = relativeTo63.cy;
                                            var yr24: Float;
                                            yr24 = relativeTo63.yr;
                                            var var1759: Float;
                                            var1759 = (cy47 + relativeTo63.yr) * 24.0;
                                            var hei14: Float;
                                            hei14 = relativeTo63.hei;
                                            var1730 = var1759 - relativeTo63.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy27: Int;
                                    e1Cy27 = e1.cy;
                                    var e1Cy28: Float;
                                    e1Cy28 = e1.cy;
                                    var e1Yr13: Float;
                                    e1Yr13 = e1.yr;
                                    var var1770: Float;
                                    var1770 = (e1Cy28 + e1.yr) * 24.0;
                                    var e1Hei19: Float;
                                    e1Hei19 = e1.hei;
                                    var var1774: Float;
                                    var1774 = var1770 - e1.hei * 0.5;
                                    var e1Hei20: Float;
                                    e1Hei20 = e1.hei;
                                    var var1778: Float;
                                    var1778 = var1774 - e1.hei * 0.5;
                                    var heiPx6: Float;
                                    heiPx6 = hitArea2.heiPx;
                                    var1783 = var1730 >= var1778 - hitArea2.heiPx * 0.5;
                                } else {
                                    var1783 = false;
                                }
                                if (var1783) {
                                    var var1785: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var1785 = hitArea2.y;
                                    } else {
                                        var relativeTo64: Entity;
                                        relativeTo64 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity;
                                            relativeTo65 = hitArea2.relativeTo;
                                            var cy48: Int;
                                            cy48 = relativeTo65.cy;
                                            var cy49: Float;
                                            cy49 = relativeTo65.cy;
                                            var yr25: Float;
                                            yr25 = relativeTo65.yr;
                                            var var1801: Float;
                                            var1801 = (cy49 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity;
                                            relativeTo66 = hitArea2.relativeTo;
                                            var1785 = var1801 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = hitArea2.relativeTo;
                                            var cy50: Int;
                                            cy50 = relativeTo67.cy;
                                            var cy51: Float;
                                            cy51 = relativeTo67.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo67.yr;
                                            var var1814: Float;
                                            var1814 = (cy51 + relativeTo67.yr) * 24.0;
                                            var hei15: Float;
                                            hei15 = relativeTo67.hei;
                                            var1785 = var1814 - relativeTo67.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy29: Int;
                                    e1Cy29 = e1.cy;
                                    var e1Cy30: Float;
                                    e1Cy30 = e1.cy;
                                    var e1Yr14: Float;
                                    e1Yr14 = e1.yr;
                                    var var1825: Float;
                                    var1825 = (e1Cy30 + e1.yr) * 24.0;
                                    var e1Hei21: Float;
                                    e1Hei21 = e1.hei;
                                    var var1829: Float;
                                    var1829 = var1825 - e1.hei * 0.5;
                                    var e1Hei22: Float;
                                    e1Hei22 = e1.hei;
                                    var var1833: Float;
                                    var1833 = var1829 + e1.hei * 0.5;
                                    var heiPx7: Float;
                                    heiPx7 = hitArea2.heiPx;
                                    var1486 = var1785 < var1833 + hitArea2.heiPx * 0.5;
                                } else {
                                    var1486 = false;
                                }
                            }
                        } else {
                            if (hitArea2.isCircle) {
                                var var1843: Float;
                                if (hitArea2.relativeTo == null) {
                                    var1843 = hitArea2.x;
                                } else {
                                    var relativeTo68: Entity;
                                    relativeTo68 = hitArea2.relativeTo;
                                    var cx32: Int;
                                    cx32 = relativeTo68.cx;
                                    var cx33: Float;
                                    cx33 = relativeTo68.cx;
                                    var xr17: Float;
                                    xr17 = relativeTo68.xr;
                                    var var1848: Float;
                                    var1848 = cx33 + relativeTo68.xr;
                                    var relativeTo69: Entity;
                                    relativeTo69 = hitArea2.relativeTo;
                                    var1843 = var1848 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var var1859: Float;
                                if (hitArea2.relativeTo == null) {
                                    var1859 = hitArea2.y;
                                } else {
                                    var relativeTo70: Entity;
                                    relativeTo70 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity;
                                        relativeTo71 = hitArea2.relativeTo;
                                        var cy52: Int;
                                        cy52 = relativeTo71.cy;
                                        var cy53: Float;
                                        cy53 = relativeTo71.cy;
                                        var yr27: Float;
                                        yr27 = relativeTo71.yr;
                                        var var1873: Float;
                                        var1873 = cy53 + relativeTo71.yr;
                                        var relativeTo72: Entity;
                                        relativeTo72 = hitArea2.relativeTo;
                                        var1859 = var1873 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = hitArea2.relativeTo;
                                        var cy54: Int;
                                        cy54 = relativeTo73.cy;
                                        var cy55: Float;
                                        cy55 = relativeTo73.cy;
                                        var yr28: Float;
                                        yr28 = relativeTo73.yr;
                                        var var1887: Float;
                                        var1887 = cy55 + relativeTo73.yr;
                                        var hei16: Float;
                                        hei16 = relativeTo73.hei;
                                        var1859 = var1887 * 24.0 - relativeTo73.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var e1Cx33: Int;
                                e1Cx33 = e1.cx;
                                var e1Cx34: Float;
                                e1Cx34 = e1.cx;
                                var e1Xr16: Float;
                                e1Xr16 = e1.xr;
                                var var1901: Float;
                                var1901 = (e1Cx34 + e1.xr) * 24.0;
                                var e1Cy31: Int;
                                e1Cy31 = e1.cy;
                                var e1Cy32: Float;
                                e1Cy32 = e1.cy;
                                var e1Yr15: Float;
                                e1Yr15 = e1.yr;
                                var var1907: Float;
                                var1907 = (e1Cy32 + e1.yr) * 24.0;
                                var e1Hei23: Float;
                                e1Hei23 = e1.hei;
                                var var1911: Float;
                                var1911 = var1907 - e1.hei * 0.5;
                                var widPx18: Float;
                                widPx18 = hitArea2.widPx;
                                var var1924: Float;
                                var1924 = hitArea2.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius15: Float;
                                e1Radius15 = e1.radius;
                                var var1926: Float;
                                var1926 = var1924 + e1.radius;
                                var widPx19: Float;
                                widPx19 = hitArea2.widPx;
                                var var1928: Float;
                                var1928 = hitArea2.widPx / 24.0;
                                var e1Radius16: Float;
                                e1Radius16 = e1.radius;
                                var1486 = (var1843 - var1901) * (var1843 - var1901) + (var1859 - var1911) * (var1859 - var1911) <= var1926 * (var1928 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var1939: Float;
                                if (hitArea2.relativeTo == null) {
                                    var1939 = hitArea2.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = hitArea2.relativeTo;
                                    var cx34: Int;
                                    cx34 = relativeTo74.cx;
                                    var cx35: Float;
                                    cx35 = relativeTo74.cx;
                                    var xr18: Float;
                                    xr18 = relativeTo74.xr;
                                    var var1944: Float;
                                    var1944 = cx35 + relativeTo74.xr;
                                    var relativeTo75: Entity;
                                    relativeTo75 = hitArea2.relativeTo;
                                    var1939 = var1944 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var e1Cx35: Int;
                                e1Cx35 = e1.cx;
                                var e1Cx36: Float;
                                e1Cx36 = e1.cx;
                                var e1Xr17: Float;
                                e1Xr17 = e1.xr;
                                var var1958: Float;
                                var1958 = (e1Cx36 + e1.xr) * 24.0;
                                var widPx20: Float;
                                widPx20 = hitArea2.widPx;
                                var var1962: Float;
                                var1962 = var1939 - hitArea2.widPx * 0.5;
                                var e1Radius17: Float;
                                e1Radius17 = e1.radius;
                                var var1997: Bool;
                                if (var1958 >= var1962 - e1.radius * 0.75) {
                                    var var1969: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var1969 = hitArea2.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = hitArea2.relativeTo;
                                        var cx36: Int;
                                        cx36 = relativeTo76.cx;
                                        var cx37: Float;
                                        cx37 = relativeTo76.cx;
                                        var xr19: Float;
                                        xr19 = relativeTo76.xr;
                                        var var1974: Float;
                                        var1974 = cx37 + relativeTo76.xr;
                                        var relativeTo77: Entity;
                                        relativeTo77 = hitArea2.relativeTo;
                                        var1969 = var1974 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var e1Cx37: Int;
                                    e1Cx37 = e1.cx;
                                    var e1Cx38: Float;
                                    e1Cx38 = e1.cx;
                                    var e1Xr18: Float;
                                    e1Xr18 = e1.xr;
                                    var var1986: Float;
                                    var1986 = e1Cx38 + e1.xr;
                                    var widPx21: Float;
                                    widPx21 = hitArea2.widPx;
                                    var var1992: Float;
                                    var1992 = var1969 + hitArea2.widPx * 0.5;
                                    var e1Radius18: Float;
                                    e1Radius18 = e1.radius;
                                    var1997 = var1986 * 24.0 < var1992 + e1.radius * 0.75;
                                } else {
                                    var1997 = false;
                                }
                                var var2055: Bool;
                                if (var1997) {
                                    var var2000: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var2000 = hitArea2.y;
                                    } else {
                                        var relativeTo78: Entity;
                                        relativeTo78 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity;
                                            relativeTo79 = hitArea2.relativeTo;
                                            var cy56: Int;
                                            cy56 = relativeTo79.cy;
                                            var cy57: Float;
                                            cy57 = relativeTo79.cy;
                                            var yr29: Float;
                                            yr29 = relativeTo79.yr;
                                            var var2014: Float;
                                            var2014 = cy57 + relativeTo79.yr;
                                            var relativeTo80: Entity;
                                            relativeTo80 = hitArea2.relativeTo;
                                            var2000 = var2014 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = hitArea2.relativeTo;
                                            var cy58: Int;
                                            cy58 = relativeTo81.cy;
                                            var cy59: Float;
                                            cy59 = relativeTo81.cy;
                                            var yr30: Float;
                                            yr30 = relativeTo81.yr;
                                            var var2028: Float;
                                            var2028 = cy59 + relativeTo81.yr;
                                            var hei17: Float;
                                            hei17 = relativeTo81.hei;
                                            var2000 = var2028 * 24.0 - relativeTo81.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy33: Int;
                                    e1Cy33 = e1.cy;
                                    var e1Cy34: Float;
                                    e1Cy34 = e1.cy;
                                    var e1Yr16: Float;
                                    e1Yr16 = e1.yr;
                                    var var2042: Float;
                                    var2042 = (e1Cy34 + e1.yr) * 24.0;
                                    var e1Hei24: Float;
                                    e1Hei24 = e1.hei;
                                    var var2046: Float;
                                    var2046 = var2042 - e1.hei * 0.5;
                                    var heiPx8: Float;
                                    heiPx8 = hitArea2.heiPx;
                                    var var2050: Float;
                                    var2050 = var2000 - hitArea2.heiPx * 0.5;
                                    var e1Radius19: Float;
                                    e1Radius19 = e1.radius;
                                    var2055 = var2046 >= var2050 - e1.radius * 0.75;
                                } else {
                                    var2055 = false;
                                }
                                if (var2055) {
                                    var var2058: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var2058 = hitArea2.y;
                                    } else {
                                        var relativeTo82: Entity;
                                        relativeTo82 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity;
                                            relativeTo83 = hitArea2.relativeTo;
                                            var cy60: Int;
                                            cy60 = relativeTo83.cy;
                                            var cy61: Float;
                                            cy61 = relativeTo83.cy;
                                            var yr31: Float;
                                            yr31 = relativeTo83.yr;
                                            var var2072: Float;
                                            var2072 = cy61 + relativeTo83.yr;
                                            var relativeTo84: Entity;
                                            relativeTo84 = hitArea2.relativeTo;
                                            var2058 = var2072 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = hitArea2.relativeTo;
                                            var cy62: Int;
                                            cy62 = relativeTo85.cy;
                                            var cy63: Float;
                                            cy63 = relativeTo85.cy;
                                            var yr32: Float;
                                            yr32 = relativeTo85.yr;
                                            var var2086: Float;
                                            var2086 = cy63 + relativeTo85.yr;
                                            var hei18: Float;
                                            hei18 = relativeTo85.hei;
                                            var2058 = var2086 * 24.0 - relativeTo85.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy35: Int;
                                    e1Cy35 = e1.cy;
                                    var e1Cy36: Float;
                                    e1Cy36 = e1.cy;
                                    var e1Yr17: Float;
                                    e1Yr17 = e1.yr;
                                    var var2100: Float;
                                    var2100 = (e1Cy36 + e1.yr) * 24.0;
                                    var e1Hei25: Float;
                                    e1Hei25 = e1.hei;
                                    var var2104: Float;
                                    var2104 = var2100 - e1.hei * 0.5;
                                    var heiPx9: Float;
                                    heiPx9 = hitArea2.heiPx;
                                    var var2108: Float;
                                    var2108 = var2058 + hitArea2.heiPx * 0.5;
                                    var e1Radius20: Float;
                                    e1Radius20 = e1.radius;
                                    var1486 = var2104 < var2108 + e1.radius * 0.75;
                                } else {
                                    var1486 = false;
                                }
                            }
                        }
                    } else {
                        var1486 = false;
                    }
                    if (var1486) {
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var infProps3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                        infProps3 = inf.props;
                        var propsTick: Float;
                        propsTick = cast(inf.props.tick, Float);
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var var2123: Float;
                        var2123 = Math.ffloor(propsTick * this.cd.baseFps * 1000.0);
                        var var2125: Float;
                        var2125 = var2123 / 1000.0;
                        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                        fastCheck4 = cd9.fastCheck;
                        var get5: Dynamic;
                        get5 = cd9.fastCheck.get(-2086666240);
                        var var2129: tool.Cooldown.CdInst;
                        var2129 = get5;
                        if (var2129 == null || !(var2125 < var2129.frames) || !false) {
                            if (var2125 <= 0.0 && var2129 != null) {
                                if (var2129 != null) {
                                    var cdList3: Array<tool.Cooldown.CdInst>;
                                    cdList3 = cast cd9.cdList;
                                    cd9.cdList.remove(var2129);
                                    var2129.frames = 0.0;
                                    cd9.fastCheck.remove(var2129.k);
                                }
                            } else {
                                if (var2129 != null) {
                                    var2129.frames = var2125;
                                } else {
                                    var cdInst2: tool.Cooldown.CdInst;
                                    cdInst2 = new tool.Cooldown.CdInst(-2086666240, var2125);
                                    var fastCheck5: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                                    fastCheck5 = cd9.fastCheck;
                                    cd9.fastCheck.set(-2086666240, cdInst2);
                                    cd9.cdList.push(cdInst2);
                                }
                            }
                        }
                        tool.atk.AttackUtils.hit(atk, e1);
                        if (atk.isSuccess()) {
                            var dir2: Int;
                            dir2 = this.dir;
                            e1.bump(this.dir * 0.05, 0.0, null);
                        }
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(25165824)) {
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
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX = -1.0;
            this.spin += super.get_tmod();
            if (!this.cd._hasSetF(-1937768448, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.tornadoCK(this, super.getOldSkillInfos("spin").radius * 24.0, this.hitArea.heiPx / 24.0 * 24.0, 0.0, 13224393, 15465860);
            }
        } else {
            this.spin = 0.0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.CastleKnight.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.CastleKnight.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var spin2: Float = this.spin;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), spin2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, spin2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("spin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.CastleKnight.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.spin = float;
    }

    public static function __anon_27672(inf: __ClosureCtx_12672, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).cd;
        var var7: Float = cast((switch (inf) { case __ClosureCtx_12672.Ctx(__param, _, _): __param; }).props.duration, Float) + 0.01;
        var7 *= (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).cd.baseFps;
        cd2._setF(25165824, var7, false);
        var get3: tool.Cooldown.CdInst = (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).cd.fastCheck.get(25165824);
        var var51: en.mob.CastleKnight = (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; });
        if (get3 == null) {
            var7 = 0.0;
        } else {
            var7 = get3.frames;
        }
        var7 /= (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).cd.baseFps;
        var51.setAffectS(6, var7);
        var get4: tool.Cooldown.CdInst = (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).cd.fastCheck.get(25165824);
        var var61: en.mob.CastleKnight = (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; });
        if (get4 == null) {
            var7 = 0.0;
        } else {
            var7 = get4.frames;
        }
        var7 /= (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).cd.baseFps;
        var7 += 0.2;
        var61.lockAiS(var7);
        (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).spinning = true;
        (switch (inf) { case __ClosureCtx_12672.Ctx(_, __param, _): __param; }).playReleaseSfx(1.0, (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).isSpinning, false, 0.5, null);
    }
}
