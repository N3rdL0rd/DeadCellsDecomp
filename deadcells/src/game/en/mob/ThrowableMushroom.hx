// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var get3: SpriteLib = Assets.lib.get("atlas/Hardy.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Hardy0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get3: LevelMap;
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
        if (this.cd.fastCheck.exists(780140544)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(780140544);
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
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
        var get3: LevelMap;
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("charge", 5, 1.5, () -> this.cd.fastCheck.exists(134217728));
        if (!this.fromBoss) {
            this.spr.get_anim().registerStateAnim("shield2", 3, null, () -> this.cd.fastCheck.exists(203423744));
        }
        this.spr.get_anim().registerStateAnim("run", 2, 1.1, () -> this.isWalking() && this.laurelCalling != null);
        this.spr.get_anim().registerStateAnim("walk", 1, 1.1, function(): Bool {
        if (this.isWalking()) {
            return !this.cd.fastCheck.exists(203423744);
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
        if (!this.fromBoss && this.laurelCalling == null && !this.launching && !this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(203423744) && !this.cd.fastCheck.exists(2063597568)) {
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
        if (this.laurelCalling == null && !this.launching && !this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(203423744) && this.get_pf() != null) {
            return this.isOnSamePf(this.aTarget);
        }
        return false;
    };
        this.chargingSkill.dynOnChargeStart = function() {
        var dir: Int;
        var left: Int;
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(2063597568);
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
        arg0Cd._setF(134217728, 99999.0 * this.cd.baseFps, false);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.spr.get_anim().stopWithStateAnims();
        this.chargingSkill.playReleaseSfx(1.0, () -> this.cd.fastCheck.exists(134217728), true, 0.1, null);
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
        if (!this.cd.fastCheck.exists(134217728) && this.laurelCalling == null) {
            return super.canUseAggressiveTeleport();
        }
        return false;
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float = cast 15;
        var flag: Bool;
        if (e.cy >= this.cy - 2 && this.cy + 1 >= e.cy) {
            var value: Float;
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= d;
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
                var n: Int;
                n = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n2: Int;
                n2 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n3: Int;
                n3 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = n;
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if ((this : Entity)._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = (this : Entity)._level.map;
                        }
                        if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                            if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(n, n2 + 1)) {
                                    var rtIndex = n2 - 1;
                                    flag3 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                        var n9: Int;
                        n9 = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n9];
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
                        if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                            if ((this : Entity)._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = (this : Entity)._level.map;
                            }
                            if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                    if (levelMap6.hasColl(n3, n4 + 1)) {
                                        var rtIndex = n4 - 1;
                                        flag6 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                            var n10: Int;
                            n10 = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n10];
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
                        var n11: Int;
                        n11 = n4 - n2;
                        var n12: Int;
                        n12 = n3 - n;
                        var n13: Int;
                        n13 = (n11 < 0 ? -n11 : n11);
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var flag8: Bool;
                        flag8 = n13 > n14;
                        if (flag8) {
                            n5 = n2;
                            n6 = n;
                            n7 = n4;
                            n8 = n3;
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
                        var n17: Int;
                        n17 = n7 - n5;
                        var n18: Int;
                        n18 = n8 - n6;
                        var n19: Int;
                        var n20: Int = (n18 < 0 ? -n18 : n18);
                        n19 = Math.floor(n20);
                        var n21: Int;
                        n21 = Math.floor(n17 / 2.0);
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
                                    var n25: Int;
                                    n25 = n22 + i * levelMap10.wid;
                                    if (n25 >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n25];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var n26: Int;
                                n26 = n21 - n19;
                                n21 = n26;
                                if (n26 < 0) {
                                    n22 += n23;
                                    n21 += n17;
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
                                    var n28: Int;
                                    n28 = i2 + n22 * levelMap13.wid;
                                    if (n28 >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n28];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n21 - n19;
                                n21 = n29;
                                if (n29 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        }
                        flag2 = flag9;
                    }
                } else {
                    var n30: Int;
                    n30 = n;
                    var n31: Int;
                    n31 = n2;
                    var n32: Int;
                    n32 = n3;
                    var n33: Int;
                    n33 = n4;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag2 = false;
                    } else {
                        var n34: Int;
                        n34 = n4 - n2;
                        var n35: Int;
                        n35 = n3 - n;
                        var n36: Int;
                        n36 = (n34 < 0 ? -n34 : n34);
                        var n37: Int;
                        n37 = (n35 < 0 ? -n35 : n35);
                        var flag14: Bool;
                        flag14 = n36 > n37;
                        if (flag14) {
                            n30 = n2;
                            n31 = n;
                            n32 = n4;
                            n33 = n3;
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
                        var n40: Int;
                        n40 = n32 - n30;
                        var n41: Int;
                        n41 = n33 - n31;
                        var n42: Int;
                        var n43: Int = (n41 < 0 ? -n41 : n41);
                        n42 = Math.floor(n43);
                        var n44: Int;
                        n44 = Math.floor(n40 / 2.0);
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
                                var n48: Int;
                                n48 = n44 - n42;
                                n44 = n48;
                                if (n48 < 0) {
                                    n45 += n46;
                                    n44 += n40;
                                }
                            }
                        } else {
                            var n49: Int;
                            for (i4 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                    flag15 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n44 - n42;
                                n44 = n50;
                                if (n50 < 0) {
                                    n45 += n46;
                                    n44 += n40;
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
        if (this.cd.fastCheck.exists(134217728) && e._targetable && super.isOpponent(e)) {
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
            if (!this.cd._hasSetF(515899392, 0.2 * this.cd.baseFps, false)) {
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
            var map2: LevelMap;
            map2 = this._level.map;
            var cy2: Int;
            cy2 = this.cy;
            var flag: Bool;
            if (!(map2.hasColl(x, cy2))) {
                var map3: LevelMap;
                map3 = this._level.map;
                var n: Int;
                n = this.cy + 1;
                flag = !(map3.hasColl(x, n));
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
        var n5: Int;
        var flag3: Bool;
        var fastSpot: SpotFlags;
        var n6: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var rtLimit3: Int;
        var n7: Int;
        var flag5: Bool;
        var fastSpot2: SpotFlags;
        var n8: Int;
        var flag6: Bool;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        var n12: Int;
        var flag7: Bool;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var n16: Int;
        var n17: Int;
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
        var n22: Int;
        var flag11: Bool;
        var fastSpot3: SpotFlags;
        var n23: Int;
        var n24: Int;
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
        var n26: Int;
        var flag14: Bool;
        var fastSpot4: SpotFlags;
        var n27: Int;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var n31: Int;
        var n32: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var flag15: Bool;
        var n37: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var flag16: Bool;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var aTarget4: Entity;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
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
            var n50: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
            var n51: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
            var n52: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var n53: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (rtLimit != null) {
                n = n50;
                n2 = n51;
                n3 = n52;
                n4 = n53;
                if (aTarget2._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = aTarget2._level.map;
                }
                if (!(n50 >= 0 && n50 < levelMap2.wid && n51 >= 0 && n51 < levelMap2.hei) || levelMap2.hasColl(n50, n51) && levelMap2.collisions[n50 + n51 * levelMap2.wid] & 4 == 0) {
                    if (aTarget2._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = aTarget2._level.map;
                    }
                    if (n50 >= 0 && n50 < levelMap3.wid && n51 >= 0 && n51 < levelMap3.hei) {
                        if (levelMap3.collisions[n50 + n51 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(n50, n51 + 1)) {
                                var rtIndex = n51 - 1;
                                flag2 = n50 >= 0 && n50 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n50 + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                    n5 = n50 + n51 * levelMap4.wid;
                    if (n5 >= levelMap4.fastSpots.length) {
                        flag3 = false;
                    } else {
                        fastSpot = levelMap4.fastSpots[n5];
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
                    if (!(n52 >= 0 && n52 < levelMap5.wid && n53 >= 0 && n53 < levelMap5.hei) || levelMap5.hasColl(n52, n53) && levelMap5.collisions[n52 + n53 * levelMap5.wid] & 4 == 0) {
                        if (aTarget2._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = aTarget2._level.map;
                        }
                        if (n52 >= 0 && n52 < levelMap6.wid && n53 >= 0 && n53 < levelMap6.hei) {
                            if (levelMap6.collisions[n52 + n53 * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(n52, n53 + 1)) {
                                    var rtIndex = n53 - 1;
                                    flag4 = n52 >= 0 && n52 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n52 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                        n7 = n52 + n53 * levelMap7.wid;
                        if (n7 >= levelMap7.fastSpots.length) {
                            flag5 = false;
                        } else {
                            fastSpot2 = levelMap7.fastSpots[n7];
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
                    n9 = n53 - n51;
                    n10 = n52 - n50;
                    n11 = (n9 < 0 ? -n9 : n9);
                    n12 = (n10 < 0 ? -n10 : n10);
                    flag7 = n11 > n12;
                    if (flag7) {
                        n = n51;
                        n2 = n50;
                        n3 = n53;
                        n4 = n52;
                    }
                    if (n3 < n) {
                        n13 = n;
                        n = n3;
                        n3 = n13;
                        n14 = n2;
                        n2 = n4;
                        n4 = n14;
                    }
                    n15 = n3 - n;
                    var n16: Int = n4 - n2;
                    var n54: Int = (n16 < 0 ? -n16 : n16);
                    n17 = Math.floor(n54);
                    n18 = Math.floor(n15 / 2.0);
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
                                n22 = n19 + i * levelMap10.wid;
                                if (n22 >= levelMap10.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    fastSpot3 = levelMap10.fastSpots[n22];
                                    if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                }
                            } else {
                                flag11 = true;
                            }
                            if (!flag11) {
                                flag8 = false;
                                break;
                            }
                            n24 = n18 - n17;
                            n18 = n24;
                            if (n24 < 0) {
                                n19 += n20;
                                n18 += n15;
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
                                n26 = i2 + n19 * levelMap13.wid;
                                if (n26 >= levelMap13.fastSpots.length) {
                                    flag14 = false;
                                } else {
                                    fastSpot4 = levelMap13.fastSpots[n26];
                                    if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                }
                            } else {
                                flag14 = true;
                            }
                            if (!flag14) {
                                flag8 = false;
                                break;
                            }
                            n28 = n18 - n17;
                            n18 = n28;
                            if (n28 < 0) {
                                n19 += n20;
                                n18 += n15;
                            }
                        }
                    }
                    flag = flag8;
                }
            } else {
                n29 = n50;
                n30 = n51;
                n31 = n52;
                n32 = n53;
                isPositionEmptyWithoutOneWay = aTarget2.isPositionEmptyWithoutOneWay;
                if (!(isPositionEmptyWithoutOneWay(n50, n51) && isPositionEmptyWithoutOneWay(n52, n53))) {
                    flag = false;
                } else {
                    n33 = n53 - n51;
                    n34 = n52 - n50;
                    n35 = (n33 < 0 ? -n33 : n33);
                    n36 = (n34 < 0 ? -n34 : n34);
                    flag15 = n35 > n36;
                    if (flag15) {
                        n29 = n51;
                        n30 = n50;
                        n31 = n53;
                        n32 = n52;
                    }
                    if (n31 < n29) {
                        n37 = n29;
                        n29 = n31;
                        n31 = n37;
                        n38 = n30;
                        n30 = n32;
                        n32 = n38;
                    }
                    n39 = n31 - n29;
                    var n40: Int = n32 - n30;
                    var n55: Int = (n40 < 0 ? -n40 : n40);
                    n41 = Math.floor(n55);
                    n42 = Math.floor(n39 / 2.0);
                    n43 = n30;
                    n44 = (n30 < n32 ? 1 : -1);
                    flag16 = true;
                    if (flag15) {
                        for (i3 in n29...(n31 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(n43, i3)) {
                                flag16 = false;
                                break;
                            }
                            n46 = n42 - n41;
                            n42 = n46;
                            if (n46 < 0) {
                                n43 += n44;
                                n42 += n39;
                            }
                        }
                    } else {
                        for (i4 in n29...(n31 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(i4, n43)) {
                                flag16 = false;
                                break;
                            }
                            n48 = n42 - n41;
                            n42 = n48;
                            if (n48 < 0) {
                                n43 += n44;
                                n42 += n39;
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
            if (!this.cd.fastCheck.exists(134217728)) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    value = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        value2 = 99999.0;
                    } else {
                        value3 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
            } else {
                return false;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return value <= cast(this._infos.props.near, Float);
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
                var n: Int;
                n = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                var n2: Int;
                n2 = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                var n3: Int;
                n3 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = n;
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var levelMap2: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if (aTarget2._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = aTarget2._level.map;
                        }
                        if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                            if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(n, n2 + 1)) {
                                    var rtIndex = n2 - 1;
                                    flag2 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                        var n9: Int;
                        n9 = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n9];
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
                        if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                            if (aTarget2._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = aTarget2._level.map;
                            }
                            if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                    if (levelMap6.hasColl(n3, n4 + 1)) {
                                        var rtIndex = n4 - 1;
                                        flag5 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                            var n10: Int;
                            n10 = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n10];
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
                        var n11: Int;
                        n11 = n4 - n2;
                        var n12: Int;
                        n12 = n3 - n;
                        var n13: Int;
                        n13 = (n11 < 0 ? -n11 : n11);
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var flag7: Bool;
                        flag7 = n13 > n14;
                        if (flag7) {
                            n5 = n2;
                            n6 = n;
                            n7 = n4;
                            n8 = n3;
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
                        var n17: Int;
                        n17 = n7 - n5;
                        var n18: Int;
                        n18 = n8 - n6;
                        var n19: Int;
                        var n20: Int = (n18 < 0 ? -n18 : n18);
                        n19 = Math.floor(n20);
                        var n21: Int;
                        n21 = Math.floor(n17 / 2.0);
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
                                    var n25: Int;
                                    n25 = n22 + i * levelMap10.wid;
                                    if (n25 >= levelMap10.fastSpots.length) {
                                        flag10 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n25];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                    }
                                } else {
                                    flag10 = true;
                                }
                                if (!flag10) {
                                    flag8 = false;
                                    break;
                                }
                                var n26: Int;
                                n26 = n21 - n19;
                                n21 = n26;
                                if (n26 < 0) {
                                    n22 += n23;
                                    n21 += n17;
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
                                    var n28: Int;
                                    n28 = i2 + n22 * levelMap13.wid;
                                    if (n28 >= levelMap13.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n28];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag8 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n21 - n19;
                                n21 = n29;
                                if (n29 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        }
                        flag = flag8;
                    }
                } else {
                    var n30: Int;
                    n30 = n;
                    var n31: Int;
                    n31 = n2;
                    var n32: Int;
                    n32 = n3;
                    var n33: Int;
                    n33 = n4;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    isPositionEmptyWithoutOneWay = aTarget2.isPositionEmptyWithoutOneWay;
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag = false;
                    } else {
                        var n34: Int;
                        n34 = n4 - n2;
                        var n35: Int;
                        n35 = n3 - n;
                        var n36: Int;
                        n36 = (n34 < 0 ? -n34 : n34);
                        var n37: Int;
                        n37 = (n35 < 0 ? -n35 : n35);
                        var flag13: Bool;
                        flag13 = n36 > n37;
                        if (flag13) {
                            n30 = n2;
                            n31 = n;
                            n32 = n4;
                            n33 = n3;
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
                        var n40: Int;
                        n40 = n32 - n30;
                        var n41: Int;
                        n41 = n33 - n31;
                        var n42: Int;
                        var n43: Int = (n41 < 0 ? -n41 : n41);
                        n42 = Math.floor(n43);
                        var n44: Int;
                        n44 = Math.floor(n40 / 2.0);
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
                                var n48: Int;
                                n48 = n44 - n42;
                                n44 = n48;
                                if (n48 < 0) {
                                    n45 += n46;
                                    n44 += n40;
                                }
                            }
                        } else {
                            var n49: Int;
                            for (i4 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                    flag14 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n44 - n42;
                                n44 = n50;
                                if (n50 < 0) {
                                    n45 += n46;
                                    n44 += n40;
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
                if (!this.cd.fastCheck.exists(134217728)) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var value: Float;
                    if (aTarget4 == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (aTarget4 == null) {
                            value2 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var value3: Float;
                            value3 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                            var value4: Float;
                            value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    targetSeeMe = value <= cast(this._infos.props.near, Float);
                } else {
                    targetSeeMe = false;
                }
            } else {
                targetSeeMe = true;
            }
        } else {
            targetSeeMe = false;
        }
        if (this.cd.fastCheck.exists(134217728)) {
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
                cd2._setF(134217728, cast(this.chargingSkillInf.props.duration, Float) * this.cd.baseFps, false);
            }
        } else {
            if (this.cd.fastCheck.exists(203423744) || this.fromBoss) {
                if (seeTarget && targetSeeMe) {
                    if (this.cd.fastCheck.exists(2065694720)) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        cd4._unsetK(2065694720);
                    }
                } else {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var value5: Float;
                    value5 = cast(this.hidingSkillInf.props.duration, Float) * this.cd.baseFps;
                    if (!cd3.fastCheck.exists(2065694720)) {
                        cd3._setF(2065694720, value5, false);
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
        if (!this.cd.fastCheck.exists(203423744) && (this.spr.groupName == null || this.spr.groupName.length < 7 || this.spr.groupName.substr(0, 6) != "shield")) {
            if (this.cd.fastCheck.exists(134217728)) {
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
        cd2._setF(203423744, 99999.0 * this.cd.baseFps, false);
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
        if (this.cd.fastCheck.exists(203423744)) {
            super.lockAiS(this.hidingSkillInf.lockAiAfter);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(203423744);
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
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 0 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 2 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 3 * 5, (this.cy + this.yr) * 24.0, this.dir);
        }
        if (this.cd.fastCheck.exists(134217728)) {
            super.lockAiS(this.chargingSkillInf.lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(780140544, this.chargingSkillInf.lockAiAfter * this.cd.baseFps, false);
        }
        if (this.fromBoss && fromWall) {
            this.bumpIntoTheAir();
        }
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(134217728);
        this.chargingSkill.interrupt();
        this.chargingSkill.startCooldown(null);
        this.hidingSkill.startCooldown(null);
    }

    public function bumpIntoTheAir(): Void {
        this.chargingSkill.interrupt();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(782237696, 1.2 * this.cd.baseFps, false);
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
        if (!this.cd.fastCheck.exists(134217728) && !this.launching) {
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
        cd2._unsetK(203423744);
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
            cd2._setF(1493172224, 2.0 * this.cd.baseFps, false);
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
            var e1: Entity;
            e1 = e.next();
            var value: Float;
            if (e1 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e1 == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (e1.cx + e1.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (r >= value) {
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        for (entity in this._level.listCurrentQuadElements) {
            var value5: Float;
            if (entity == null) {
                value5 = 99999.0;
            } else {
                var value6: Float;
                if (entity == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float;
                    value7 = this.cx + this.xr - (entity.cx + entity.xr);
                    var value8: Float;
                    value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                    value6 = value7 * value7 + value8 * value8;
                }
                value5 = Math.sqrt(value6);
            }
            if (value5 < inf.radius) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, entity);
            }
        }
        if (this.fromBoss) {
            super.kill();
        }
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(134217728)) {
            var dir3: Int = (this.chargingDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir3) {
                this.onDirChange(dir3);
            }
            @:bypassAccessor this.dir = dir3;
            if (!this.cd.fastCheck.exists(782237696)) {
                this.dx += this.chargingDir * cast(this.chargingSkillInf.props.speed, Float);
            }
            var flag: Bool;
            if (super.get_pf() != null) {
                var dir: Int;
                dir = this.dir;
                var value: Float;
                if (super.get_pf() == null) {
                    value = 0.0;
                } else {
                    var value2: Float;
                    value2 = this.cx + this.xr;
                    var left: Int;
                    if (dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value3: Float;
                    value3 = value2 - left;
                    value = (value3 < 0.0 ? -value3 : value3);
                }
                flag = value <= 1.5;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var pf2: Platform;
                pf2 = super.get_pf();
                if (this.dir == -1) {
                    var lMap2: LevelMap;
                    lMap2 = pf2.lMap;
                    var n: Int;
                    n = pf2.left - 1;
                    var walkY2: Int;
                    walkY2 = pf2.walkY;
                    if (!(lMap2.hasColl(n, walkY2))) {
                        var lMap3: LevelMap;
                        lMap3 = pf2.lMap;
                        var n2: Int;
                        n2 = pf2.left - 1;
                        var n3: Int;
                        n3 = pf2.walkY + 1;
                        flag2 = !(lMap3.hasColl(n2, n3));
                    } else {
                        flag2 = false;
                    }
                } else {
                    var lMap4: LevelMap;
                    lMap4 = pf2.lMap;
                    var n4: Int;
                    n4 = pf2.left + pf2.wid - 1 + 1;
                    var walkY3: Int;
                    walkY3 = pf2.walkY;
                    if (!(lMap4.hasColl(n4, walkY3))) {
                        var lMap5: LevelMap;
                        lMap5 = pf2.lMap;
                        var n5: Int;
                        n5 = pf2.left + pf2.wid - 1 + 1;
                        var n6: Int;
                        n6 = pf2.walkY + 1;
                        flag2 = !(lMap5.hasColl(n5, n6));
                    } else {
                        flag2 = false;
                    }
                }
            } else {
                flag2 = false;
            }
            var hasColl: Bool;
            if (!flag2) {
                var map: LevelMap;
                map = this._level.map;
                var n7: Int;
                n7 = this.cx + this.dir * (this.fromBoss ? 2 : 1);
                var cy2: Int;
                cy2 = this.cy;
                hasColl = map.hasColl(n7, cy2);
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
        if (group == "charge" && !this.cd._hasSetF(987758592, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -this.dir);
        }
        super.postUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ThrowableMushroom.__eclids;
    }
}
