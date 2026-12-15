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
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(25165824);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var atk: tool.atk.AttackData;
        var e: tool.Team.TeamIterator;
        var var111: tool.Team;
        var e1: Entity;
        var detectArea2: tool.Area;
        var var29: Float;
        var relativeTo4: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var127: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var136: Float;
        var e1Radius: Float;
        var var138: Float;
        var widPx2: Float;
        var var149: Float;
        var relativeTo5: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr4: Float;
        var var156: Float;
        var relativeTo6: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var167: Float;
        var e1Radius2: Float;
        var var169: Float;
        var widPx3: Float;
        var var34: Bool;
        var var180: Float;
        var relativeTo7: Entity;
        var relativeTo8: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var196: Float;
        var relativeTo9: Entity;
        var relativeTo10: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var209: Float;
        var hei3: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var220: Float;
        var e1Hei2: Float;
        var var224: Float;
        var e1Hei3: Float;
        var var228: Float;
        var widPx4: Float;
        var var36: Bool;
        var var240: Float;
        var relativeTo11: Entity;
        var relativeTo12: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var256: Float;
        var relativeTo13: Entity;
        var relativeTo14: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var269: Float;
        var hei4: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var280: Float;
        var e1Hei4: Float;
        var var284: Float;
        var e1Hei5: Float;
        var var288: Float;
        var widPx5: Float;
        var var119: Bool;
        var var302: Float;
        var relativeTo15: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr5: Float;
        var var309: Float;
        var relativeTo16: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var320: Float;
        var e1Radius3: Float;
        var var322: Float;
        var widPx6: Float;
        var var328: Float;
        var relativeTo17: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr6: Float;
        var var335: Float;
        var relativeTo18: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var346: Float;
        var e1Radius4: Float;
        var var348: Float;
        var widPx7: Float;
        var var353: Bool;
        var var355: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var371: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var384: Float;
        var hei5: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var395: Float;
        var e1Hei6: Float;
        var var399: Float;
        var e1Hei7: Float;
        var var403: Float;
        var heiPx2: Float;
        var var408: Bool;
        var var410: Float;
        var relativeTo23: Entity;
        var relativeTo24: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var426: Float;
        var relativeTo25: Entity;
        var relativeTo26: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var439: Float;
        var hei6: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var450: Float;
        var e1Hei8: Float;
        var var454: Float;
        var e1Hei9: Float;
        var var458: Float;
        var heiPx3: Float;
        var var28: Float;
        var relativeTo27: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr7: Float;
        var var472: Float;
        var relativeTo28: Entity;
        var var483: Float;
        var relativeTo29: Entity;
        var relativeTo30: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var497: Float;
        var relativeTo31: Entity;
        var relativeTo32: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var511: Float;
        var hei7: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var525: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var531: Float;
        var e1Hei10: Float;
        var var535: Float;
        var widPx8: Float;
        var var548: Float;
        var e1Radius5: Float;
        var var550: Float;
        var widPx9: Float;
        var var552: Float;
        var e1Radius6: Float;
        var var563: Float;
        var relativeTo33: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr8: Float;
        var var568: Float;
        var relativeTo34: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var582: Float;
        var widPx10: Float;
        var var586: Float;
        var e1Radius7: Float;
        var var593: Float;
        var relativeTo35: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr9: Float;
        var var598: Float;
        var relativeTo36: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var610: Float;
        var widPx11: Float;
        var var616: Float;
        var e1Radius8: Float;
        var var621: Bool;
        var var624: Float;
        var relativeTo37: Entity;
        var relativeTo38: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var638: Float;
        var relativeTo39: Entity;
        var relativeTo40: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var652: Float;
        var hei8: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var666: Float;
        var e1Hei11: Float;
        var var670: Float;
        var heiPx4: Float;
        var var674: Float;
        var e1Radius9: Float;
        var var679: Bool;
        var var682: Float;
        var relativeTo41: Entity;
        var relativeTo42: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var696: Float;
        var relativeTo43: Entity;
        var relativeTo44: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var710: Float;
        var hei9: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var724: Float;
        var e1Hei12: Float;
        var var728: Float;
        var heiPx5: Float;
        var var732: Float;
        var e1Radius10: Float;
        var is2: Bool;
        var var759: Bool;
        var var41: LevelMap;
        var e1Cx15: Int;
        var e1Cy15: Int;
        var wid2: Int;
        var e1Cx16: Int;
        var var762: Int;
        var e1Cy16: Int;
        var var772: Bool;
        var cx16: Int;
        var cx17: Float;
        var xr10: Float;
        var var781: Int;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var787: Float;
        var hei10: Float;
        var var794: Int;
        var e1Cx17: Int;
        var e1Cx18: Float;
        var e1Xr8: Float;
        var var803: Int;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr8: Float;
        var var809: Float;
        var e1Hei13: Float;
        var var816: Int;
        var var817: Int;
        var var51: Int;
        var var52: Int;
        var var53: Int;
        var var819: LevelMap;
        var wid3: Int;
        var var838: Bool;
        var wid5: Int;
        var var44: LevelMap;
        var var857: Array<Int>;
        var var858: Int;
        var var860: Int;
        var var862: Int;
        var var59: Bool;
        var var905: LevelMap;
        var var907: Int;
        var wid6: Int;
        var var910: Int;
        var var61: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var62: SpotFlags;
        var var918: Int;
        var var924: LevelMap;
        var wid7: Int;
        var var946: Bool;
        var wid8: Int;
        var var57: LevelMap;
        var var965: Array<Int>;
        var var966: Int;
        var var968: Int;
        var var970: Int;
        var var63: Bool;
        var var1015: LevelMap;
        var var1017: Int;
        var wid9: Int;
        var var1020: Int;
        var var64: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1025: SpotFlags;
        var var1029: Int;
        var var1034: Bool;
        var var1037: Int;
        var var1038: Int;
        var var1040: Int;
        var var1042: Int;
        var var1043: Bool;
        var var1044: Int;
        var var1045: Int;
        var var1046: Int;
        var var1047: Int;
        var var1049: Int;
        var var1053: Int;
        var var68: Int;
        var var69: Int;
        var var1054: Bool;
        var var71: Int;
        var var1057: LevelMap;
        var wid4: Int;
        var var1076: Bool;
        var wid10: Int;
        var var1090: LevelMap;
        var var1096: Array<Int>;
        var var1097: Int;
        var var1099: Int;
        var var1101: Int;
        var var77: Bool;
        var var1144: LevelMap;
        var var1146: Int;
        var wid11: Int;
        var var1149: Int;
        var var79: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1154: SpotFlags;
        var var1158: Int;
        var var1164: Int;
        var var1170: Int;
        var var1173: LevelMap;
        var wid12: Int;
        var var1195: Bool;
        var wid13: Int;
        var var1209: LevelMap;
        var var1215: Array<Int>;
        var var1216: Int;
        var var1218: Int;
        var var1220: Int;
        var var1264: Bool;
        var var1266: LevelMap;
        var var1268: Int;
        var wid14: Int;
        var var1271: Int;
        var var1274: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1277: SpotFlags;
        var var1281: Int;
        var var1287: Int;
        var var1291: Int;
        var var1292: Int;
        var var1293: Int;
        var var1294: Int;
        var var80: ((Int, Int) -> Bool);
        var var1298: Int;
        var var1299: Int;
        var var1301: Int;
        var var1303: Int;
        var var1304: Bool;
        var var1305: Int;
        var var1306: Int;
        var var1307: Int;
        var var1308: Int;
        var var1312: Int;
        var var1316: Int;
        var var1317: Int;
        var var1318: Int;
        var var1319: Bool;
        var var1322: Int;
        var var1324: Bool;
        var var1326: Int;
        var var1332: Int;
        var var1334: Bool;
        var var1336: Int;
        var var1341: Bool;
        var e1Dx: Float;
        var e1Cx19: Int;
        var e1Cx20: Float;
        var e1Xr9: Float;
        var var1349: Float;
        var cx18: Int;
        var cx19: Float;
        var xr11: Float;
        var var1358: Int;
        var e1Cx21: Int;
        var e1Cx22: Float;
        var e1Xr10: Float;
        var var1363: Float;
        var cx20: Int;
        var cx21: Float;
        var xr12: Float;
        var var1368: Float;
        var e1Cy19: Int;
        var e1Cy20: Float;
        var e1Yr9: Float;
        var var1372: Float;
        var e1Hei14: Float;
        var var1375: Float;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var1379: Float;
        var hei11: Float;
        var var1382: Float;
        var var1388: Float;
        var infProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var1393: Float;
        var is3: Bool;
        var e1Cx23: Int;
        var e1Cx24: Float;
        var e1Xr11: Float;
        var var1406: Float;
        var cx22: Int;
        var cx23: Float;
        var xr3: Float;
        var var1410: Float;
        var e1Cy21: Int;
        var e1Cy22: Float;
        var e1Yr10: Float;
        var var1414: Float;
        var e1Hei: Float;
        var var1416: Float;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var1420: Float;
        var hei2: Float;
        var var1422: Float;
        var var1427: Float;
        var infProps2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var1432: Bool;
        var var88: en.Hero;
        var cd4: tool.Cooldown;
        var exists2: Bool;
        var cd5: tool.Cooldown;
        var get2: Dynamic;
        var var89: tool.Cooldown.CdInst;
        var var1441: Float;
        var cd6: tool.Cooldown;
        var var1446: Bool;
        var cd7: tool.Cooldown;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get3: Dynamic;
        var var1451: tool.Cooldown.CdInst;
        var var1452: Float;
        var cd8: tool.Cooldown;
        var var1457: Float;
        var baseFps2: Float;
        var var1462: Float;
        var var1464: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get4: Dynamic;
        var var90: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var hitArea2: tool.Area;
        var var1490: Float;
        var relativeTo45: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1497: Float;
        var relativeTo3: Entity;
        var e1Cx25: Int;
        var e1Cx26: Float;
        var e1Xr12: Float;
        var var1507: Float;
        var e1Radius11: Float;
        var var1509: Float;
        var widPx12: Float;
        var var1521: Float;
        var relativeTo46: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1528: Float;
        var relativeTo47: Entity;
        var e1Cx27: Int;
        var e1Cx28: Float;
        var e1Xr13: Float;
        var var1539: Float;
        var e1Radius12: Float;
        var var1541: Float;
        var widPx13: Float;
        var var1552: Bool;
        var var1554: Float;
        var relativeTo48: Entity;
        var relativeTo49: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var1570: Float;
        var relativeTo50: Entity;
        var relativeTo51: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var1583: Float;
        var hei12: Float;
        var e1Cy23: Int;
        var e1Cy24: Float;
        var e1Yr11: Float;
        var var1594: Float;
        var e1Hei15: Float;
        var var1598: Float;
        var e1Hei16: Float;
        var var1602: Float;
        var widPx14: Float;
        var var1613: Bool;
        var var1615: Float;
        var relativeTo52: Entity;
        var relativeTo53: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var1631: Float;
        var relativeTo54: Entity;
        var relativeTo55: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1644: Float;
        var hei13: Float;
        var e1Cy25: Int;
        var e1Cy26: Float;
        var e1Yr12: Float;
        var var1655: Float;
        var e1Hei17: Float;
        var var1659: Float;
        var e1Hei18: Float;
        var var1663: Float;
        var widPx15: Float;
        var var1486: Bool;
        var var1677: Float;
        var relativeTo56: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1684: Float;
        var relativeTo57: Entity;
        var e1Cx29: Int;
        var e1Cx30: Float;
        var e1Xr14: Float;
        var var1695: Float;
        var e1Radius13: Float;
        var var1697: Float;
        var widPx16: Float;
        var var1703: Float;
        var relativeTo58: Entity;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var1710: Float;
        var relativeTo59: Entity;
        var e1Cx31: Int;
        var e1Cx32: Float;
        var e1Xr15: Float;
        var var1721: Float;
        var e1Radius14: Float;
        var var1723: Float;
        var widPx17: Float;
        var var1728: Bool;
        var var1730: Float;
        var relativeTo60: Entity;
        var relativeTo61: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1746: Float;
        var relativeTo62: Entity;
        var relativeTo63: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1759: Float;
        var hei14: Float;
        var e1Cy27: Int;
        var e1Cy28: Float;
        var e1Yr13: Float;
        var var1770: Float;
        var e1Hei19: Float;
        var var1774: Float;
        var e1Hei20: Float;
        var var1778: Float;
        var heiPx6: Float;
        var var1783: Bool;
        var var1785: Float;
        var relativeTo64: Entity;
        var relativeTo65: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1801: Float;
        var relativeTo66: Entity;
        var relativeTo67: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1814: Float;
        var hei15: Float;
        var e1Cy29: Int;
        var e1Cy30: Float;
        var e1Yr14: Float;
        var var1825: Float;
        var e1Hei21: Float;
        var var1829: Float;
        var e1Hei22: Float;
        var var1833: Float;
        var heiPx7: Float;
        var var1843: Float;
        var relativeTo68: Entity;
        var cx32: Int;
        var cx33: Float;
        var xr17: Float;
        var var1848: Float;
        var relativeTo69: Entity;
        var var1859: Float;
        var relativeTo70: Entity;
        var relativeTo71: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1873: Float;
        var relativeTo72: Entity;
        var relativeTo73: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1887: Float;
        var hei16: Float;
        var e1Cx33: Int;
        var e1Cx34: Float;
        var e1Xr16: Float;
        var var1901: Float;
        var e1Cy31: Int;
        var e1Cy32: Float;
        var e1Yr15: Float;
        var var1907: Float;
        var e1Hei23: Float;
        var var1911: Float;
        var widPx18: Float;
        var var1924: Float;
        var e1Radius15: Float;
        var var1926: Float;
        var widPx19: Float;
        var var1928: Float;
        var e1Radius16: Float;
        var var1939: Float;
        var relativeTo74: Entity;
        var cx34: Int;
        var cx35: Float;
        var xr18: Float;
        var var1944: Float;
        var relativeTo75: Entity;
        var e1Cx35: Int;
        var e1Cx36: Float;
        var e1Xr17: Float;
        var var1958: Float;
        var widPx20: Float;
        var var1962: Float;
        var e1Radius17: Float;
        var var1969: Float;
        var relativeTo76: Entity;
        var cx36: Int;
        var cx37: Float;
        var xr19: Float;
        var var1974: Float;
        var relativeTo77: Entity;
        var e1Cx37: Int;
        var e1Cx38: Float;
        var e1Xr18: Float;
        var var1986: Float;
        var widPx21: Float;
        var var1992: Float;
        var e1Radius18: Float;
        var var1997: Bool;
        var var2000: Float;
        var relativeTo78: Entity;
        var relativeTo79: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var2014: Float;
        var relativeTo80: Entity;
        var relativeTo81: Entity;
        var cy58: Int;
        var cy59: Float;
        var yr30: Float;
        var var2028: Float;
        var hei17: Float;
        var e1Cy33: Int;
        var e1Cy34: Float;
        var e1Yr16: Float;
        var var2042: Float;
        var e1Hei24: Float;
        var var2046: Float;
        var heiPx8: Float;
        var var2050: Float;
        var e1Radius19: Float;
        var var2055: Bool;
        var var2058: Float;
        var relativeTo82: Entity;
        var relativeTo83: Entity;
        var cy60: Int;
        var cy61: Float;
        var yr31: Float;
        var var2072: Float;
        var relativeTo84: Entity;
        var relativeTo85: Entity;
        var cy62: Int;
        var cy63: Float;
        var yr32: Float;
        var var2086: Float;
        var hei18: Float;
        var e1Cy35: Int;
        var e1Cy36: Float;
        var e1Yr17: Float;
        var var2100: Float;
        var e1Hei25: Float;
        var var2104: Float;
        var heiPx9: Float;
        var var2108: Float;
        var e1Radius20: Float;
        var cd9: tool.Cooldown;
        var infProps3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var propsTick: Float;
        var cd10: tool.Cooldown;
        var var2123: Float;
        var var2125: Float;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get5: Dynamic;
        var var2129: tool.Cooldown.CdInst;
        var cdList3: Array<tool.Cooldown.CdInst>;
        var cdInst2: tool.Cooldown.CdInst;
        var fastCheck5: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var dir2: Int;
        super.fixedUpdate();
        if (this.isSpinning() && !super.isUnconscious() && !this._level.game.hasCinematic()) {
            if (this.affects[23].length <= 0 && !this.cd.fastCheck.exists(-2086666240)) {
                inf = super.getOldSkillInfos("spin");
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.hitArea, null);
                }
                atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                atk.addTag(9);
                if (this._team == null) {
                    e = null;
                } else {
                    var111 = this._team;
                    e = var111.opponentsIterator.reset(var111);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    detectArea2 = this.detectArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (detectArea2.isCircle) {
                                if (detectArea2.relativeTo == null) {
                                    var29 = detectArea2.x;
                                } else {
                                    relativeTo4 = detectArea2.relativeTo;
                                    cx2 = relativeTo4.cx;
                                    cx3 = relativeTo4.cx;
                                    xr2 = relativeTo4.xr;
                                    var127 = (cx3 + relativeTo4.xr) * 24.0;
                                    relativeTo2 = detectArea2.relativeTo;
                                    var29 = var127 + detectArea2.x * detectArea2.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var136 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var138 = var136 - e1.radius;
                                widPx2 = detectArea2.widPx;
                                if (var29 >= var138 - detectArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (detectArea2.relativeTo == null) {
                                        var149 = detectArea2.x;
                                    } else {
                                        relativeTo5 = detectArea2.relativeTo;
                                        cx4 = relativeTo5.cx;
                                        cx5 = relativeTo5.cx;
                                        xr4 = relativeTo5.xr;
                                        var156 = (cx5 + relativeTo5.xr) * 24.0;
                                        relativeTo6 = detectArea2.relativeTo;
                                        var149 = var156 + detectArea2.x * detectArea2.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var167 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var169 = var167 + e1.radius;
                                    widPx3 = detectArea2.widPx;
                                    var34 = var149 < var169 + detectArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var34 = false;
                                }
                                if (var34) {
                                    if (detectArea2.relativeTo == null) {
                                        var180 = detectArea2.y;
                                    } else {
                                        relativeTo7 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo8 = detectArea2.relativeTo;
                                            cy2 = relativeTo8.cy;
                                            cy3 = relativeTo8.cy;
                                            yr2 = relativeTo8.yr;
                                            var196 = (cy3 + relativeTo8.yr) * 24.0;
                                            relativeTo9 = detectArea2.relativeTo;
                                            var180 = var196 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            relativeTo10 = detectArea2.relativeTo;
                                            cy4 = relativeTo10.cy;
                                            cy5 = relativeTo10.cy;
                                            yr3 = relativeTo10.yr;
                                            var209 = (cy5 + relativeTo10.yr) * 24.0;
                                            hei3 = relativeTo10.hei;
                                            var180 = var209 - relativeTo10.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var220 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei2 = e1.hei;
                                    var224 = var220 - e1.hei * 0.5;
                                    e1Hei3 = e1.hei;
                                    var228 = var224 - e1.hei * 0.5;
                                    widPx4 = detectArea2.widPx;
                                    var36 = var180 >= var228 - detectArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                if (var36) {
                                    if (detectArea2.relativeTo == null) {
                                        var240 = detectArea2.y;
                                    } else {
                                        relativeTo11 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo12 = detectArea2.relativeTo;
                                            cy6 = relativeTo12.cy;
                                            cy7 = relativeTo12.cy;
                                            yr4 = relativeTo12.yr;
                                            var256 = (cy7 + relativeTo12.yr) * 24.0;
                                            relativeTo13 = detectArea2.relativeTo;
                                            var240 = var256 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            relativeTo14 = detectArea2.relativeTo;
                                            cy8 = relativeTo14.cy;
                                            cy9 = relativeTo14.cy;
                                            yr5 = relativeTo14.yr;
                                            var269 = (cy9 + relativeTo14.yr) * 24.0;
                                            hei4 = relativeTo14.hei;
                                            var240 = var269 - relativeTo14.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var280 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei4 = e1.hei;
                                    var284 = var280 - e1.hei * 0.5;
                                    e1Hei5 = e1.hei;
                                    var288 = var284 + e1.hei * 0.5;
                                    widPx5 = detectArea2.widPx;
                                    var119 = var240 < var288 + detectArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var119 = false;
                                }
                            } else {
                                if (detectArea2.relativeTo == null) {
                                    var302 = detectArea2.x;
                                } else {
                                    relativeTo15 = detectArea2.relativeTo;
                                    cx6 = relativeTo15.cx;
                                    cx7 = relativeTo15.cx;
                                    xr5 = relativeTo15.xr;
                                    var309 = (cx7 + relativeTo15.xr) * 24.0;
                                    relativeTo16 = detectArea2.relativeTo;
                                    var302 = var309 + detectArea2.x * detectArea2.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var320 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var322 = var320 - e1.radius;
                                widPx6 = detectArea2.widPx;
                                if (var302 >= var322 - detectArea2.widPx * 0.5) {
                                    if (detectArea2.relativeTo == null) {
                                        var328 = detectArea2.x;
                                    } else {
                                        relativeTo17 = detectArea2.relativeTo;
                                        cx8 = relativeTo17.cx;
                                        cx9 = relativeTo17.cx;
                                        xr6 = relativeTo17.xr;
                                        var335 = (cx9 + relativeTo17.xr) * 24.0;
                                        relativeTo18 = detectArea2.relativeTo;
                                        var328 = var335 + detectArea2.x * detectArea2.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var346 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var348 = var346 + e1.radius;
                                    widPx7 = detectArea2.widPx;
                                    var353 = var328 < var348 + detectArea2.widPx * 0.5;
                                } else {
                                    var353 = false;
                                }
                                if (var353) {
                                    if (detectArea2.relativeTo == null) {
                                        var355 = detectArea2.y;
                                    } else {
                                        relativeTo19 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo20 = detectArea2.relativeTo;
                                            cy10 = relativeTo20.cy;
                                            cy11 = relativeTo20.cy;
                                            yr6 = relativeTo20.yr;
                                            var371 = (cy11 + relativeTo20.yr) * 24.0;
                                            relativeTo21 = detectArea2.relativeTo;
                                            var355 = var371 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            relativeTo22 = detectArea2.relativeTo;
                                            cy12 = relativeTo22.cy;
                                            cy13 = relativeTo22.cy;
                                            yr7 = relativeTo22.yr;
                                            var384 = (cy13 + relativeTo22.yr) * 24.0;
                                            hei5 = relativeTo22.hei;
                                            var355 = var384 - relativeTo22.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var395 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei6 = e1.hei;
                                    var399 = var395 - e1.hei * 0.5;
                                    e1Hei7 = e1.hei;
                                    var403 = var399 - e1.hei * 0.5;
                                    heiPx2 = detectArea2.heiPx;
                                    var408 = var355 >= var403 - detectArea2.heiPx * 0.5;
                                } else {
                                    var408 = false;
                                }
                                if (var408) {
                                    if (detectArea2.relativeTo == null) {
                                        var410 = detectArea2.y;
                                    } else {
                                        relativeTo23 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo24 = detectArea2.relativeTo;
                                            cy14 = relativeTo24.cy;
                                            cy15 = relativeTo24.cy;
                                            yr8 = relativeTo24.yr;
                                            var426 = (cy15 + relativeTo24.yr) * 24.0;
                                            relativeTo25 = detectArea2.relativeTo;
                                            var410 = var426 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            relativeTo26 = detectArea2.relativeTo;
                                            cy16 = relativeTo26.cy;
                                            cy17 = relativeTo26.cy;
                                            yr9 = relativeTo26.yr;
                                            var439 = (cy17 + relativeTo26.yr) * 24.0;
                                            hei6 = relativeTo26.hei;
                                            var410 = var439 - relativeTo26.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var450 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei8 = e1.hei;
                                    var454 = var450 - e1.hei * 0.5;
                                    e1Hei9 = e1.hei;
                                    var458 = var454 + e1.hei * 0.5;
                                    heiPx3 = detectArea2.heiPx;
                                    var119 = var410 < var458 + detectArea2.heiPx * 0.5;
                                } else {
                                    var119 = false;
                                }
                            }
                        } else {
                            if (detectArea2.isCircle) {
                                if (detectArea2.relativeTo == null) {
                                    var28 = detectArea2.x;
                                } else {
                                    relativeTo27 = detectArea2.relativeTo;
                                    cx10 = relativeTo27.cx;
                                    cx11 = relativeTo27.cx;
                                    xr7 = relativeTo27.xr;
                                    var472 = cx11 + relativeTo27.xr;
                                    relativeTo28 = detectArea2.relativeTo;
                                    var28 = var472 * 24.0 + detectArea2.x * detectArea2.relativeTo.dir;
                                }
                                if (detectArea2.relativeTo == null) {
                                    var483 = detectArea2.y;
                                } else {
                                    relativeTo29 = detectArea2.relativeTo;
                                    if (detectArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo30 = detectArea2.relativeTo;
                                        cy18 = relativeTo30.cy;
                                        cy19 = relativeTo30.cy;
                                        yr10 = relativeTo30.yr;
                                        var497 = cy19 + relativeTo30.yr;
                                        relativeTo31 = detectArea2.relativeTo;
                                        var483 = var497 * 24.0 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                    } else {
                                        relativeTo32 = detectArea2.relativeTo;
                                        cy20 = relativeTo32.cy;
                                        cy21 = relativeTo32.cy;
                                        yr11 = relativeTo32.yr;
                                        var511 = cy21 + relativeTo32.yr;
                                        hei7 = relativeTo32.hei;
                                        var483 = var511 * 24.0 - relativeTo32.hei * 0.5 + detectArea2.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var525 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var531 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei10 = e1.hei;
                                var535 = var531 - e1.hei * 0.5;
                                widPx8 = detectArea2.widPx;
                                var548 = detectArea2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var550 = var548 + e1.radius;
                                widPx9 = detectArea2.widPx;
                                var552 = detectArea2.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                var119 = (var28 - var525) * (var28 - var525) + (var483 - var535) * (var483 - var535) <= var550 * (var552 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (detectArea2.relativeTo == null) {
                                    var563 = detectArea2.x;
                                } else {
                                    relativeTo33 = detectArea2.relativeTo;
                                    cx12 = relativeTo33.cx;
                                    cx13 = relativeTo33.cx;
                                    xr8 = relativeTo33.xr;
                                    var568 = cx13 + relativeTo33.xr;
                                    relativeTo34 = detectArea2.relativeTo;
                                    var563 = var568 * 24.0 + detectArea2.x * detectArea2.relativeTo.dir;
                                }
                                e1Cx11 = e1.cx;
                                e1Cx12 = e1.cx;
                                e1Xr6 = e1.xr;
                                var582 = (e1Cx12 + e1.xr) * 24.0;
                                widPx10 = detectArea2.widPx;
                                var586 = var563 - detectArea2.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var582 >= var586 - e1.radius * 0.75) {
                                    if (detectArea2.relativeTo == null) {
                                        var593 = detectArea2.x;
                                    } else {
                                        relativeTo35 = detectArea2.relativeTo;
                                        cx14 = relativeTo35.cx;
                                        cx15 = relativeTo35.cx;
                                        xr9 = relativeTo35.xr;
                                        var598 = cx15 + relativeTo35.xr;
                                        relativeTo36 = detectArea2.relativeTo;
                                        var593 = var598 * 24.0 + detectArea2.x * detectArea2.relativeTo.dir;
                                    }
                                    e1Cx13 = e1.cx;
                                    e1Cx14 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var610 = e1Cx14 + e1.xr;
                                    widPx11 = detectArea2.widPx;
                                    var616 = var593 + detectArea2.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var621 = var610 * 24.0 < var616 + e1.radius * 0.75;
                                } else {
                                    var621 = false;
                                }
                                if (var621) {
                                    if (detectArea2.relativeTo == null) {
                                        var624 = detectArea2.y;
                                    } else {
                                        relativeTo37 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo38 = detectArea2.relativeTo;
                                            cy22 = relativeTo38.cy;
                                            cy23 = relativeTo38.cy;
                                            yr12 = relativeTo38.yr;
                                            var638 = cy23 + relativeTo38.yr;
                                            relativeTo39 = detectArea2.relativeTo;
                                            var624 = var638 * 24.0 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            relativeTo40 = detectArea2.relativeTo;
                                            cy24 = relativeTo40.cy;
                                            cy25 = relativeTo40.cy;
                                            yr13 = relativeTo40.yr;
                                            var652 = cy25 + relativeTo40.yr;
                                            hei8 = relativeTo40.hei;
                                            var624 = var652 * 24.0 - relativeTo40.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var666 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var670 = var666 - e1.hei * 0.5;
                                    heiPx4 = detectArea2.heiPx;
                                    var674 = var624 - detectArea2.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var679 = var670 >= var674 - e1.radius * 0.75;
                                } else {
                                    var679 = false;
                                }
                                if (var679) {
                                    if (detectArea2.relativeTo == null) {
                                        var682 = detectArea2.y;
                                    } else {
                                        relativeTo41 = detectArea2.relativeTo;
                                        if (detectArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo42 = detectArea2.relativeTo;
                                            cy26 = relativeTo42.cy;
                                            cy27 = relativeTo42.cy;
                                            yr14 = relativeTo42.yr;
                                            var696 = cy27 + relativeTo42.yr;
                                            relativeTo43 = detectArea2.relativeTo;
                                            var682 = var696 * 24.0 - detectArea2.relativeTo.hei * 0.5 + detectArea2.y;
                                        } else {
                                            relativeTo44 = detectArea2.relativeTo;
                                            cy28 = relativeTo44.cy;
                                            cy29 = relativeTo44.cy;
                                            yr15 = relativeTo44.yr;
                                            var710 = cy29 + relativeTo44.yr;
                                            hei9 = relativeTo44.hei;
                                            var682 = var710 * 24.0 - relativeTo44.hei * 0.5 + detectArea2.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var724 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei12 = e1.hei;
                                    var728 = var724 - e1.hei * 0.5;
                                    heiPx5 = detectArea2.heiPx;
                                    var732 = var682 + detectArea2.heiPx * 0.5;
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
                    if (var119) {
                        is2 = Std.is(e1, en.inter.Door);
                        if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                            var759 = false;
                        } else {
                            if (this._level == null) {
                                var41 = null;
                            } else {
                                var41 = this._level.map;
                            }
                            e1Cx15 = e1.cx;
                            e1Cy15 = e1.cy;
                            if (e1Cx15 >= 0 && e1Cx15 < var41.wid && e1Cy15 >= 0 && e1Cy15 < var41.hei) {
                                wid2 = var41.wid;
                                var759 = var41.collisions[e1Cx15 + e1Cy15 * var41.wid] & 1 != 0;
                            } else {
                                var759 = true;
                            }
                        }
                        if (var759) {
                            e1Cx16 = e1.cx;
                            var762 = e1.cx - 1;
                            e1Cy16 = e1.cy;
                            var772 = super.sightCheckCase(var762, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                        } else {
                            cx16 = this.cx;
                            cx17 = this.cx;
                            xr10 = this.xr;
                            var781 = Std.int((cx17 + this.xr) * 24.0 / 24.0);
                            cy30 = this.cy;
                            cy31 = this.cy;
                            yr16 = this.yr;
                            var787 = (cy31 + this.yr) * 24.0;
                            hei10 = this.hei;
                            var794 = Std.int((var787 - this.hei * 0.5) / 24.0);
                            e1Cx17 = e1.cx;
                            e1Cx18 = e1.cx;
                            e1Xr8 = e1.xr;
                            var803 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                            e1Cy17 = e1.cy;
                            e1Cy18 = e1.cy;
                            e1Yr8 = e1.yr;
                            var809 = (e1Cy18 + e1.yr) * 24.0;
                            e1Hei13 = e1.hei;
                            var816 = Std.int((var809 - e1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var817 = var781;
                                var51 = var794;
                                var52 = var803;
                                var53 = var816;
                                if (this._level == null) {
                                    var819 = null;
                                } else {
                                    var819 = this._level.map;
                                }
                                if (var781 >= 0 && var781 < var819.wid && var794 >= 0 && var794 < var819.hei) {
                                    if (var781 >= 0 && var781 < var819.wid && var794 >= 0 && var794 < var819.hei) {
                                        wid3 = var819.wid;
                                        var838 = var819.collisions[var781 + var794 * var819.wid] & 1 != 0;
                                    } else {
                                        var838 = true;
                                    }
                                    if (var838) {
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
                                if (!var59) {
                                    if (this._level == null) {
                                        var905 = null;
                                    } else {
                                        var905 = this._level.map;
                                    }
                                    var907 = cast(null, Int);
                                    wid6 = var905.wid;
                                    var910 = var781 + var794 * var905.wid;
                                    if (var910 >= var905.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        fastSpots2 = cast var905.fastSpots;
                                        var62 = var905.fastSpots[var910];
                                        if (var62 != null) {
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
                                if (var61) {
                                    if (this._level == null) {
                                        var924 = null;
                                    } else {
                                        var924 = this._level.map;
                                    }
                                    if (var803 >= 0 && var803 < var924.wid && var816 >= 0 && var816 < var924.hei) {
                                        if (var803 >= 0 && var803 < var924.wid && var816 >= 0 && var816 < var924.hei) {
                                            wid7 = var924.wid;
                                            var946 = var924.collisions[var803 + var816 * var924.wid] & 1 != 0;
                                        } else {
                                            var946 = true;
                                        }
                                        if (var946) {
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
                                    if (!var63) {
                                        if (this._level == null) {
                                            var1015 = null;
                                        } else {
                                            var1015 = this._level.map;
                                        }
                                        var1017 = cast(null, Int);
                                        wid9 = var1015.wid;
                                        var1020 = var803 + var816 * var1015.wid;
                                        if (var1020 >= var1015.fastSpots.length) {
                                            var64 = false;
                                        } else {
                                            fastSpots3 = cast var1015.fastSpots;
                                            var1025 = var1015.fastSpots[var1020];
                                            if (var1025 != null) {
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
                                    var1037 = var816 - var794;
                                    var1038 = var803 - var781;
                                    var1040 = (var1037 < 0 ? -var1037 : var1037);
                                    var1042 = (var1038 < 0 ? -var1038 : var1038);
                                    var1043 = var1040 > var1042;
                                    if (var1040 > var1042) {
                                        var817 = var794;
                                        var51 = var781;
                                        var52 = var816;
                                        var53 = var803;
                                    }
                                    if (var52 < var817) {
                                        var1044 = var817;
                                        var817 = var52;
                                        var52 = var1044;
                                        var1045 = var51;
                                        var51 = var53;
                                        var53 = var1045;
                                    }
                                    var1046 = var52 - var817;
                                    var1047 = var53 - var51;
                                    var1049 = Math.floor((var53 - var51 < 0 ? -var1047 : var1047));
                                    var1053 = Math.floor(var1046 / 2.0);
                                    var68 = var51;
                                    var69 = (var51 < var53 ? 1 : -1);
                                    var1054 = true;
                                    if (var1043) {
                                        var71 = var52 + 1;
                                        for (var1055 in var817...var71) {
                                            if (this._level == null) {
                                                var1057 = null;
                                            } else {
                                                var1057 = this._level.map;
                                            }
                                            if (var68 >= 0 && var68 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) {
                                                if (var68 >= 0 && var68 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) {
                                                    wid4 = var1057.wid;
                                                    var1076 = var1057.collisions[var68 + var1055 * var1057.wid] & 1 != 0;
                                                } else {
                                                    var1076 = true;
                                                }
                                                if (var1076) {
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
                                            if (!var77) {
                                                if (this._level == null) {
                                                    var1144 = null;
                                                } else {
                                                    var1144 = this._level.map;
                                                }
                                                var1146 = cast(null, Int);
                                                wid11 = var1144.wid;
                                                var1149 = var68 + var1055 * var1144.wid;
                                                if (var1149 >= var1144.fastSpots.length) {
                                                    var79 = false;
                                                } else {
                                                    fastSpots4 = cast var1144.fastSpots;
                                                    var1154 = var1144.fastSpots[var1149];
                                                    if (var1154 != null) {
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
                                            var1164 = var1053 - var1049;
                                            var1053 = var1164;
                                            if (var1164 < 0) {
                                                var68 += var69;
                                                var1053 += var1046;
                                            }
                                        }
                                    } else {
                                        var1170 = var52 + 1;
                                        for (var1171 in var817...var1170) {
                                            if (this._level == null) {
                                                var1173 = null;
                                            } else {
                                                var1173 = this._level.map;
                                            }
                                            if (var1171 >= 0 && var1171 < var1173.wid && var68 >= 0 && var68 < var1173.hei) {
                                                if (var1171 >= 0 && var1171 < var1173.wid && var68 >= 0 && var68 < var1173.hei) {
                                                    wid12 = var1173.wid;
                                                    var1195 = var1173.collisions[var1171 + var68 * var1173.wid] & 1 != 0;
                                                } else {
                                                    var1195 = true;
                                                }
                                                if (var1195) {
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
                                            if (!var1264) {
                                                if (this._level == null) {
                                                    var1266 = null;
                                                } else {
                                                    var1266 = this._level.map;
                                                }
                                                var1268 = cast(null, Int);
                                                wid14 = var1266.wid;
                                                var1271 = var1171 + var68 * var1266.wid;
                                                if (var1271 >= var1266.fastSpots.length) {
                                                    var1274 = false;
                                                } else {
                                                    fastSpots5 = cast var1266.fastSpots;
                                                    var1277 = var1266.fastSpots[var1271];
                                                    if (var1277 != null) {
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
                                var1291 = var781;
                                var1292 = var794;
                                var1293 = var803;
                                var1294 = var816;
                                if (false) {
                                    var80 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var80 = this.isPositionEmpty;
                                }
                                if (var80(var781, var794) && var80(var803, var816)) {
                                    var1298 = var816 - var794;
                                    var1299 = var803 - var781;
                                    var1301 = (var1298 < 0 ? -var1298 : var1298);
                                    var1303 = (var1299 < 0 ? -var1299 : var1299);
                                    var1304 = var1301 > var1303;
                                    if (var1301 > var1303) {
                                        var1291 = var794;
                                        var1292 = var781;
                                        var1293 = var816;
                                        var1294 = var803;
                                    }
                                    if (var1293 < var1291) {
                                        var1305 = var1291;
                                        var1291 = var1293;
                                        var1293 = var1305;
                                        var1306 = var1292;
                                        var1292 = var1294;
                                        var1294 = var1306;
                                    }
                                    var1307 = var1293 - var1291;
                                    var1308 = var1294 - var1292;
                                    var1312 = Math.floor((var1294 - var1292 < 0 ? -var1308 : var1308));
                                    var1316 = Math.floor(var1307 / 2.0);
                                    var1317 = var1292;
                                    var1318 = (var1292 < var1294 ? 1 : -1);
                                    var1319 = true;
                                    if (var1304) {
                                        var1322 = var1293 + 1;
                                        for (var1323 in var1291...var1322) {
                                            var1324 = var80(var1317, var1323);
                                            if (!var1324) {
                                                var1319 = false;
                                                break;
                                            }
                                            var1326 = var1316 - var1312;
                                            var1316 = var1326;
                                            if (var1326 < 0) {
                                                var1317 += var1318;
                                                var1316 += var1307;
                                            }
                                        }
                                    } else {
                                        var1332 = var1293 + 1;
                                        for (var1333 in var1291...var1332) {
                                            var1334 = var80(var1333, var1317);
                                            if (!var1334) {
                                                var1319 = false;
                                                break;
                                            }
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
                    e1Dx = e1.dx;
                    e1Cx19 = e1.cx;
                    e1Cx20 = e1.cx;
                    e1Xr9 = e1.xr;
                    var1349 = e1Cx20 + e1.xr;
                    cx18 = this.cx;
                    cx19 = this.cx;
                    xr11 = this.xr;
                    var1358 = ((cx19 + this.xr) * 24.0 < var1349 * 24.0 ? -1 : 1);
                    e1Cx21 = e1.cx;
                    e1Cx22 = e1.cx;
                    e1Xr10 = e1.xr;
                    var1363 = e1Cx22 + e1.xr;
                    cx20 = this.cx;
                    cx21 = this.cx;
                    xr12 = this.xr;
                    var1368 = var1363 - (cx21 + this.xr);
                    e1Cy19 = e1.cy;
                    e1Cy20 = e1.cy;
                    e1Yr9 = e1.yr;
                    var1372 = e1Cy20 + e1.yr;
                    e1Hei14 = e1.hei;
                    var1375 = var1372 - 0.020833333333333332 * e1.hei;
                    cy32 = this.cy;
                    cy33 = this.cy;
                    yr17 = this.yr;
                    var1379 = cy33 + this.yr;
                    hei11 = this.hei;
                    var1382 = var1379 - 0.020833333333333332 * this.hei;
                    var1388 = Math.sqrt(var1368 * var1368 + (var1375 - var1382) * (var1375 - var1382));
                    infProps = inf.props;
                    var1393 = 1.0 - var1388 / cast(inf.props.range, Int);
                    e1.dx = e1Dx + 0.3 * var1358 * (var1393 < 0.0 ? 0.0 : var1393);
                    is3 = Std.is(e1, en.Hero);
                    if (is3) {
                        e1Cx23 = e1.cx;
                        e1Cx24 = e1.cx;
                        e1Xr11 = e1.xr;
                        var1406 = e1Cx24 + e1.xr;
                        cx22 = this.cx;
                        cx23 = this.cx;
                        xr3 = this.xr;
                        var1410 = var1406 - (cx23 + this.xr);
                        e1Cy21 = e1.cy;
                        e1Cy22 = e1.cy;
                        e1Yr10 = e1.yr;
                        var1414 = e1Cy22 + e1.yr;
                        e1Hei = e1.hei;
                        var1416 = var1414 - 0.020833333333333332 * e1.hei;
                        cy34 = this.cy;
                        cy35 = this.cy;
                        yr18 = this.yr;
                        var1420 = cy35 + this.yr;
                        hei2 = this.hei;
                        var1422 = var1420 - 0.020833333333333332 * this.hei;
                        var1427 = Math.sqrt(var1410 * var1410 + (var1416 - var1422) * (var1416 - var1422));
                        infProps2 = inf.props;
                        var1432 = var1427 <= cast(inf.props.range, Int);
                    } else {
                        var1432 = false;
                    }
                    if (var1432) {
                        var88 = (cast e1 : en.Hero);
                        cd4 = var88.cd;
                        exists2 = var88.cd.fastCheck.exists(-1830813696);
                        if (exists2) {
                            cd5 = var88.cd;
                            get2 = var88.cd.fastCheck.get(-1830813696);
                            var89 = get2;
                            if (var89 == null) {
                                var1441 = 0.0;
                            } else {
                                var1441 = var89.frames;
                            }
                            cd6 = var88.cd;
                            var1446 = var1441 / var88.cd.baseFps <= 0.1;
                        } else {
                            var1446 = true;
                        }
                        if (!var1446) {
                            cd7 = var88.cd;
                            cd2 = var88.cd;
                            cd3 = var88.cd;
                            get3 = var88.cd.fastCheck.get(-1830813696);
                            var1451 = get3;
                            if (var1451 == null) {
                                var1452 = 0.0;
                            } else {
                                var1452 = var1451.frames;
                            }
                            cd8 = var88.cd;
                            var1457 = var1452 / var88.cd.baseFps - 0.1;
                            baseFps2 = cd2.baseFps;
                            var1462 = Math.ffloor(var1457 * cd2.baseFps * 1000.0);
                            var1464 = var1462 / 1000.0;
                            fastCheck2 = cd7.fastCheck;
                            get4 = cd7.fastCheck.get(-1830813696);
                            var90 = get4;
                            if (var90 == null || !(var1464 < var90.frames) || !false) {
                                if (var1464 <= 0.0 && var90 != null) {
                                    if (var90 != null) {
                                        cdList2 = cast cd7.cdList;
                                        cd7.cdList.remove(var90);
                                        var90.frames = 0.0;
                                        cd7.fastCheck.remove(var90.k);
                                    }
                                } else {
                                    if (var90 != null) {
                                        var90.frames = var1464;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(-1830813696, var1464);
                                        fastCheck3 = cd7.fastCheck;
                                        cd7.fastCheck.set(-1830813696, cdInst);
                                        cd7.cdList.push(cdInst);
                                    }
                                }
                            }
                        }
                    }
                    hitArea2 = this.hitArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea2.isCircle) {
                                if (hitArea2.relativeTo == null) {
                                    var1490 = hitArea2.x;
                                } else {
                                    relativeTo45 = hitArea2.relativeTo;
                                    cx24 = relativeTo45.cx;
                                    cx25 = relativeTo45.cx;
                                    xr13 = relativeTo45.xr;
                                    var1497 = (cx25 + relativeTo45.xr) * 24.0;
                                    relativeTo3 = hitArea2.relativeTo;
                                    var1490 = var1497 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx25 = e1.cx;
                                e1Cx26 = e1.cx;
                                e1Xr12 = e1.xr;
                                var1507 = (e1Cx26 + e1.xr) * 24.0;
                                e1Radius11 = e1.radius;
                                var1509 = var1507 - e1.radius;
                                widPx12 = hitArea2.widPx;
                                if (var1490 >= var1509 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (hitArea2.relativeTo == null) {
                                        var1521 = hitArea2.x;
                                    } else {
                                        relativeTo46 = hitArea2.relativeTo;
                                        cx26 = relativeTo46.cx;
                                        cx27 = relativeTo46.cx;
                                        xr14 = relativeTo46.xr;
                                        var1528 = (cx27 + relativeTo46.xr) * 24.0;
                                        relativeTo47 = hitArea2.relativeTo;
                                        var1521 = var1528 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx27 = e1.cx;
                                    e1Cx28 = e1.cx;
                                    e1Xr13 = e1.xr;
                                    var1539 = (e1Cx28 + e1.xr) * 24.0;
                                    e1Radius12 = e1.radius;
                                    var1541 = var1539 + e1.radius;
                                    widPx13 = hitArea2.widPx;
                                    var1552 = var1521 < var1541 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1552 = false;
                                }
                                if (var1552) {
                                    if (hitArea2.relativeTo == null) {
                                        var1554 = hitArea2.y;
                                    } else {
                                        relativeTo48 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo49 = hitArea2.relativeTo;
                                            cy36 = relativeTo49.cy;
                                            cy37 = relativeTo49.cy;
                                            yr19 = relativeTo49.yr;
                                            var1570 = (cy37 + relativeTo49.yr) * 24.0;
                                            relativeTo50 = hitArea2.relativeTo;
                                            var1554 = var1570 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo51 = hitArea2.relativeTo;
                                            cy38 = relativeTo51.cy;
                                            cy39 = relativeTo51.cy;
                                            yr20 = relativeTo51.yr;
                                            var1583 = (cy39 + relativeTo51.yr) * 24.0;
                                            hei12 = relativeTo51.hei;
                                            var1554 = var1583 - relativeTo51.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy23 = e1.cy;
                                    e1Cy24 = e1.cy;
                                    e1Yr11 = e1.yr;
                                    var1594 = (e1Cy24 + e1.yr) * 24.0;
                                    e1Hei15 = e1.hei;
                                    var1598 = var1594 - e1.hei * 0.5;
                                    e1Hei16 = e1.hei;
                                    var1602 = var1598 - e1.hei * 0.5;
                                    widPx14 = hitArea2.widPx;
                                    var1613 = var1554 >= var1602 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1613 = false;
                                }
                                if (var1613) {
                                    if (hitArea2.relativeTo == null) {
                                        var1615 = hitArea2.y;
                                    } else {
                                        relativeTo52 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo53 = hitArea2.relativeTo;
                                            cy40 = relativeTo53.cy;
                                            cy41 = relativeTo53.cy;
                                            yr21 = relativeTo53.yr;
                                            var1631 = (cy41 + relativeTo53.yr) * 24.0;
                                            relativeTo54 = hitArea2.relativeTo;
                                            var1615 = var1631 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo55 = hitArea2.relativeTo;
                                            cy42 = relativeTo55.cy;
                                            cy43 = relativeTo55.cy;
                                            yr22 = relativeTo55.yr;
                                            var1644 = (cy43 + relativeTo55.yr) * 24.0;
                                            hei13 = relativeTo55.hei;
                                            var1615 = var1644 - relativeTo55.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy25 = e1.cy;
                                    e1Cy26 = e1.cy;
                                    e1Yr12 = e1.yr;
                                    var1655 = (e1Cy26 + e1.yr) * 24.0;
                                    e1Hei17 = e1.hei;
                                    var1659 = var1655 - e1.hei * 0.5;
                                    e1Hei18 = e1.hei;
                                    var1663 = var1659 + e1.hei * 0.5;
                                    widPx15 = hitArea2.widPx;
                                    var1486 = var1615 < var1663 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1486 = false;
                                }
                            } else {
                                if (hitArea2.relativeTo == null) {
                                    var1677 = hitArea2.x;
                                } else {
                                    relativeTo56 = hitArea2.relativeTo;
                                    cx28 = relativeTo56.cx;
                                    cx29 = relativeTo56.cx;
                                    xr15 = relativeTo56.xr;
                                    var1684 = (cx29 + relativeTo56.xr) * 24.0;
                                    relativeTo57 = hitArea2.relativeTo;
                                    var1677 = var1684 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx29 = e1.cx;
                                e1Cx30 = e1.cx;
                                e1Xr14 = e1.xr;
                                var1695 = (e1Cx30 + e1.xr) * 24.0;
                                e1Radius13 = e1.radius;
                                var1697 = var1695 - e1.radius;
                                widPx16 = hitArea2.widPx;
                                if (var1677 >= var1697 - hitArea2.widPx * 0.5) {
                                    if (hitArea2.relativeTo == null) {
                                        var1703 = hitArea2.x;
                                    } else {
                                        relativeTo58 = hitArea2.relativeTo;
                                        cx30 = relativeTo58.cx;
                                        cx31 = relativeTo58.cx;
                                        xr16 = relativeTo58.xr;
                                        var1710 = (cx31 + relativeTo58.xr) * 24.0;
                                        relativeTo59 = hitArea2.relativeTo;
                                        var1703 = var1710 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx31 = e1.cx;
                                    e1Cx32 = e1.cx;
                                    e1Xr15 = e1.xr;
                                    var1721 = (e1Cx32 + e1.xr) * 24.0;
                                    e1Radius14 = e1.radius;
                                    var1723 = var1721 + e1.radius;
                                    widPx17 = hitArea2.widPx;
                                    var1728 = var1703 < var1723 + hitArea2.widPx * 0.5;
                                } else {
                                    var1728 = false;
                                }
                                if (var1728) {
                                    if (hitArea2.relativeTo == null) {
                                        var1730 = hitArea2.y;
                                    } else {
                                        relativeTo60 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo61 = hitArea2.relativeTo;
                                            cy44 = relativeTo61.cy;
                                            cy45 = relativeTo61.cy;
                                            yr23 = relativeTo61.yr;
                                            var1746 = (cy45 + relativeTo61.yr) * 24.0;
                                            relativeTo62 = hitArea2.relativeTo;
                                            var1730 = var1746 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo63 = hitArea2.relativeTo;
                                            cy46 = relativeTo63.cy;
                                            cy47 = relativeTo63.cy;
                                            yr24 = relativeTo63.yr;
                                            var1759 = (cy47 + relativeTo63.yr) * 24.0;
                                            hei14 = relativeTo63.hei;
                                            var1730 = var1759 - relativeTo63.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy27 = e1.cy;
                                    e1Cy28 = e1.cy;
                                    e1Yr13 = e1.yr;
                                    var1770 = (e1Cy28 + e1.yr) * 24.0;
                                    e1Hei19 = e1.hei;
                                    var1774 = var1770 - e1.hei * 0.5;
                                    e1Hei20 = e1.hei;
                                    var1778 = var1774 - e1.hei * 0.5;
                                    heiPx6 = hitArea2.heiPx;
                                    var1783 = var1730 >= var1778 - hitArea2.heiPx * 0.5;
                                } else {
                                    var1783 = false;
                                }
                                if (var1783) {
                                    if (hitArea2.relativeTo == null) {
                                        var1785 = hitArea2.y;
                                    } else {
                                        relativeTo64 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo65 = hitArea2.relativeTo;
                                            cy48 = relativeTo65.cy;
                                            cy49 = relativeTo65.cy;
                                            yr25 = relativeTo65.yr;
                                            var1801 = (cy49 + relativeTo65.yr) * 24.0;
                                            relativeTo66 = hitArea2.relativeTo;
                                            var1785 = var1801 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo67 = hitArea2.relativeTo;
                                            cy50 = relativeTo67.cy;
                                            cy51 = relativeTo67.cy;
                                            yr26 = relativeTo67.yr;
                                            var1814 = (cy51 + relativeTo67.yr) * 24.0;
                                            hei15 = relativeTo67.hei;
                                            var1785 = var1814 - relativeTo67.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy29 = e1.cy;
                                    e1Cy30 = e1.cy;
                                    e1Yr14 = e1.yr;
                                    var1825 = (e1Cy30 + e1.yr) * 24.0;
                                    e1Hei21 = e1.hei;
                                    var1829 = var1825 - e1.hei * 0.5;
                                    e1Hei22 = e1.hei;
                                    var1833 = var1829 + e1.hei * 0.5;
                                    heiPx7 = hitArea2.heiPx;
                                    var1486 = var1785 < var1833 + hitArea2.heiPx * 0.5;
                                } else {
                                    var1486 = false;
                                }
                            }
                        } else {
                            if (hitArea2.isCircle) {
                                if (hitArea2.relativeTo == null) {
                                    var1843 = hitArea2.x;
                                } else {
                                    relativeTo68 = hitArea2.relativeTo;
                                    cx32 = relativeTo68.cx;
                                    cx33 = relativeTo68.cx;
                                    xr17 = relativeTo68.xr;
                                    var1848 = cx33 + relativeTo68.xr;
                                    relativeTo69 = hitArea2.relativeTo;
                                    var1843 = var1848 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                if (hitArea2.relativeTo == null) {
                                    var1859 = hitArea2.y;
                                } else {
                                    relativeTo70 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo71 = hitArea2.relativeTo;
                                        cy52 = relativeTo71.cy;
                                        cy53 = relativeTo71.cy;
                                        yr27 = relativeTo71.yr;
                                        var1873 = cy53 + relativeTo71.yr;
                                        relativeTo72 = hitArea2.relativeTo;
                                        var1859 = var1873 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo73 = hitArea2.relativeTo;
                                        cy54 = relativeTo73.cy;
                                        cy55 = relativeTo73.cy;
                                        yr28 = relativeTo73.yr;
                                        var1887 = cy55 + relativeTo73.yr;
                                        hei16 = relativeTo73.hei;
                                        var1859 = var1887 * 24.0 - relativeTo73.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cx33 = e1.cx;
                                e1Cx34 = e1.cx;
                                e1Xr16 = e1.xr;
                                var1901 = (e1Cx34 + e1.xr) * 24.0;
                                e1Cy31 = e1.cy;
                                e1Cy32 = e1.cy;
                                e1Yr15 = e1.yr;
                                var1907 = (e1Cy32 + e1.yr) * 24.0;
                                e1Hei23 = e1.hei;
                                var1911 = var1907 - e1.hei * 0.5;
                                widPx18 = hitArea2.widPx;
                                var1924 = hitArea2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius15 = e1.radius;
                                var1926 = var1924 + e1.radius;
                                widPx19 = hitArea2.widPx;
                                var1928 = hitArea2.widPx / 24.0;
                                e1Radius16 = e1.radius;
                                var1486 = (var1843 - var1901) * (var1843 - var1901) + (var1859 - var1911) * (var1859 - var1911) <= var1926 * (var1928 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (hitArea2.relativeTo == null) {
                                    var1939 = hitArea2.x;
                                } else {
                                    relativeTo74 = hitArea2.relativeTo;
                                    cx34 = relativeTo74.cx;
                                    cx35 = relativeTo74.cx;
                                    xr18 = relativeTo74.xr;
                                    var1944 = cx35 + relativeTo74.xr;
                                    relativeTo75 = hitArea2.relativeTo;
                                    var1939 = var1944 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx35 = e1.cx;
                                e1Cx36 = e1.cx;
                                e1Xr17 = e1.xr;
                                var1958 = (e1Cx36 + e1.xr) * 24.0;
                                widPx20 = hitArea2.widPx;
                                var1962 = var1939 - hitArea2.widPx * 0.5;
                                e1Radius17 = e1.radius;
                                if (var1958 >= var1962 - e1.radius * 0.75) {
                                    if (hitArea2.relativeTo == null) {
                                        var1969 = hitArea2.x;
                                    } else {
                                        relativeTo76 = hitArea2.relativeTo;
                                        cx36 = relativeTo76.cx;
                                        cx37 = relativeTo76.cx;
                                        xr19 = relativeTo76.xr;
                                        var1974 = cx37 + relativeTo76.xr;
                                        relativeTo77 = hitArea2.relativeTo;
                                        var1969 = var1974 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx37 = e1.cx;
                                    e1Cx38 = e1.cx;
                                    e1Xr18 = e1.xr;
                                    var1986 = e1Cx38 + e1.xr;
                                    widPx21 = hitArea2.widPx;
                                    var1992 = var1969 + hitArea2.widPx * 0.5;
                                    e1Radius18 = e1.radius;
                                    var1997 = var1986 * 24.0 < var1992 + e1.radius * 0.75;
                                } else {
                                    var1997 = false;
                                }
                                if (var1997) {
                                    if (hitArea2.relativeTo == null) {
                                        var2000 = hitArea2.y;
                                    } else {
                                        relativeTo78 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo79 = hitArea2.relativeTo;
                                            cy56 = relativeTo79.cy;
                                            cy57 = relativeTo79.cy;
                                            yr29 = relativeTo79.yr;
                                            var2014 = cy57 + relativeTo79.yr;
                                            relativeTo80 = hitArea2.relativeTo;
                                            var2000 = var2014 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo81 = hitArea2.relativeTo;
                                            cy58 = relativeTo81.cy;
                                            cy59 = relativeTo81.cy;
                                            yr30 = relativeTo81.yr;
                                            var2028 = cy59 + relativeTo81.yr;
                                            hei17 = relativeTo81.hei;
                                            var2000 = var2028 * 24.0 - relativeTo81.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy33 = e1.cy;
                                    e1Cy34 = e1.cy;
                                    e1Yr16 = e1.yr;
                                    var2042 = (e1Cy34 + e1.yr) * 24.0;
                                    e1Hei24 = e1.hei;
                                    var2046 = var2042 - e1.hei * 0.5;
                                    heiPx8 = hitArea2.heiPx;
                                    var2050 = var2000 - hitArea2.heiPx * 0.5;
                                    e1Radius19 = e1.radius;
                                    var2055 = var2046 >= var2050 - e1.radius * 0.75;
                                } else {
                                    var2055 = false;
                                }
                                if (var2055) {
                                    if (hitArea2.relativeTo == null) {
                                        var2058 = hitArea2.y;
                                    } else {
                                        relativeTo82 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo83 = hitArea2.relativeTo;
                                            cy60 = relativeTo83.cy;
                                            cy61 = relativeTo83.cy;
                                            yr31 = relativeTo83.yr;
                                            var2072 = cy61 + relativeTo83.yr;
                                            relativeTo84 = hitArea2.relativeTo;
                                            var2058 = var2072 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo85 = hitArea2.relativeTo;
                                            cy62 = relativeTo85.cy;
                                            cy63 = relativeTo85.cy;
                                            yr32 = relativeTo85.yr;
                                            var2086 = cy63 + relativeTo85.yr;
                                            hei18 = relativeTo85.hei;
                                            var2058 = var2086 * 24.0 - relativeTo85.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy35 = e1.cy;
                                    e1Cy36 = e1.cy;
                                    e1Yr17 = e1.yr;
                                    var2100 = (e1Cy36 + e1.yr) * 24.0;
                                    e1Hei25 = e1.hei;
                                    var2104 = var2100 - e1.hei * 0.5;
                                    heiPx9 = hitArea2.heiPx;
                                    var2108 = var2058 + hitArea2.heiPx * 0.5;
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
                        cd9 = this.cd;
                        infProps3 = inf.props;
                        propsTick = cast(inf.props.tick, Float);
                        cd10 = this.cd;
                        var2123 = Math.ffloor(propsTick * this.cd.baseFps * 1000.0);
                        var2125 = var2123 / 1000.0;
                        fastCheck4 = cd9.fastCheck;
                        get5 = cd9.fastCheck.get(-2086666240);
                        var2129 = get5;
                        if (var2129 == null || !(var2125 < var2129.frames) || !false) {
                            if (var2125 <= 0.0 && var2129 != null) {
                                if (var2129 != null) {
                                    cdList3 = cast cd9.cdList;
                                    cd9.cdList.remove(var2129);
                                    var2129.frames = 0.0;
                                    cd9.fastCheck.remove(var2129.k);
                                }
                            } else {
                                if (var2129 != null) {
                                    var2129.frames = var2125;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(-2086666240, var2125);
                                    fastCheck5 = cd9.fastCheck;
                                    cd9.fastCheck.set(-2086666240, cdInst2);
                                    cd9.cdList.push(cdInst2);
                                }
                            }
                        }
                        tool.atk.AttackUtils.hit(atk, e1);
                        if (atk.isSuccess()) {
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
        var var10: Bool;
        var var32: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (this.isSpinning()) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX = -1.0;
            this.spin += super.get_tmod();
            var cd2: tool.Cooldown = this.cd;
            var var28: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1937768448)) {
                var10 = true;
            } else {
                var32 = Math.ffloor(var28 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1937768448);
                if (get2 == null || !(var32 < get2.frames) || !false) {
                    if (var32 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var32;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1937768448, var32);
                            cd2.fastCheck.set(-1937768448, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            if (!var10) {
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
        var cdInst: tool.Cooldown.CdInst;
        (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).cd;
        var var7: Float = cast((switch (inf) { case __ClosureCtx_12672.Ctx(__param, _, _): __param; }).props.duration, Float) + 0.01;
        var7 *= (switch (inf) { case __ClosureCtx_12672.Ctx(_, _, __param): __param; }).cd.baseFps;
        var var34: Float = Math.ffloor(var7 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(25165824);
        if (get2 == null || !(var34 < get2.frames) || !false) {
            if (var34 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var34;
                } else {
                    cdInst = new tool.Cooldown.CdInst(25165824, var34);
                    cd2.fastCheck.set(25165824, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
