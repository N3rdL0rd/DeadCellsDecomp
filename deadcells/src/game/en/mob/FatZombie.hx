// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_12972;
import tool.Cooldown.__ClosureCtx_12976;
import tool.Cooldown.__ClosureCtx_12979;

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
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/FatZombie.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/FatZombie0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value = ["idle", "walk"];
        var list: Array<String> = ["atkA"];
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "idleLoadAtkA", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var value2 = ["atkB", "loadAtkB", "atkAStomp"];
        var list2: Array<String> = ["idle", "walk"];
        for (item3 in value2) {
            for (item4 in list2) {
                anim2.registerTransition(item3, item4, "atkBIdle", 1.0, false, null);
            }
        }
        var anim3: AnimManager = this.spr.get_anim();
        var value3 = ["stun", "atkAStomp"];
        var list3: Array<String> = ["loadAtkB"];
        for (item5 in value3) {
            for (item6 in list3) {
                anim3.registerTransition(item5, item6, "stunLoadAtkB", 1.0, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.tweens = new Array();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("rollUp");
        this.roll = super.createOldMobSkill(inf);
        this.roll.addSurroundingCircle(inf.radius, 12.0);
        this.roll.dynOnChargeStart = function(): Array<Int> {
            var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            this.roll.playChargeSfx(null, null);
            return this.atkFrames = [4, 8, 12];
        };
        this.roll.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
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
        this.roll.dynOnTouchEntity = (this_) -> {
            var value: Float;
            var left: Int;
            var hit: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            if (hit.isSuccess()) {
                this_.bump((this_ == null ? this.dir : ((this.cx + this.xr) * 24.0 > (this_.cx + this_.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), -0.2, null);
            } else {
                if (hit.hitResult == HitResult.Block) {
                    var value2: Float = (this_ == null ? this.dir : ((this.cx + this.xr) * 24.0 > (this_.cx + this_.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float) * 0.5;
                    if (this_.life > 0 && !this_.destroyed) {
                        var fastSpot: Int = (value2 > 0.0 ? 1 : -1);
                        var value3: Float = 0.5 + (this_.dx + this_.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
                        if (this_.get_pf() == null) {
                            value = 0.0;
                        } else {
                            var value4: Float = this_.cx + this_.xr;
                            if (fastSpot == -1) {
                                left = this_.get_pf().left;
                            } else {
                                var pf: Platform = this_.get_pf();
                                left = pf.left + pf.wid - 1 + 1;
                            }
                            var value5: Float = value4 - left;
                            value = (value5 < 0.0 ? -value5 : value5);
                        }
                        if (value3 < value) {
                            this_.bump(value2, -0.2, true);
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
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk.addFrontRect(cast(inf1.props.distance, Float), 3.0, null, null, null);
        atk.canUse = () -> !this.moveBlocked();
        atk.dynOnChargeStart = () -> {
            var loop: AnimManager = this.spr.get_anim().play("loadAtkA", null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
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
            peakY = (aTarget4.cy + aTarget4.yr) * 24.0 - (cast(inf1.props.height, Float) + 0.5) * 24.0;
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
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var groundY: Int = levelMap2.getGroundY(destCX, destCY);
            if (levelMap2.platformGrid[destCX + groundY * levelMap2.wid] == null) {
                atk.interrupt();
            }
            return;
        };
        atk.dynOnChargeComplete = function(): (Void -> Void) {
            var play: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
            play.stopOnLastFrame();
            this.setDepth(Const.DP_FOREGROUND);
            var duration: Null<Float> = inf1.props.duration;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1226833920, cast(duration, Float) * this.cd.baseFps, false);
            this.jumping = true;
            this.lockAiS(cast(duration, Float));
            this.disableRepellingForS(cast(duration, Float), true);
            this.setAffectS(5, cast(duration, Float));
            this.setAffectS(4, cast(duration, Float));
            var tweens: Array<Tween> = this.tweens;
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.jumpX; }, function(rtValue: Dynamic): Void { this.jumpX = cast(rtValue, Float); }, null, destX, TType.TLinear, cast(duration, Float) * 1000.0);
            tweens.push(_tween);
            var tw3: Tweenie = this.tw;
            _tween = tw3.create_(function(): Dynamic { return this.jumpY; }, function(rtValue: Dynamic): Void { this.jumpY = cast(rtValue, Float); }, null, peakY, TType.TBurnIn, cast(duration, Float) / 2.0 * 1000.0);
            var jumpYtw: Tween = _tween;
            this.tweens.push(_tween);
            return _tween.onEnd = function(): (Void -> Void) {
                var play: AnimManager = this.spr.get_anim().play("flip", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 1.5;
                }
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
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var groundY: Int = levelMap4.getGroundY(landCX, landCY - 1);
                var pfBeneath: Platform = levelMap4.platformGrid[landCX + groundY * levelMap4.wid];
                if (pfBeneath != null) {
                    landCY = pfBeneath.walkY;
                }
                this._level.fx.attackAnnounceFree(landCX * 24, (landCY + 1) * 24, null);
                atk.playReleaseSfx(null, null);
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.jumpY; }, function(rtValue: Dynamic): Void { this.jumpY = cast(rtValue, Float); }, null, landCY * 24, TType.TBurnOut, cast(duration, Float) / 2.0 * 1000.0);
                var landtw: Tween = _tween;
                this.tweens.push(_tween);
                return _tween.onEnd = function(): Void {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var groundY: Int = levelMap3.getGroundY(cx2, this.cy);
                    var pfBeneath: Platform = levelMap3.platformGrid[cx2 + groundY * levelMap3.wid];
                    if (pfBeneath != null) {
                        landCY = pfBeneath.walkY;
                    } else {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var cx4: Int = this.cx;
                        if ((cx4 >= 0 && cx4 < levelMap.wid && landCY >= 0 && landCY < levelMap.hei ? levelMap.collisions[cx4 + landCY * levelMap.wid] & 1 != 0 : true)) {
                            for (ty in this.cy...landCY) {
                                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                                var cx3: Int;
                                cx3 = this.cx;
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
                    var offX: Float = -inf1.radius + 1.0;
                    while (inf1.radius >= offX) {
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
                        var e1: Entity = e.next();
                        var value15: Float;
                        if (e1 == null) {
                            value15 = 99999.0;
                        } else {
                            var rtX = ((this.cx + this.xr) * 24.0);
                            var rtY = (((this.cy + this.yr) * 24.0) - this.hei * 0.5);
                            var rtEX = ((e1.cx + e1.xr) * 24.0);
                            var rtEY = ((e1.cy + e1.yr) * 24.0) - (e1.hei * 0.5);
                            value15 = Math.sqrt((rtX - rtEX) * (rtX - rtEX) + (rtY - rtEY) * (rtY - rtEY));
                        }
                        var flag: Bool;
                        if (inf1.radius * 24.0 >= value15) {
                            var rtOneWay:Bool = false;
                            var rtSpot:Null<Int> = null;
                            var this2: Entity = this;
                            var flag2: Bool;
                            if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                                var e1Cx3: Int;
                                e1Cx3 = e1.cx;
                                var e1Cy3: Int;
                                e1Cy3 = e1.cy;
                                if (e1Cx3 >= 0 && e1Cx3 < levelMap6.wid && e1Cy3 >= 0 && e1Cy3 < levelMap6.hei) {
                                    flag2 = levelMap6.collisions[e1Cx3 + e1Cy3 * levelMap6.wid] & 1 != 0;
                                } else {
                                    flag2 = true;
                                }
                            } else { flag2 = false; }
                            if (flag2) {
                                flag = this.sightCheckCase((e1.cx - 1), e1.cy, (null : Null<Int>)) || this.sightCheckCase((e1.cx + 1), e1.cy, (null : Null<Int>));
                            } else {
                                var value16 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                var value17 = Std.int((((this.cy + this.yr) * 24.0) - this.hei * 0.5) / 24.0);
                                var value18 = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                var value19 = Std.int((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) / 24.0);
                                if (rtSpot != null) {
                                    var value20: Int;
                                    value20 = value16;
                                    var value21: Int;
                                    value21 = value17;
                                    var value22: Int;
                                    value22 = value18;
                                    var value23: Int;
                                    value23 = value19;
                                    var levelMap7: LevelMap = (this2._level == null ? null : this2._level.map);
                                    var levelMap8: LevelMap;
                                    var flag3: Bool;
                                    if (!(value16 >= 0 && value16 < levelMap7.wid && value17 >= 0 && value17 < levelMap7.hei) || (value16 >= 0 && value16 < levelMap7.wid && value17 >= 0 && value17 < levelMap7.hei ? levelMap7.collisions[value16 + value17 * levelMap7.wid] & 1 != 0 : true) && levelMap7.collisions[value16 + value17 * levelMap7.wid] & 4 == 0) {
                                        if (rtOneWay) {
                                            if (this2._level == null) {
                                                levelMap8 = null;
                                            } else {
                                                levelMap8 = this2._level.map;
                                            }
                                            if (value16 >= 0 && value16 < levelMap8.wid && value17 >= 0 && value17 < levelMap8.hei) {
                                                if (levelMap8.collisions[value16 + value17 * levelMap8.wid] & 8 != 0) {
                                                    if (levelMap8.hasColl(value16, value17 + 1)) {
                                                        var rtIndex = value17 - 1;
                                                        flag3 = value16 >= 0 && value16 < levelMap8.wid && rtIndex >= 0 && rtIndex < levelMap8.hei && levelMap8.collisions[value16 + (rtIndex) * levelMap8.wid] & 512 != 0;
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
                                            flag3 = false;
                                        }
                                    } else {
                                        flag3 = true;
                                    }
                                    var flag4: Bool;
                                    if (!flag3) {
                                        var levelMap9: LevelMap = (this2._level == null ? null : this2._level.map);
                                        var rtSpot2: Int;
                                        rtSpot2 = cast(rtSpot, Int);
                                        var wid7: Int;
                                        var n: Int;
                                        n = value16 + value17 * levelMap9.wid;
                                        if (n >= levelMap9.fastSpots.length) {
                                            flag4 = false;
                                        } else {
                                            var fastSpots2: Array<Dynamic>;
                                            var fastSpot: SpotFlags;
                                            fastSpot = levelMap9.fastSpots[n];
                                            if (fastSpot != null && (rtSpot2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtSpot2 != 0) { flag4 = true; } else { flag4 = false; }
                                        }
                                    } else {
                                        flag4 = true;
                                    }
                                    var flag5: Bool;
                                    if (flag4) {
                                        var levelMap10: LevelMap = (this2._level == null ? null : this2._level.map);
                                        var levelMap11: LevelMap;
                                        var flag6: Bool;
                                        if (!(value18 >= 0 && value18 < levelMap10.wid && value19 >= 0 && value19 < levelMap10.hei) || (value18 >= 0 && value18 < levelMap10.wid && value19 >= 0 && value19 < levelMap10.hei ? levelMap10.collisions[value18 + value19 * levelMap10.wid] & 1 != 0 : true) && levelMap10.collisions[value18 + value19 * levelMap10.wid] & 4 == 0) {
                                            if (rtOneWay) {
                                                if (this2._level == null) {
                                                    levelMap11 = null;
                                                } else {
                                                    levelMap11 = this2._level.map;
                                                }
                                                if (value18 >= 0 && value18 < levelMap11.wid && value19 >= 0 && value19 < levelMap11.hei) {
                                                    if (levelMap11.collisions[value18 + value19 * levelMap11.wid] & 8 != 0) {
                                                        if (levelMap11.hasColl(value18, value19 + 1)) {
                                                            var rtIndex = value19 - 1;
                                                            flag6 = value18 >= 0 && value18 < levelMap11.wid && rtIndex >= 0 && rtIndex < levelMap11.hei && levelMap11.collisions[value18 + (rtIndex) * levelMap11.wid] & 512 != 0;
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
                                                flag6 = false;
                                            }
                                        } else {
                                            flag6 = true;
                                        }
                                        var flag7: Bool;
                                        if (!flag6) {
                                            var levelMap12: LevelMap = (this2._level == null ? null : this2._level.map);
                                            var rtSpot3: Int;
                                            rtSpot3 = cast(rtSpot, Int);
                                            var wid10: Int;
                                            var n2: Int;
                                            n2 = value18 + value19 * levelMap12.wid;
                                            if (n2 >= levelMap12.fastSpots.length) {
                                                flag7 = false;
                                            } else {
                                                var fastSpots3: Array<Dynamic>;
                                                var fastSpot2: SpotFlags;
                                                fastSpot2 = levelMap12.fastSpots[n2];
                                                if (fastSpot2 != null && (rtSpot3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtSpot3 != 0) { flag7 = true; } else { flag7 = false; }
                                            }
                                        } else {
                                            flag7 = true;
                                        }
                                        flag5 = !flag7;
                                    } else {
                                        flag5 = true;
                                    }
                                    if (flag5) {
                                        flag = false;
                                    } else {
                                        var n3: Int;
                                        n3 = value19 - value17;
                                        var n4: Int;
                                        n4 = value18 - value16;
                                        var n5: Int;
                                        n5 = (n3 < 0 ? -n3 : n3);
                                        var n6: Int;
                                        n6 = (n4 < 0 ? -n4 : n4);
                                        var flag8: Bool;
                                        flag8 = n5 > n6;
                                        if (flag8) {
                                            value20 = value17;
                                            value21 = value16;
                                            value22 = value19;
                                            value23 = value18;
                                        }
                                        if (value22 < value20) {
                                            var value24: Int;
                                            value24 = value20;
                                            value20 = value22;
                                            value22 = value24;
                                            var value25: Int;
                                            value25 = value21;
                                            value21 = value23;
                                            value23 = value25;
                                        }
                                        var n7: Int;
                                        n7 = value22 - value20;
                                        var n8: Int;
                                        n8 = value23 - value21;
                                        var n9: Int;
                                        var n10: Int = (n8 < 0 ? -n8 : n8);
                                        n9 = Math.floor(n10);
                                        var n11: Int;
                                        n11 = Math.floor(n7 / 2.0);
                                        var value14: Int;
                                        value14 = value21;
                                        var n12: Int;
                                        n12 = (value21 < value23 ? 1 : -1);
                                        var flag9: Bool;
                                        flag9 = true;
                                        if (flag8) {
                                            var n13: Int;
                                            for (i in value20...(value22 + 1)) {
                                                var levelMap13: LevelMap = (this2._level == null ? null : this2._level.map);
                                                var levelMap14: LevelMap;
                                                var flag10: Bool;
                                                if (!(value14 >= 0 && value14 < levelMap13.wid && i >= 0 && i < levelMap13.hei) || (value14 >= 0 && value14 < levelMap13.wid && i >= 0 && i < levelMap13.hei ? levelMap13.collisions[value14 + i * levelMap13.wid] & 1 != 0 : true) && levelMap13.collisions[value14 + i * levelMap13.wid] & 4 == 0) {
                                                    if (rtOneWay) {
                                                        if (this2._level == null) {
                                                            levelMap14 = null;
                                                        } else {
                                                            levelMap14 = this2._level.map;
                                                        }
                                                        if (value14 >= 0 && value14 < levelMap14.wid && i >= 0 && i < levelMap14.hei) {
                                                            if (levelMap14.collisions[value14 + i * levelMap14.wid] & 8 != 0) {
                                                                if (levelMap14.hasColl(value14, i + 1)) {
                                                                    var rtIndex = i - 1;
                                                                    flag10 = value14 >= 0 && value14 < levelMap14.wid && rtIndex >= 0 && rtIndex < levelMap14.hei && levelMap14.collisions[value14 + (rtIndex) * levelMap14.wid] & 512 != 0;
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
                                                var flag11: Bool;
                                                if (!flag10) {
                                                    var levelMap15: LevelMap = (this2._level == null ? null : this2._level.map);
                                                    var rtSpot4: Int;
                                                    rtSpot4 = cast(rtSpot, Int);
                                                    var wid12: Int;
                                                    var n14: Int;
                                                    n14 = value14 + i * levelMap15.wid;
                                                    if (n14 >= levelMap15.fastSpots.length) {
                                                        flag11 = false;
                                                    } else {
                                                        var fastSpots4: Array<Dynamic>;
                                                        var fastSpot3: SpotFlags;
                                                        fastSpot3 = levelMap15.fastSpots[n14];
                                                        if (fastSpot3 != null && (rtSpot4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtSpot4 != 0) { flag11 = true; } else { flag11 = false; }
                                                    }
                                                } else {
                                                    flag11 = true;
                                                }
                                                if (!flag11) {
                                                    flag9 = false;
                                                    break;
                                                }
                                                var n15: Int;
                                                n15 = n11 - n9;
                                                n11 = n15;
                                                if (n15 < 0) {
                                                    value14 += n12;
                                                    n11 += n7;
                                                }
                                            }
                                        } else {
                                            var n16: Int;
                                            for (i2 in value20...(value22 + 1)) {
                                                var levelMap16: LevelMap = (this2._level == null ? null : this2._level.map);
                                                var levelMap17: LevelMap;
                                                var flag12: Bool;
                                                if (!(i2 >= 0 && i2 < levelMap16.wid && value14 >= 0 && value14 < levelMap16.hei) || (i2 >= 0 && i2 < levelMap16.wid && value14 >= 0 && value14 < levelMap16.hei ? levelMap16.collisions[i2 + value14 * levelMap16.wid] & 1 != 0 : true) && levelMap16.collisions[i2 + value14 * levelMap16.wid] & 4 == 0) {
                                                    if (rtOneWay) {
                                                        if (this2._level == null) {
                                                            levelMap17 = null;
                                                        } else {
                                                            levelMap17 = this2._level.map;
                                                        }
                                                        if (i2 >= 0 && i2 < levelMap17.wid && value14 >= 0 && value14 < levelMap17.hei) {
                                                            if (levelMap17.collisions[i2 + value14 * levelMap17.wid] & 8 != 0) {
                                                                if (levelMap17.hasColl(i2, value14 + 1)) {
                                                                    var rtIndex = value14 - 1;
                                                                    flag12 = i2 >= 0 && i2 < levelMap17.wid && rtIndex >= 0 && rtIndex < levelMap17.hei && levelMap17.collisions[i2 + (rtIndex) * levelMap17.wid] & 512 != 0;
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
                                                        flag12 = false;
                                                    }
                                                } else {
                                                    flag12 = true;
                                                }
                                                var flag13: Bool;
                                                if (!flag12) {
                                                    var levelMap18: LevelMap = (this2._level == null ? null : this2._level.map);
                                                    var rtSpot5: Int;
                                                    rtSpot5 = cast(rtSpot, Int);
                                                    var wid15: Int;
                                                    var n17: Int;
                                                    n17 = i2 + value14 * levelMap18.wid;
                                                    if (n17 >= levelMap18.fastSpots.length) {
                                                        flag13 = false;
                                                    } else {
                                                        var fastSpots5: Array<Dynamic>;
                                                        var fastSpot4: SpotFlags;
                                                        fastSpot4 = levelMap18.fastSpots[n17];
                                                        if (fastSpot4 != null && (rtSpot5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtSpot5 != 0) { flag13 = true; } else { flag13 = false; }
                                                    }
                                                } else {
                                                    flag13 = true;
                                                }
                                                if (!flag13) {
                                                    flag9 = false;
                                                    break;
                                                }
                                                var n18: Int;
                                                n18 = n11 - n9;
                                                n11 = n18;
                                                if (n18 < 0) {
                                                    value14 += n12;
                                                    n11 += n7;
                                                }
                                            }
                                        }
                                        flag = flag9;
                                    }
                                } else {
                                    var value26: Int;
                                    value26 = value16;
                                    var value27: Int;
                                    value27 = value17;
                                    var value28: Int;
                                    value28 = value18;
                                    var value29: Int;
                                    value29 = value19;
                                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtOneWay ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                    if (!(isPositionEmptyWithoutOneWay(value16, value17) && isPositionEmptyWithoutOneWay(value18, value19))) {
                                        flag = false;
                                    } else {
                                        var n19: Int;
                                        n19 = value19 - value17;
                                        var n20: Int;
                                        n20 = value18 - value16;
                                        var n21: Int;
                                        n21 = (n19 < 0 ? -n19 : n19);
                                        var n22: Int;
                                        n22 = (n20 < 0 ? -n20 : n20);
                                        var flag14: Bool;
                                        flag14 = n21 > n22;
                                        if (flag14) {
                                            value26 = value17;
                                            value27 = value16;
                                            value28 = value19;
                                            value29 = value18;
                                        }
                                        if (value28 < value26) {
                                            var value30: Int;
                                            value30 = value26;
                                            value26 = value28;
                                            value28 = value30;
                                            var value31: Int;
                                            value31 = value27;
                                            value27 = value29;
                                            value29 = value31;
                                        }
                                        var n23: Int;
                                        n23 = value28 - value26;
                                        var n24: Int;
                                        n24 = value29 - value27;
                                        var n25: Int;
                                        var n26: Int = (n24 < 0 ? -n24 : n24);
                                        n25 = Math.floor(n26);
                                        var n27: Int;
                                        n27 = Math.floor(n23 / 2.0);
                                        var value32: Int;
                                        value32 = value27;
                                        var n28: Int;
                                        n28 = (value27 < value29 ? 1 : -1);
                                        var flag15: Bool;
                                        flag15 = true;
                                        if (flag14) {
                                            var n29: Int;
                                            for (i3 in value26...(value28 + 1)) {
                                                if (!isPositionEmptyWithoutOneWay(value32, i3)) {
                                                    flag15 = false;
                                                    break;
                                                }
                                                var n30: Int;
                                                n30 = n27 - n25;
                                                n27 = n30;
                                                if (n30 < 0) {
                                                    value32 += n28;
                                                    n27 += n23;
                                                }
                                            }
                                        } else {
                                            var n31: Int;
                                            for (i4 in value26...(value28 + 1)) {
                                                if (!isPositionEmptyWithoutOneWay(i4, value32)) {
                                                    flag15 = false;
                                                    break;
                                                }
                                                var n32: Int;
                                                n32 = n27 - n25;
                                                n27 = n32;
                                                if (n32 < 0) {
                                                    value32 += n28;
                                                    n27 += n23;
                                                }
                                            }
                                        }
                                        flag = flag15;
                                    }
                                }
                            }
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            var this3: en.mob.FatZombie = this;
                            var inf2: Rows.MobSkillRow = inf1;
                            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this3, inf2.power, null);
                            a.addTag(7);
                            tool.atk.AttackUtils.hit(a, e1);
                            if (a.isSuccess()) {
                                e1.bump(cast(inf1.props.bump, Float) * (e1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)), -0.2, null);
                            }
                        }
                    }
                    this.setDepth(Const.DP_ROOM_MAIN);
                    var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
                    }
                    play.onEnd(() -> this.spr.get_anim().stopWithStateAnims());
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
        if (this.cd.fastCheck.exists(1226833920)) {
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
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                if (this.roll.getTouchingAreaFor(e1) != null) {
                    this.roll.dynOnTouchEntity(e1);
                }
            }
        }
    }

    public override function onReload(): Void {
        super.onReload();
        if (this.jumping) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            var cx2: Int = this.cx;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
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
