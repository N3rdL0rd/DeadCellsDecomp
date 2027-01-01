// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class FatZombie extends en.Mob {
    public static var __eclids: Array<Int> = [45202, 32068, 38538];

    @:s public var atkFrames: Array<Int>;
    @:s public var jumping: Bool;
    public var jumpX: Float;
    public var jumpY: Float;
    public var tweens: Array<Tween>;
    public var roll: tool.skill.OldMobSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "FatZombie", dmgTier, lifeTier);
        this.hei = 60.0;
        this.radius = 18.0;
        super.setAffectResist(15, 0.25);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.FatZombie {
        var e: en.mob.FatZombie = new en.mob.FatZombie(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/FatZombie.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.FatZombie0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap2 = this.getLevelMap();
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap2 = this.getLevelMap();
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransitions(["idle", "walk"], ["atkA"], "idleLoadAtkA");
        this.spr.get_anim().registerTransitions(["atkB", "loadAtkB", "atkAStomp"], ["idle", "walk"], "atkBIdle");
        this.spr.get_anim().registerTransitions(["stun", "atkAStomp"], ["loadAtkB"], "stunLoadAtkB");
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.tweens = new Array();
        var inf: Data.Mob_skill = super.getOldSkillInfos("rollUp");
        this.roll = super.createOldMobSkill(inf);
        this.roll.addSurroundingCircle(inf.radius, 12.0);
        this.roll.dynOnChargeStart = function(): Array<Int> {
            this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
            this.roll.playChargeSfx(null, null);
            return this.atkFrames = [4, 8, 12];
        };
        this.roll.dynOnAttackAnim = () -> {
            this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
            this.roll.playReleaseSfx(null, null);
            return;
        };
        this.roll.dynOnChargeComplete = () -> {
            this._level.fx.playEnmAnim("fxFatZombieAtkB/fxFatZombieAtkB", (this.cx + this.xr) * 24.0 + this.dir * 1.0 * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, this.roll.getCastSpeed(), null);
            var offX: Float = -inf.radius + 1.0;
            while (inf.radius >= offX) {
                this._level.fx.landDirt(((this.cx + this.xr) * 24.0) + (this.dir * offX) * 24.0, (this.cy + this.yr) * 24.0, true);
                offX += 1.0;
            }
            this._level.viewport.shakeS(0.0, 1.5, 0.6);
            return;
        };
        this.roll.dynOnTouchEntity = (e) -> {
            var absDiff: Float;
            var left: Int;
            var hit: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
            if (hit.isSuccess()) {
                e.bump((e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), -0.2, null);
            } else {
                if (hit.hitResult == HitResult.Block) {
                    var value2: Float = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float) * 0.5;
                    if (e.life > 0 && !e.destroyed) {
                        var fastSpot: Int = (value2 > 0.0 ? 1 : -1);
                        var value3: Float = 0.5 + (e.dx + e.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
                        if (e.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var eCellX: Float = e.cx + e.xr;
                            if (fastSpot == -1) {
                                left = e.get_pf().left;
                            } else {
                                var pf: Platform = e.get_pf();
                                left = pf.left + pf.wid - 1 + 1;
                            }
                            var diff: Float = eCellX - left;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        if (value3 < absDiff) {
                            e.bump(value2, -0.2, true);
                        }
                    }
                }
            }
            return;
        };
        this.roll.dynOnInterrupt = function(r: Float) {
            if (this.aTarget == null) {
                this.spr.get_anim().play("atkBIdle", null, null);
            }
        };
        var destX: Float = 0.0;
        var destY: Float = 0.0;
        var peakY: Float = 0.0;
        var inf3: Data.Mob_skill = super.getOldSkillInfos("jump");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk.addFrontRect(cast(inf3.props.distance, Float), 3.0, null, null, null);
        atk.canUse = () -> !this.moveBlocked();
        atk.dynOnChargeStart = () -> {
            this.spr.get_anim().play("loadAtkA", null, null).loop(null).setSpeed(cast(inf3.chargeAnimSpd, Float));
            atk.playChargeSfx(null, null);
            return;
        };
        atk.dynOnAnnounce = () -> {
            var destCX: Int;
            var destCY: Int;
            var levelMap2: LevelMap;
            var aTarget2: Entity = this.aTarget;
            destX = (aTarget2.cx + aTarget2.xr) * 24.0;
            var aTarget3: Entity = this.aTarget;
            destY = (aTarget3.cy + aTarget3.yr) * 24.0;
            var aTarget4: Entity = this.aTarget;
            peakY = (aTarget4.cy + aTarget4.yr) * 24.0 - (cast(inf3.props.height, Float) + 0.5) * 24.0;
            this.jumpX = (this.cx + this.xr) * 24.0;
            this.jumpY = (this.cy + this.yr) * 24.0;
            var value6: Float = destX / 24.0;
            if (value6 >= 0.0) {
                destCX = Std.int(value6);
            } else {
                var value7: Int = Std.int(value6);
                destCX = (value6 == value7 ? value7 : value7 - 1);
            }
            var value8: Float = destY / 24.0;
            if (value8 >= 0.0) {
                destCY = Std.int(value8);
            } else {
                var value9: Int = Std.int(value8);
                destCY = (value8 == value9 ? value9 : value9 - 1);
            }
            levelMap2 = this.getLevelMap();
            var groundY: Int = levelMap2.getGroundY(destCX, destCY);
            if (levelMap2.platformGrid[destCX + groundY * levelMap2.wid] == null) {
                atk.interrupt();
            }
            return;
        };
        atk.dynOnChargeComplete = function(): (Void -> Void) {
            var play: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null);
            play.setSpeed(cast(inf3.chargeAnimSpd, Float));
            play.stopOnLastFrame();
            this.setDepth(Const.DP_FOREGROUND);
            var duration: Null<Float> = inf3.props.duration;
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("jumping", cast(duration, Float) * this.cd.baseFps, false);
            this.jumping = true;
            this.lockAiS(cast(duration, Float));
            this.disableRepellingForS(cast(duration, Float), true);
            this.setAffectS(5, cast(duration, Float));
            this.setAffectS(4, cast(duration, Float));
            var tweens: Array<Tween> = this.tweens;
            var _tween: Tween = this.tw.createS(this.jumpX, destX, TType.TLinear, cast(duration, Float));
            tweens.push(_tween);
            _tween = this.tw.createS(this.jumpY, peakY, TType.TBurnIn, cast(duration, Float) / 2.0);
            var jumpYtw: Tween = _tween;
            this.tweens.push(_tween);
            return _tween.onEnd = function(): (Void -> Void) {
                var play: AnimManager = this.spr.get_anim().play("flip", null, null);
                play.setSpeed(1.5);
                play.stopOnLastFrame();
                var value10: Float = destX / 24.0;
                var landCX: Int;
                if (value10 >= 0.0) {
                    landCX = Std.int(value10);
                } else {
                    var value11: Int = Std.int(value10);
                    landCX = (value10 == value11 ? value11 : value11 - 1);
                }
                var value12: Float = destY / 24.0;
                var value13: Int;
                if (value12 >= 0.0) {
                    value13 = Std.int(value12);
                } else {
                    var value14: Int = Std.int(value12);
                    value13 = (value12 == value14 ? value14 : value14 - 1);
                }
                var landCY: Int = value13;
                var levelMap4: LevelMap = this.getLevelMap();
                var groundY: Int = levelMap4.getGroundY(landCX, landCY - 1);
                var pfBeneath: Platform = levelMap4.platformGrid[landCX + groundY * levelMap4.wid];
                if (pfBeneath != null) {
                    landCY = pfBeneath.walkY;
                }
                this._level.fx.attackAnnounceFree(landCX * 24, (landCY + 1) * 24, null);
                atk.playReleaseSfx(null, null);
                var _tween: Tween = this.tw.createS(this.jumpY, landCY * 24, TType.TBurnOut, cast(duration, Float) / 2.0);
                var landtw: Tween = _tween;
                this.tweens.push(_tween);
                return _tween.onEnd = function(): Void {
                    var levelMap3: LevelMap = this.getLevelMap();
                    var cx2: Int = this.cx;
                    var groundY: Int = levelMap3.getGroundY(cx2, this.cy);
                    var pfBeneath: Platform = levelMap3.platformGrid[cx2 + groundY * levelMap3.wid];
                    if (pfBeneath != null) {
                        landCY = pfBeneath.walkY;
                    } else {
                        var levelMap: LevelMap = this.getLevelMap();
                        var cx4: Int = this.cx;
                        if ((cx4 >= 0 && cx4 < levelMap.wid && landCY >= 0 && landCY < levelMap.hei ? levelMap.collisions[cx4 + landCY * levelMap.wid] & 1 != 0 : true)) {
                            for (ty in this.cy...landCY) {
                                var levelMap5: LevelMap = this.getLevelMap();
                                var cx3: Int = this.cx;
                                if (!(cx3 >= 0 && cx3 < levelMap5.wid && ty >= 0 && ty < levelMap5.hei ? levelMap5.collisions[cx3 + ty * levelMap5.wid] & 1 != 0 : true)) {
                                    landCY = ty;
                                }
                            }
                        }
                    }
                    this.setAffectS(63, 0.2);
                    this.setPosCase(this.cx, landCY, null, null);
                    this.jumping = false;
                    this._level.fx.verticalDash(this, -1, 2654423, 20);
                    this._level.fx.playEnmAnim("fxFatZombieAtkA/fxFatZombieAtkA", (this.cx + this.xr) * 24.0 + this.dir * 1.0 * 24.0, (this.cy + this.yr) * 24.0, this.dir, null, null, null);
                    var offX: Float = -inf3.radius + 1.0;
                    while (inf3.radius >= offX) {
                        this._level.fx.landDirt((((this.cx + this.xr) * 24.0) + this.dir * offX * 24.0), (this.cy + this.yr) * 24.0, true);
                        offX += 1.0;
                    }
                    this._level.viewport.shakeS(0.0, 2.5, 0.8);
                    atk.playHitSfx(null, null);
                    var e: tool.Team.TeamIterator;
                    if (this._team == null) {
                        e = null;
                    } else {
                        var team: tool.Team = this._team;
                        e = team.opponentsIterator.reset(team);
                    }
                    while (e.hasNext()) {
                        var e: Entity = e.next();
                        var dist: Float;
                        if (e == null) {
                            dist = 99999.0;
                        } else {
                            var rtX = ((this.cx + this.xr) * 24.0);
                            var rtY = (((this.cy + this.yr) * 24.0) - this.hei * 0.5);
                            var rtEX = ((e.cx + e.xr) * 24.0);
                            var rtEY = ((e.cy + e.yr) * 24.0) - (e.hei * 0.5);
                            dist = Math.sqrt((rtX - rtEX) * (rtX - rtEX) + (rtY - rtEY) * (rtY - rtEY));
                        }
                        var flag: Bool;
                        if (inf3.radius * 24.0 >= dist) {
                            flag = this.sightCheck(e);
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            var this3: en.mob.FatZombie = this;
                            var inf2: Data.Mob_skill = inf3;
                            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this3, inf2.power, null);
                            a.addTag(7);
                            tool.atk.AttackUtils.hit(a, e);
                            if (a.isSuccess()) {
                                e.bump(cast(inf3.props.bump, Float) * (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)), -0.2, null);
                            }
                        }
                    }
                    this.setDepth(Const.DP_ROOM_MAIN);
                    this.spr.get_anim().play(inf3.execAnim, null, null).setSpeed(cast(inf3.execAnimSpd, Float)).onEnd(() -> this.spr.get_anim().stopWithStateAnims());
                    this.queueAttack(this.roll, false, null);
                    this.tweens.resize(0);
                };
            };
        };
    }

    public override function fixedUpdate(): Void {
        if (this.spr.groupName == "walk" && this.spr.frame == 0 || this.spr.frame >= 18 && this.spr.frame <= 22 || this.spr.frame >= 37 && this.spr.frame <= 40) {
            this.dx = 0.0;
        }
        super.fixedUpdate();
        if (this.cd.has("jumping")) {
            this.cx = Std.int(this.jumpX / 24.0);
            this.cy = Std.int(this.jumpY / 24.0);
            this.xr = (this.jumpX - this.cx * 24) / 24.0;
            this.yr = (this.jumpY - this.cy * 24) / 24.0;
        }
        if (this.spr.groupName == "atkB" && this.atkFrames != null && this.atkFrames.remove(this.spr.frame)) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity = e.next();
                if (this.roll.getTouchingAreaFor(e2) != null) {
                    this.roll.dynOnTouchEntity(e2);
                }
            }
        }
    }

    public override function onReload(): Void {
        super.onReload();
        if (this.jumping) {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("jumping");
            var cx2: Int = this.cx;
            var levelMap: LevelMap = this.getLevelMap();
            super.setPosCase(cx2, levelMap.getGroundY(this.cx, this.cy), null, null);
            super.removeAllAffects(63);
            this.jumping = false;
        }
    }

    public override function beforeTryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Void {
        super.beforeTryToPreventDeath(a, prevLife);
        var h: en.Hero = this._level.game.hero;
        if (a.hasTag(26) && !this._level.game.user.itemMeta.hasRevealedItem("Guacamelee") && !this._level.game.hero.hasBlueprint("Guacamelee")) {
            this._level.game.user.itemMeta.unlockItem("Guacamelee");
            this._level.game.log.blueprint("Guacamelee", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.4);
            Boot.ME.slowMo(1.0, 0.4, true, null);
            this._level.fx.dust((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 48.0, 60, 16767770);
            var value: Null<Float> = 0.2;
            var value2: Null<Float> = cast 1;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this._level.fx.customMask(16767770, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        }
    }

    public override function destroy(): Void {
        for (tw in this.tweens) {
            tw.endWithoutCallbacks();
        }
        this.tweens.resize(0);
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.FatZombie.__eclids;
    }
}
