// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import ui.LifeBar;

class NunchuckThrowableMushroom extends en.mob.ThrowableMushroom {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.ThrowableMushroom.NunchuckThrowableMushroom {
        var e: en.mob.ThrowableMushroom.NunchuckThrowableMushroom = new en.mob.ThrowableMushroom.NunchuckThrowableMushroom(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
        super.lockAiS(99999.0);
        super.setAffectS(5, 99999.0);
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        @:bypassAccessor this.dir = -1;
    }

    @:generated public static var __eclids: Array<Int> = [59492, 55332, 32068, 38538];

    public function onCineEnd(): Void {
        super.unlockAi();
        super.removeAllAffects(5);
    }

    public override function dropLoot(): Void {
        super.dropLoot();
        var user: User = (this._level == null ? null : this._level.game.user);
        var hasRevealedItem: Bool = user.itemMeta.hasRevealedItem("Bobby");
        if (!hasRevealedItem) {
            var user2: User = (this._level == null ? null : this._level.game.user);
            user2.itemMeta.unlockItem("Bobby");
            var user3: User = (this._level == null ? null : this._level.game.user);
            user3.itemMeta.unlockItem("BobbyFlame");
            var r: String = Cdb.getBlueprintRarity("Bobby");
            this._level.game.log.blueprint("Bobby", r, true, false);
            this.delayer.addS(null, () -> this._level.game.log.head("BobbyFlame"), 2.0);
            this._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ThrowableMushroom.NunchuckThrowableMushroom.__eclids;
    }
}

class ThrowableMushroom extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.ThrowableMushroom {
        var e: en.mob.ThrowableMushroom = new en.mob.ThrowableMushroom(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [55332, 32068, 38538];

    public var hidingSkill: tool.skill.OldMobSkill;
    public var hidingSkillInf: Rows.MobSkillRow;
    public var chargingSkill: tool.skill.OldMobSkill;
    public var chargingSkillInf: Rows.MobSkillRow;
    public var gotoLaurelSkill: tool.skill.OldMobSkill;
    public var gotoLaurelSkillInf: Rows.MobSkillRow;
    public var landExplosionSkill: tool.skill.OldMobSkill;
    public var chargingDir: Int;
    public var chargingCX: Int;
    public var chargingCY: Int;
    public var gardener: en.mob.boss.GardenerBoss;
    public var laurelCalling: en.mob.Pitcher;
    public var inHand: Bool;
    public var launching: Bool;
    public var fromBoss: Bool;
    public var oneChargeYet: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "ThrowableMushroom", dmgTier, lifeTier);
        this.hei = 24.0;
        this.radius = 16.32;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Hardy.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Hardy0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var frames: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap2: LevelMap;
        var n2: Int;
        var n3: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            return !flag2;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        var frames: Float;
        var flag3: Bool;
        if (this.cd.has("drifting")) {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("drifting"));
            if (toolCdInst == null) {
                frames = 0.0;
            } else {
                frames = toolCdInst.frames;
            }
            flag3 = frames / this.cd.baseFps > 0.15;
        } else {
            flag3 = false;
        }
        if (!flag3) {
            var affect = this.affects[8];
            return affect.length > 0 && this.getHighestAffectDurationS(8) > 0.15;
        }
        return true;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var frames: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap2: LevelMap;
        var n2: Int;
        var n3: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("charge", 5, 1.5, () -> this.cd.has("charging"));
        if (!this.fromBoss) {
            this.spr.get_anim().registerStateAnim("shield2", 3, null, () -> this.cd.has("hiding"));
        }
        this.spr.get_anim().registerStateAnim("run", 2, 1.1, () -> this.isWalking() && this.laurelCalling != null);
        this.spr.get_anim().registerStateAnim("walk", 1, 1.1, function(): Bool {
        if (this.isWalking()) {
            return !this.cd.has("hiding");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
        if (!this.fromBoss) {
            this.spr.get_anim().registerTransition("shield2", "idle", "shield3", null, null, null);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.hidingSkillInf = super.getOldSkillInfos("hide");
        this.hidingSkill = super.createOldMobSkill(this.hidingSkillInf);
        this.hidingSkill.addFrontRect(this.hidingSkillInf.radius, 4.0, null, null, null);
        this.hidingSkill.canUse = function(): Bool {
        if (!this.fromBoss && this.laurelCalling == null && !this.launching && !this.cd.has("charging") && !this.cd.has("hiding") && !this.cd.has("chargeAsap")) {
            return this.targetSeesMe();
        }
        return false;
    };
        this.hidingSkill.dynOnChargeStart = function() {
        this._level.fx.wakeUp(this, 12303359);
        var play: AnimManager = this.spr.get_anim().play(this.hidingSkillInf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(this.hidingSkillInf.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        this.hidingSkill.playChargeSfx(null, null);
    };
        this.hidingSkill.dynOnChargeComplete = function() {
        this.hidingSkill.playReleaseSfx(null, null);
        this.startHiding();
    };
        this.chargingSkillInf = super.getOldSkillInfos("charge");
        this.chargingSkill = super.createOldMobSkill(this.chargingSkillInf);
        this.chargingSkill.addFrontRect(this.chargingSkillInf.radius, 4.0, null, null, null);
        this.chargingSkill.lockControlsAfterUseS = 0.0;
        this.chargingSkill.canUse = function(): Bool {
        if (this.laurelCalling == null && !this.launching && !this.cd.has("charging") && !this.cd.has("hiding") && this.get_pf() != null) {
            return this.isOnSamePf(this.aTarget);
        }
        return false;
    };
        this.chargingSkill.dynOnChargeStart = function() {
        var dir: Int;
        var left: Int;
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd.unset("chargeAsap");
        var play: AnimManager = this.spr.get_anim().play(this.chargingSkillInf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(this.chargingSkillInf.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        var arg0ATarget: Entity = this.aTarget;
        if (arg0ATarget == null) {
            dir = this.dir;
        } else {
            dir = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.chargingDir = dir;
        var dir2: Int = (this.chargingDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        var pf: Platform = this.get_pf();
        if (this.dir == -1) {
            left = pf.left;
        } else {
            left = pf.left + pf.wid - 1;
        }
        this.chargingCX = left;
        this.chargingCY = this.get_pf().walkY;
        this.chargingSkill.playChargeSfx(null, null);
        this._level.fx.wakeUp(this);
    };
        this.chargingSkill.dynOnChargeComplete = function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd.setF("charging", 99999.0 * this.cd.baseFps, false);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.spr.get_anim().stopWithStateAnims();
        this.chargingSkill.playReleaseSfx(1.0, () -> this.cd.has("charging"), true, 0.1, null);
        this.chargingSkill.startCooldown(null);
    };
        this.gotoLaurelSkillInf = super.getOldSkillInfos("gotoLaurel");
        this.gotoLaurelSkill = super.createOldMobSkill(this.gotoLaurelSkillInf);
        this.gotoLaurelSkill.dynOnCharging = function(_arg: Float) {
        var flag: Bool;
        if (this.laurelCalling != null) {
            var arg0LaurelCalling: en.mob.Pitcher = this.laurelCalling;
            flag = !(arg0LaurelCalling.life > 0 && !arg0LaurelCalling.destroyed);
        } else {
            flag = true;
        }
        if (flag || this.laurelCalling.get_pf() != this.get_pf()) {
            this.gotoLaurelSkill.interrupt();
        }
        this.lookAt(this.laurelCalling);
    };
        this.gotoLaurelSkill.dynOnChargeComplete = function() {
        var flag2: Bool;
        if (this.laurelCalling != null) {
            var arg0LaurelCalling: en.mob.Pitcher = this.laurelCalling;
            flag2 = !(arg0LaurelCalling.life > 0 && !arg0LaurelCalling.destroyed);
        } else {
            flag2 = true;
        }
        if (!flag2 && this.laurelCalling.get_pf() == this.get_pf()) {
            this.gotoLaurelSkill.playReleaseSfx(null, null);
            this.move.goto(this.laurelCalling.cx, this.laurelCalling.cy);
            return;
        }
        this.gotoLaurelSkill.interrupt();
    };
        var landExplosionSkillInf: Rows.MobSkillRow = super.getOldSkillInfos("landExplosion");
        this.landExplosionSkill = super.createOldMobSkill(landExplosionSkillInf);
    }

    public override function canUseAggressiveTeleport(): Bool {
        if (!this.cd.has("charging") && this.laurelCalling == null) {
            return super.canUseAggressiveTeleport();
        }
        return false;
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float = cast 15;
        var flag: Bool;
        if (e.cy >= this.cy - 2 && this.cy + 1 >= e.cy) {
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
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= d;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var hasColl: Bool;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var eCx: Int;
                eCx = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int;
                eCenterCy = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = cx;
                    var n6: Int;
                    n6 = centerCy;
                    var n7: Int;
                    n7 = eCx;
                    var n8: Int;
                    n8 = eCenterCy;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if ((this : Entity)._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                            if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(cx, centerCy + 1)) {
                                    var rtIndex = centerCy - 1;
                                    flag3 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag3 = true;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                            if ((this : Entity)._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = (this : Entity)._level.map;
                            }
                            if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                    if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                        var rtIndex = eCenterCy - 1;
                                        flag6 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                    } else {
                                        flag6 = true;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var cellIdx: Int;
                            cellIdx = eCx + eCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = eCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = eCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag8: Bool;
                        flag8 = absDiff > absDiff2;
                        if (flag8) {
                            n5 = centerCy;
                            n6 = cx;
                            n7 = eCenterCy;
                            n8 = eCx;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var diff3: Int;
                        diff3 = n7 - n5;
                        var diff4: Int;
                        diff4 = n8 - n6;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n21: Int;
                        n21 = Math.floor(diff3 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag9: Bool;
                        flag9 = true;
                        if (flag8) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap9: LevelMap;
                                var flag10: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtOwner._level == null) {
                                        levelMap9 = null;
                                    } else {
                                        levelMap9 = rtOwner._level.map;
                                    }
                                    if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                        if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                            if (levelMap9.hasColl(n22, i + 1)) {
                                                var rtIndex = i - 1;
                                                flag10 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                    flag10 = true;
                                }
                                var flag11: Bool;
                                if (!flag10) {
                                    var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var cellIdx: Int;
                                    cellIdx = n22 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n21 - absDiff4;
                                n21 = diff;
                                if (diff < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        } else {
                            var n27: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap12: LevelMap;
                                var flag12: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtOwner._level == null) {
                                        levelMap12 = null;
                                    } else {
                                        levelMap12 = rtOwner._level.map;
                                    }
                                    if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                        if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                            if (levelMap12.hasColl(i2, n22 + 1)) {
                                                var rtIndex = n22 - 1;
                                                flag12 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                            } else {
                                                flag12 = true;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var cellIdx: Int;
                                    cellIdx = i2 + n22 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n21 - absDiff4;
                                n21 = diff;
                                if (diff < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        }
                        flag2 = flag9;
                    }
                } else {
                    var n30: Int;
                    n30 = cx;
                    var n31: Int;
                    n31 = centerCy;
                    var n32: Int;
                    n32 = eCx;
                    var n33: Int;
                    n33 = eCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = eCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = eCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag14: Bool;
                        flag14 = absDiff > absDiff2;
                        if (flag14) {
                            n30 = centerCy;
                            n31 = cx;
                            n32 = eCenterCy;
                            n33 = eCx;
                        }
                        if (n32 < n30) {
                            var n38: Int;
                            n38 = n30;
                            n30 = n32;
                            n32 = n38;
                            var n39: Int;
                            n39 = n31;
                            n31 = n33;
                            n33 = n39;
                        }
                        var diff3: Int;
                        diff3 = n32 - n30;
                        var diff4: Int;
                        diff4 = n33 - n31;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n44: Int;
                        n44 = Math.floor(diff3 / 2.0);
                        var n45: Int;
                        n45 = n31;
                        var n46: Int;
                        n46 = (n31 < n33 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            var n47: Int;
                            for (i3 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                    flag15 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n44 - absDiff4;
                                n44 = diff;
                                if (diff < 0) {
                                    n45 += n46;
                                    n44 += diff3;
                                }
                            }
                        } else {
                            var n49: Int;
                            for (i4 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                    flag15 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n44 - absDiff4;
                                n44 = diff;
                                if (diff < 0) {
                                    n45 += n46;
                                    n44 += diff3;
                                }
                            }
                        }
                        flag2 = flag15;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        var levelMap14: LevelMap;
        if (flag2) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
        } else {
            return false;
        }
        var eCx2: Int = e.cx;
        var eCy2: Int = e.cy;
        return !(levelMap14.hasColl(eCx2, eCy2));
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.cd.has("charging") && e._targetable && super.isOpponent(e)) {
            var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            if (dir == this.dir) {
                this.chargingSkill.playHitSfx(null, null);
                var a: tool.atk.AttackData;
                a = tool.atk.AttackUtils.createFromMobAndHit(this, this.chargingSkillInf.power, null, e);
                this._level.fx.playEnmAnim("fxPetHardyCharge/fxPetHardyCharge", (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, null, null);
                if (a.isSuccess()) {
                    e.bump(cast(this.chargingSkillInf.props.x, Float) * this.dir, cast(this.chargingSkillInf.props.y, Float), null);
                }
                this.stopCharging();
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function setAffectS(x: Int, sec: Float, v: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        super.setAffectS(x, sec, v, ignoreResist);
        if (sec > 0.0) {
            switch (x) {
                case 8, 15, 16, 23:
                default:
                    return;
            }
            this.stopCharging();
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.hasSetS("blockedFx", 0.2, false)) {
                var aSource: Entity;
                aSource = a.source;
                var fx2: Fx;
                fx2 = this._level.fx;
                fx2.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (aSource == null ? this.dir : ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), 16777215, null);
            }
            if (this.fromBoss) {
                this.chargingSkill.interrupt();
                this.landExplosion();
            }
            if (!a.hasTag(18) && (a.source == null || !Std.is(a.source, en.Hero) || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                if (!this.elite) {
                    super.lockAiS(0.5);
                }
            } else {
                var value: Null<Float>;
                value = 0.1;
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(2142719, cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
                a.source.bump(-a.source.dir * 0.1, -0.3, null);
                a.source.setAffectS(8, 0.25);
            }
        }
    }

    public function isOnSamePf(aTarget: Entity): Bool {
        if (aTarget == null) {
            return false;
        }
        if (aTarget.get_pf() == super.get_pf()) {
            return true;
        }
        var xmin: Int;
        if (aTarget.cy == this.cy) {
            var cx3: Int = this.cx;
            var aTargetCx2: Int = aTarget.cx;
            if (cx3 < aTargetCx2) {
                xmin = cx3;
            } else {
                xmin = aTargetCx2;
            }
        } else {
            return false;
        }
        var cx2: Int = this.cx;
        var aTargetCx: Int = aTarget.cx;
        var xmax: Int = (aTargetCx < cx2 ? cx2 : aTargetCx);
        for (x in xmin...xmax) {
            var levelMap: LevelMap;
            levelMap = this._level.map;
            var cy2: Int;
            cy2 = this.cy;
            var flag: Bool;
            if (!(levelMap.hasColl(x, cy2))) {
                var levelMap: LevelMap;
                levelMap = this._level.map;
                var belowCy: Int;
                belowCy = this.cy + 1;
                flag = !(levelMap.hasColl(x, belowCy));
            } else {
                flag = true;
            }
            if (flag) {
                return false;
            }
        }
        return true;
    }

    public function targetSeesMe(): Bool {
        var hasColl: Bool;
        var levelMap: LevelMap;
        var flag: Bool;
        var n: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var rtLimit2: Int;
        var cellIdx: Int;
        var flag3: Bool;
        var fastSpot: SpotFlags;
        var n6: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var rtLimit3: Int;
        var cellIdx2: Int;
        var flag5: Bool;
        var fastSpot2: SpotFlags;
        var n8: Int;
        var flag6: Bool;
        var diff: Int;
        var diff2: Int;
        var absDiff: Int;
        var absDiff2: Int;
        var flag7: Bool;
        var n13: Int;
        var n14: Int;
        var diff3: Int;
        var n16: Int;
        var absDiff5: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var flag8: Bool;
        var n21: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag9: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var rtLimit4: Int;
        var wid4: Int;
        var cellIdx3: Int;
        var flag11: Bool;
        var fastSpot3: SpotFlags;
        var n23: Int;
        var diff4: Int;
        var n25: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag12: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var rtLimit5: Int;
        var wid7: Int;
        var cellIdx4: Int;
        var flag14: Bool;
        var fastSpot4: SpotFlags;
        var n27: Int;
        var diff5: Int;
        var n29: Int;
        var n30: Int;
        var n31: Int;
        var n32: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var diff6: Int;
        var diff7: Int;
        var absDiff3: Int;
        var absDiff4: Int;
        var flag15: Bool;
        var n37: Int;
        var n38: Int;
        var diff8: Int;
        var n40: Int;
        var absDiff6: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var flag16: Bool;
        var n45: Int;
        var diff9: Int;
        var n47: Int;
        var diff10: Int;
        var n49: Int;
        var aTarget4: Entity;
        var dist: Float;
        var distSq: Float;
        var dx: Float;
        var centerY: Float;
        var aTarget2: Entity = this.aTarget;
        var rtLimit:Null<Int> = null;
        var rtOwner:Entity = aTarget2;
        if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
            if (aTarget2._level == null) {
                levelMap = null;
            } else {
                levelMap = aTarget2._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            hasColl = levelMap.hasColl(cx2, cy2);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            flag = aTarget2.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || aTarget2.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
        } else {
            var aTargetCx: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
            var aTargetCenterCy: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (rtLimit != null) {
                n = aTargetCx;
                n2 = aTargetCenterCy;
                n3 = cx;
                n4 = centerCy;
                if (aTarget2._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = aTarget2._level.map;
                }
                if (!(aTargetCx >= 0 && aTargetCx < levelMap2.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap2.hei) || levelMap2.hasColl(aTargetCx, aTargetCenterCy) && levelMap2.collisions[aTargetCx + aTargetCenterCy * levelMap2.wid] & 4 == 0) {
                    if (aTarget2._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = aTarget2._level.map;
                    }
                    if (aTargetCx >= 0 && aTargetCx < levelMap3.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap3.hei) {
                        if (levelMap3.collisions[aTargetCx + aTargetCenterCy * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                var rtIndex = aTargetCenterCy - 1;
                                flag2 = aTargetCx >= 0 && aTargetCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[aTargetCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
                if (!flag2) {
                    if (aTarget2._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = aTarget2._level.map;
                    }
                    rtLimit2 = cast(rtLimit, Int);
                    cellIdx = aTargetCx + aTargetCenterCy * levelMap4.wid;
                    if (cellIdx >= levelMap4.fastSpots.length) {
                        flag3 = false;
                    } else {
                        fastSpot = levelMap4.fastSpots[cellIdx];
                        if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag3 = true; } else { flag3 = false; }
                    }
                } else {
                    flag3 = true;
                }
                if (flag3) {
                    if (aTarget2._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = aTarget2._level.map;
                    }
                    if (!(cx >= 0 && cx < levelMap5.wid && centerCy >= 0 && centerCy < levelMap5.hei) || levelMap5.hasColl(cx, centerCy) && levelMap5.collisions[cx + centerCy * levelMap5.wid] & 4 == 0) {
                        if (aTarget2._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = aTarget2._level.map;
                        }
                        if (cx >= 0 && cx < levelMap6.wid && centerCy >= 0 && centerCy < levelMap6.hei) {
                            if (levelMap6.collisions[cx + centerCy * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(cx, centerCy + 1)) {
                                    var rtIndex = centerCy - 1;
                                    flag4 = cx >= 0 && cx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[cx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    if (!flag4) {
                        if (aTarget2._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = aTarget2._level.map;
                        }
                        rtLimit3 = cast(rtLimit, Int);
                        cellIdx2 = cx + centerCy * levelMap7.wid;
                        if (cellIdx2 >= levelMap7.fastSpots.length) {
                            flag5 = false;
                        } else {
                            fastSpot2 = levelMap7.fastSpots[cellIdx2];
                            if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    flag6 = !flag5;
                } else {
                    flag6 = true;
                }
                if (flag6) {
                    flag = false;
                } else {
                    diff = centerCy - aTargetCenterCy;
                    diff2 = cx - aTargetCx;
                    absDiff = (diff < 0 ? -diff : diff);
                    absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                    flag7 = absDiff > absDiff2;
                    if (flag7) {
                        n = aTargetCenterCy;
                        n2 = aTargetCx;
                        n3 = centerCy;
                        n4 = cx;
                    }
                    if (n3 < n) {
                        n13 = n;
                        n = n3;
                        n3 = n13;
                        n14 = n2;
                        n2 = n4;
                        n4 = n14;
                    }
                    diff3 = n3 - n;
                    var diff: Int = n4 - n2;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    absDiff5 = Math.floor(absDiff);
                    n18 = Math.floor(diff3 / 2.0);
                    n19 = n2;
                    n20 = (n2 < n4 ? 1 : -1);
                    flag8 = true;
                    if (flag7) {
                        for (i in n...(n3 + 1)) {
                            if (rtOwner._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = rtOwner._level.map;
                            }
                            if (!(n19 >= 0 && n19 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n19 >= 0 && n19 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n19 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n19 + i * levelMap8.wid] & 4 == 0) {
                                if (rtOwner._level == null) {
                                    levelMap9 = null;
                                } else {
                                    levelMap9 = rtOwner._level.map;
                                }
                                if (n19 >= 0 && n19 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                    if (levelMap9.collisions[n19 + i * levelMap9.wid] & 8 != 0) {
                                        if (levelMap9.hasColl(n19, i + 1)) {
                                            var rtIndex = i - 1;
                                            flag10 = n19 >= 0 && n19 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n19 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                flag10 = true;
                            }
                            if (!flag10) {
                                if (rtOwner._level == null) {
                                    levelMap10 = null;
                                } else {
                                    levelMap10 = rtOwner._level.map;
                                }
                                rtLimit4 = cast(rtLimit, Int);
                                cellIdx3 = n19 + i * levelMap10.wid;
                                if (cellIdx3 >= levelMap10.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    fastSpot3 = levelMap10.fastSpots[cellIdx3];
                                    if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                }
                            } else {
                                flag11 = true;
                            }
                            if (!flag11) {
                                flag8 = false;
                                break;
                            }
                            diff4 = n18 - absDiff5;
                            n18 = diff4;
                            if (diff4 < 0) {
                                n19 += n20;
                                n18 += diff3;
                            }
                        }
                    } else {
                        for (i2 in n...(n3 + 1)) {
                            if (rtOwner._level == null) {
                                levelMap11 = null;
                            } else {
                                levelMap11 = rtOwner._level.map;
                            }
                            if (!(i2 >= 0 && i2 < levelMap11.wid && n19 >= 0 && n19 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n19 >= 0 && n19 < levelMap11.hei ? levelMap11.collisions[i2 + n19 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n19 * levelMap11.wid] & 4 == 0) {
                                if (rtOwner._level == null) {
                                    levelMap12 = null;
                                } else {
                                    levelMap12 = rtOwner._level.map;
                                }
                                if (i2 >= 0 && i2 < levelMap12.wid && n19 >= 0 && n19 < levelMap12.hei) {
                                    if (levelMap12.collisions[i2 + n19 * levelMap12.wid] & 8 != 0) {
                                        if (levelMap12.hasColl(i2, n19 + 1)) {
                                            var rtIndex = n19 - 1;
                                            flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                        } else {
                                            flag13 = true;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = false;
                                }
                            } else {
                                flag13 = true;
                            }
                            if (!flag13) {
                                if (rtOwner._level == null) {
                                    levelMap13 = null;
                                } else {
                                    levelMap13 = rtOwner._level.map;
                                }
                                rtLimit5 = cast(rtLimit, Int);
                                cellIdx4 = i2 + n19 * levelMap13.wid;
                                if (cellIdx4 >= levelMap13.fastSpots.length) {
                                    flag14 = false;
                                } else {
                                    fastSpot4 = levelMap13.fastSpots[cellIdx4];
                                    if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                }
                            } else {
                                flag14 = true;
                            }
                            if (!flag14) {
                                flag8 = false;
                                break;
                            }
                            diff5 = n18 - absDiff5;
                            n18 = diff5;
                            if (diff5 < 0) {
                                n19 += n20;
                                n18 += diff3;
                            }
                        }
                    }
                    flag = flag8;
                }
            } else {
                n29 = aTargetCx;
                n30 = aTargetCenterCy;
                n31 = cx;
                n32 = centerCy;
                isPositionEmptyWithoutOneWay = aTarget2.isPositionEmptyWithoutOneWay;
                if (!(isPositionEmptyWithoutOneWay(aTargetCx, aTargetCenterCy) && isPositionEmptyWithoutOneWay(cx, centerCy))) {
                    flag = false;
                } else {
                    diff6 = centerCy - aTargetCenterCy;
                    diff7 = cx - aTargetCx;
                    absDiff3 = (diff6 < 0 ? -diff6 : diff6);
                    absDiff4 = (diff7 < 0 ? -diff7 : diff7);
                    flag15 = absDiff3 > absDiff4;
                    if (flag15) {
                        n29 = aTargetCenterCy;
                        n30 = aTargetCx;
                        n31 = centerCy;
                        n32 = cx;
                    }
                    if (n31 < n29) {
                        n37 = n29;
                        n29 = n31;
                        n31 = n37;
                        n38 = n30;
                        n30 = n32;
                        n32 = n38;
                    }
                    diff8 = n31 - n29;
                    var diff: Int = n32 - n30;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    absDiff6 = Math.floor(absDiff);
                    n42 = Math.floor(diff8 / 2.0);
                    n43 = n30;
                    n44 = (n30 < n32 ? 1 : -1);
                    flag16 = true;
                    if (flag15) {
                        for (i3 in n29...(n31 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(n43, i3)) {
                                flag16 = false;
                                break;
                            }
                            diff9 = n42 - absDiff6;
                            n42 = diff9;
                            if (diff9 < 0) {
                                n43 += n44;
                                n42 += diff8;
                            }
                        }
                    } else {
                        for (i4 in n29...(n31 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(i4, n43)) {
                                flag16 = false;
                                break;
                            }
                            diff10 = n42 - absDiff6;
                            n42 = diff10;
                            if (diff10 < 0) {
                                n43 += n44;
                                n42 += diff8;
                            }
                        }
                    }
                    flag = flag16;
                }
            }
        }
        if (flag) {
            var aTarget3: Entity = this.aTarget;
            n49 = ((this.cx + this.xr) * 24.0 < (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1);
        } else {
            return false;
        }
        if (n49 != this.aTarget.dir) {
            if (!this.cd.has("charging")) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    dist = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        distSq = 99999.0;
                    } else {
                        dx = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
            } else {
                return false;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return dist <= cast(this._infos.props.near, Float);
        }
        return true;
    }

    public override function behaviourAi(): Void {
        if (this.launching) {
            return;
        }
        if (this.laurelCalling != null) {
            var laurelCalling: en.mob.Pitcher = this.laurelCalling;
            if (laurelCalling.life > 0 && !laurelCalling.destroyed && this.laurelCalling.tHardy == this && this.laurelCalling.get_pf() == super.get_pf() && this.move.goto(this.laurelCalling.cx, this.laurelCalling.cy)) {
                return;
            }
            this.laurelCalling = null;
            this.finishedLaunchAt(this.cx, this.cy, false, null);
        }
        var seeTarget: Bool = this.aTarget != null && this.inDetectArea(this.aTarget) && this.aTarget.canBeDetected();
        var flag: Bool;
        if (seeTarget) {
            var aTarget2: Entity = this.aTarget;
            var hasColl: Bool;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = aTarget2;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = (cast aTarget2 : Entity).sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || (cast aTarget2 : Entity).sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            } else {
                var aTargetCx: Int;
                aTargetCx = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                var aTargetCenterCy: Int;
                aTargetCenterCy = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = aTargetCx;
                    var n6: Int;
                    n6 = aTargetCenterCy;
                    var n7: Int;
                    n7 = cx;
                    var n8: Int;
                    n8 = centerCy;
                    var levelMap2: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(aTargetCx >= 0 && aTargetCx < levelMap2.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap2.hei) || levelMap2.hasColl(aTargetCx, aTargetCenterCy) && levelMap2.collisions[aTargetCx + aTargetCenterCy * levelMap2.wid] & 4 == 0) {
                        if (aTarget2._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = aTarget2._level.map;
                        }
                        if (aTargetCx >= 0 && aTargetCx < levelMap3.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap3.hei) {
                            if (levelMap3.collisions[aTargetCx + aTargetCenterCy * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                    var rtIndex = aTargetCenterCy - 1;
                                    flag2 = aTargetCx >= 0 && aTargetCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[aTargetCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag2 = true;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (!flag2) {
                        var levelMap4: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var cellIdx: Int;
                        cellIdx = aTargetCx + aTargetCenterCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var levelMap5: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                        var levelMap6: LevelMap;
                        var flag5: Bool;
                        if (!(cx >= 0 && cx < levelMap5.wid && centerCy >= 0 && centerCy < levelMap5.hei) || levelMap5.hasColl(cx, centerCy) && levelMap5.collisions[cx + centerCy * levelMap5.wid] & 4 == 0) {
                            if (aTarget2._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = aTarget2._level.map;
                            }
                            if (cx >= 0 && cx < levelMap6.wid && centerCy >= 0 && centerCy < levelMap6.hei) {
                                if (levelMap6.collisions[cx + centerCy * levelMap6.wid] & 8 != 0) {
                                    if (levelMap6.hasColl(cx, centerCy + 1)) {
                                        var rtIndex = centerCy - 1;
                                        flag5 = cx >= 0 && cx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[cx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                    } else {
                                        flag5 = true;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap7: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var cellIdx: Int;
                            cellIdx = cx + centerCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        flag4 = !flag6;
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        flag = false;
                    } else {
                        var diff: Int;
                        diff = centerCy - aTargetCenterCy;
                        var diff2: Int;
                        diff2 = cx - aTargetCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag7: Bool;
                        flag7 = absDiff > absDiff2;
                        if (flag7) {
                            n5 = aTargetCenterCy;
                            n6 = aTargetCx;
                            n7 = centerCy;
                            n8 = cx;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var diff3: Int;
                        diff3 = n7 - n5;
                        var diff4: Int;
                        diff4 = n8 - n6;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n21: Int;
                        n21 = Math.floor(diff3 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag8: Bool;
                        flag8 = true;
                        if (flag7) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap9: LevelMap;
                                var flag9: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtOwner._level == null) {
                                        levelMap9 = null;
                                    } else {
                                        levelMap9 = rtOwner._level.map;
                                    }
                                    if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                        if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                            if (levelMap9.hasColl(n22, i + 1)) {
                                                var rtIndex = i - 1;
                                                flag9 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                            } else {
                                                flag9 = true;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = true;
                                }
                                var flag10: Bool;
                                if (!flag9) {
                                    var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var cellIdx: Int;
                                    cellIdx = n22 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag10 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                    }
                                } else {
                                    flag10 = true;
                                }
                                if (!flag10) {
                                    flag8 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n21 - absDiff4;
                                n21 = diff;
                                if (diff < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        } else {
                            var n27: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap12: LevelMap;
                                var flag11: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtOwner._level == null) {
                                        levelMap12 = null;
                                    } else {
                                        levelMap12 = rtOwner._level.map;
                                    }
                                    if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                        if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                            if (levelMap12.hasColl(i2, n22 + 1)) {
                                                var rtIndex = n22 - 1;
                                                flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                            } else {
                                                flag11 = true;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var cellIdx: Int;
                                    cellIdx = i2 + n22 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag8 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n21 - absDiff4;
                                n21 = diff;
                                if (diff < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        }
                        flag = flag8;
                    }
                } else {
                    var n30: Int;
                    n30 = aTargetCx;
                    var n31: Int;
                    n31 = aTargetCenterCy;
                    var n32: Int;
                    n32 = cx;
                    var n33: Int;
                    n33 = centerCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    isPositionEmptyWithoutOneWay = aTarget2.isPositionEmptyWithoutOneWay;
                    if (!(isPositionEmptyWithoutOneWay(aTargetCx, aTargetCenterCy) && isPositionEmptyWithoutOneWay(cx, centerCy))) {
                        flag = false;
                    } else {
                        var diff: Int;
                        diff = centerCy - aTargetCenterCy;
                        var diff2: Int;
                        diff2 = cx - aTargetCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag13: Bool;
                        flag13 = absDiff > absDiff2;
                        if (flag13) {
                            n30 = aTargetCenterCy;
                            n31 = aTargetCx;
                            n32 = centerCy;
                            n33 = cx;
                        }
                        if (n32 < n30) {
                            var n38: Int;
                            n38 = n30;
                            n30 = n32;
                            n32 = n38;
                            var n39: Int;
                            n39 = n31;
                            n31 = n33;
                            n33 = n39;
                        }
                        var diff3: Int;
                        diff3 = n32 - n30;
                        var diff4: Int;
                        diff4 = n33 - n31;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n44: Int;
                        n44 = Math.floor(diff3 / 2.0);
                        var n45: Int;
                        n45 = n31;
                        var n46: Int;
                        n46 = (n31 < n33 ? 1 : -1);
                        var flag14: Bool;
                        flag14 = true;
                        if (flag13) {
                            var n47: Int;
                            for (i3 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                    flag14 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n44 - absDiff4;
                                n44 = diff;
                                if (diff < 0) {
                                    n45 += n46;
                                    n44 += diff3;
                                }
                            }
                        } else {
                            var n49: Int;
                            for (i4 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                    flag14 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n44 - absDiff4;
                                n44 = diff;
                                if (diff < 0) {
                                    n45 += n46;
                                    n44 += diff3;
                                }
                            }
                        }
                        flag = flag14;
                    }
                }
            }
        } else {
            flag = false;
        }
        var targetSeeMe: Bool;
        if (flag) {
            var aTarget3: Entity = this.aTarget;
            if (((aTarget3.cx + aTarget3.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1) != this.aTarget.dir) {
                if (!this.cd.has("charging")) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var dist: Float;
                    if (aTarget4 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget4 == null) {
                            distSq = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var dx: Float;
                            dx = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                            var centerY: Float;
                            centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    targetSeeMe = dist <= cast(this._infos.props.near, Float);
                } else {
                    targetSeeMe = false;
                }
            } else {
                targetSeeMe = true;
            }
        } else {
            targetSeeMe = false;
        }
        if (this.cd.has("charging")) {
            var flag15: Bool;
            if (seeTarget) {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var dir: Int;
                dir = this.dir;
                var dir3: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                flag15 = dir == dir3;
            } else {
                flag15 = false;
            }
            if (flag15) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2.setF("charging", cast(this.chargingSkillInf.props.duration, Float) * this.cd.baseFps, false);
            }
        } else {
            if (this.cd.has("hiding") || this.fromBoss) {
                if (seeTarget && targetSeeMe) {
                    if (this.cd.has("cancelHide")) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        cd4.unset("cancelHide");
                    }
                } else {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var frames: Float;
                    frames = cast(this.hidingSkillInf.props.duration, Float) * this.cd.baseFps;
                    if (!cd3.has("cancelHide")) {
                        cd3.setF("cancelHide", frames, false);
                    }
                }
                if (this.aTarget != null) {
                    super.lookAtDelayed(this.aTarget);
                }
            } else {
                super.behaviourAi();
            }
        }
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (!this.cd.has("hiding") && (this.spr.groupName == null || this.spr.groupName.length < 7 || this.spr.groupName.substr(0, 6) != "shield")) {
            if (this.cd.has("charging")) {
                speed = this.chargingSkillInf.props.speed;
            } else {
                if (this.laurelCalling != null) {
                    speed = this.gotoLaurelSkillInf.props.speed;
                } else {
                    speed = cast 1;
                }
            }
        } else {
            speed = cast 0;
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        return false;
    }

    public function startHiding(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("hiding", 99999.0 * this.cd.baseFps, false);
        this.spr.get_anim().stopWithStateAnims();
        this.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        this.setAffectS(97, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        this.bumpResistance = 99999.0;
    }

    public function stopHiding(): Void {
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        this.hidingSkill.interrupt();
        if (this.cd.has("hiding")) {
            super.lockAiS(this.hidingSkillInf.lockAiAfter);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("hiding");
        super.removeAllAffects(96);
        super.removeAllAffects(97);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.bumpResistance = cast(this._infos.props.bumpResistance, Float);
        this.hidingSkill.startCooldown(null);
    }

    public function stopCharging(fromWall: Bool = false): Void {
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        if (this.cd.has("charging")) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 0 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 2 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 3 * 5, (this.cy + this.yr) * 24.0, this.dir);
        }
        if (this.cd.has("charging")) {
            super.lockAiS(this.chargingSkillInf.lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("drifting", this.chargingSkillInf.lockAiAfter * this.cd.baseFps, false);
        }
        if (this.fromBoss && fromWall) {
            this.bumpIntoTheAir();
        }
        var cd3: tool.Cooldown = this.cd;
        cd3.unset("charging");
        this.chargingSkill.interrupt();
        this.chargingSkill.startCooldown(null);
        this.hidingSkill.startCooldown(null);
    }

    public function bumpIntoTheAir(): Void {
        this.chargingSkill.interrupt();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("cantControlMob", 1.2 * this.cd.baseFps, false);
        super.bump(-0.9 * this.chargingDir, -0.9, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "charging" && !(0.0 < this.chargingSkill.chargeF)) {
            this.stopCharging();
        } else {
            if (k == "cancelHide") {
                this.stopHiding();
            }
        }
    }

    public override function canApplyRepelling(): Bool {
        if (!this.cd.has("charging") && !this.launching) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public function laurelCalled(l: en.mob.Pitcher): Void {
        var dir: Int = (l == null ? this.dir : ((l.cx + l.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this._level.fx.wakeUp(this);
        this.hidingSkill.interrupt();
        this.chargingSkill.interrupt();
        this.stopCharging();
        this.stopHiding();
        this.laurelCalling = l;
        super.queueAttack(this.gotoLaurelSkill, false, null);
    }

    public function prepareForLaunch(): Void {
        super.hide(0.0);
        this.inHand = true;
        var lifeBar: LifeBar = this.lifeBar;
        lifeBar.visible = false;
        lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
        for (line in lifeBar.lines) {
            line.visible = lifeBar.visible;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("hiding");
        super.removeAllAffects(23);
        super.removeAllAffects(96);
        super.removeAllAffects(97);
        this.setAffectS(5, 99999.0);
    }

    public function startLaunch(): Void {
        this.launching = true;
    }

    public function finishedLaunchAt(cx: Int, cy: Int, succesful: Bool, target: Entity): Void {
        if (this.life <= 0 || this.destroyed || !this.launching && !this.inHand) {
            return;
        }
        super.setPosCase(cx, cy, null, null);
        this.launching = false;
        this.inHand = false;
        this.laurelCalling = null;
        this.hidden = false;
        super.enableRepelling();
        this.visible = true;
        if (this.lifeBar != null) {
            var lifeBar: LifeBar = this.lifeBar;
            lifeBar.visible = false;
            lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
            for (line in lifeBar.lines) {
                line.visible = lifeBar.visible;
            }
        }
        super.removeAllAffects(5);
        if (target != null) {
            var dir: Int = (target == null ? this.dir : ((target.cx + target.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
        }
        if (succesful) {
            this.landExplosion();
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("22", 2.0 * this.cd.baseFps, false);
        }
    }

    public function landExplosion(): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("landExplosion");
        var r: Float = inf.radius;
        this._level.fx.minorDeflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r * 24.0, 16711680, null);
        this._level.viewport.shakeS(0.15, 0.25, 0.25);
        this.landExplosionSkill.playChargeSfx(null, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            var dist: Float;
            if (e2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e2 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (e2.cx + e2.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e2.cy + e2.yr - 0.020833333333333332 * e2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (r >= dist) {
                tool.atk.AttackUtils.hit(a, e2);
            }
        }
        for (entity in this._level.listCurrentQuadElements) {
            var dist: Float;
            if (entity == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (entity == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (entity.cx + entity.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (dist < inf.radius) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, entity);
            }
        }
        if (this.fromBoss) {
            super.kill();
        }
    }

    public override function fixedUpdate(): Void {
        if (this.cd.has("charging")) {
            var dir3: Int = (this.chargingDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir3) {
                this.onDirChange(dir3);
            }
            @:bypassAccessor this.dir = dir3;
            if (!this.cd.has("cantControlMob")) {
                this.dx += this.chargingDir * cast(this.chargingSkillInf.props.speed, Float);
            }
            var inRange: Bool;
            if (super.get_pf() != null) {
                var dir: Int;
                dir = this.dir;
                var absDiff: Float;
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float;
                    cellX = this.cx + this.xr;
                    var left: Int;
                    if (dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                inRange = absDiff <= 1.5;
            } else {
                inRange = false;
            }
            var noColl: Bool;
            if (inRange) {
                var pf2: Platform;
                pf2 = super.get_pf();
                if (this.dir == -1) {
                    var lMap2: LevelMap;
                    lMap2 = pf2.lMap;
                    var prevLeft: Int;
                    prevLeft = pf2.left - 1;
                    var walkY2: Int;
                    walkY2 = pf2.walkY;
                    if (!(lMap2.hasColl(prevLeft, walkY2))) {
                        var lMap3: LevelMap;
                        lMap3 = pf2.lMap;
                        var prevLeft: Int;
                        prevLeft = pf2.left - 1;
                        var belowWalkY: Int;
                        belowWalkY = pf2.walkY + 1;
                        noColl = !(lMap3.hasColl(prevLeft, belowWalkY));
                    } else {
                        noColl = false;
                    }
                } else {
                    var lMap4: LevelMap;
                    lMap4 = pf2.lMap;
                    var cx: Int;
                    cx = pf2.left + pf2.wid - 1 + 1;
                    var walkY3: Int;
                    walkY3 = pf2.walkY;
                    if (!(lMap4.hasColl(cx, walkY3))) {
                        var lMap5: LevelMap;
                        lMap5 = pf2.lMap;
                        var cx: Int;
                        cx = pf2.left + pf2.wid - 1 + 1;
                        var belowWalkY: Int;
                        belowWalkY = pf2.walkY + 1;
                        noColl = !(lMap5.hasColl(cx, belowWalkY));
                    } else {
                        noColl = false;
                    }
                }
            } else {
                noColl = false;
            }
            var hasColl: Bool;
            if (!noColl) {
                var levelMap: LevelMap;
                levelMap = this._level.map;
                var cx: Int;
                cx = this.cx + this.dir * (this.fromBoss ? 2 : 1);
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap.hasColl(cx, cy2);
            } else {
                hasColl = true;
            }
            if (hasColl) {
                this.stopCharging(this.fromBoss);
            }
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        if (this.launching) {
            return;
        }
        var anim: AnimManager = this.spr.get_anim();
        var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        if (group == "charge" && !this.cd.hasSetF("chargeFx", 0.1 * this.cd.baseFps, false)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -this.dir);
        }
        super.postUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ThrowableMushroom.__eclids;
    }
}
