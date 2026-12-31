// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13472;
import tool.Cooldown.__ClosureCtx_13483;

class Mimic extends en.Mob {
    public static var __eclids: Array<Int> = [16616, 32068, 38538];

    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var explode: tool.skill.OldMobSkill;
    public var hideSpr: HSprite;
    public var spikesInf: Rows.MobSkillRow;
    public var explodeInf: Rows.MobSkillRow;
    public var spikes: tool.skill.OldMobSkill;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var sfxBip: hxd.res.Sound;
    public var sfxAppear: hxd.res.Sound;
    public var shouldExplode: Bool;
    public var hasAppearFxBeenPlayed: Bool = false;
    public var angleSign: Int = 1;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Mimic", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.shouldExplode = false;
        super.hide(0.5);
        for (barrel in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51275) : Array<en.inter.ExplosiveBarrel>)) {
            if (barrel.cy != this.cy || this.cx < barrel.cx - 1 || barrel.cx + 1 < this.cx) {
                continue;
            }
            var dir: Int;
            dir = (this.cx - barrel.cx > 0 ? 1 : -1);
            var newX: Int;
            newX = barrel.cx + dir * 2;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n: Int;
            n = this.cy + 1;
            var flag: Bool;
            if (levelMap.hasColl(newX, n)) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cy2: Int;
                cy2 = this.cy;
                flag = !(levelMap2.hasColl(newX, cy2));
            } else {
                flag = false;
            }
            if (flag) {
                super.setPosCase(newX, this.cy, null, null);
            } else {
                newX = barrel.cx - dir * 2;
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var n2: Int;
                n2 = this.cy + 1;
                var flag2: Bool;
                if (levelMap3.hasColl(newX, n2)) {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var cy3: Int;
                    cy3 = this.cy;
                    flag2 = !(levelMap4.hasColl(newX, cy3));
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    super.setPosCase(newX, this.cy, null, null);
                }
            }
        }
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Mimic {
        var e: en.mob.Mimic = new en.mob.Mimic(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.sfxBip = hxd.Res.load("sfx/enm/enm_mimic_bip.wav").toSound();
        this.sfxAppear = hxd.Res.load("sfx/enm/enm_mimic_appear.wav").toSound();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get3: SpriteLib = Assets.lib.get("atlas/Mimic.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Mimic0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jumpLoop", 20, null, function(): Bool {
            if (!this.cd.fastCheck.exists(73400320)) {
                return false;
            }
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(73400320);
            var frames: Float = (get2 == null ? 0.0 : get2.frames);
            return frames / this.cd.baseFps >= 0.1;
        });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
            var get3: LevelMap;
            var levelMap: LevelMap;
            var arg0Yr: Float;
            var levelMap2: LevelMap;
            var groundYr: Float;
            var flag: Bool;
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (this._level != null) {
                if (this._level == null) {
                    get3 = null;
                } else {
                    get3 = this._level.map;
                }
                if (get3 != null) {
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
            var get3: LevelMap;
            var levelMap: LevelMap;
            var arg0Yr: Float;
            var levelMap2: LevelMap;
            var groundYr: Float;
            var flag: Bool;
            var levelMap3: LevelMap;
            if (this._level != null) {
                if (this._level == null) {
                    get3 = null;
                } else {
                    get3 = this._level.map;
                }
                if (get3 != null) {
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
        this.spr.get_anim().registerStateAnim("run", 5, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleLoadJump", cast 1, null, null);
        if (this.hidden) {
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 1.0;
            var smoothSprite = null;
            var parentSprite: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "mimic_hidden", 0, parentSprite);
            if (parentSprite != null) {
                parentSprite.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (smoothSprite != null) {
                hSprite.smooth = smoothSprite;
            }
            this.hideSpr = hSprite;
            this._level.lDisp.applyLayerConf(this.hideSpr, "MainBackProps");
            this._level.scroller.addChildAt(this.hideSpr, Const.DP_ROOM_MAIN_BACK);
            var hideSpr: HSprite = this.hideSpr;
            hideSpr.x = (this.cx + this.xr) * 24.0;
            hideSpr.y = (this.cy + this.yr) * 24.0;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, this.hideSpr);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("self-destroy");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        return play;
    };
        atk.dynOnCharging = function(t: Float) {
        var d: Float = 0.5 * (1.0 - t);
        t -= 1.0;
        this.sprScaleX = this.sprScaleY = 1.0 + 0.2 * (1.0 + t * t * t);
        this.updateEnrageEffects(0.025);
    };
        atk.dynOnExecute = function(value: Float): Void {
            atk.playReleaseSfx(null, null);
            this._level.viewport.shakeS(1.0, 1.0, 0.5);
            this.markAsSuicided();
            this.kill();
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                var flag: Bool;
                if (e1.canBeHitBy(this)) {
                    var value2: Float;
                    if (e1 == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        if (e1 == null) {
                            value3 = 99999.0;
                        } else {
                            var footK: Float = 0.020833333333333332;
                            var dxx: Float = this.cx + this.xr - (e1.cx + e1.xr);
                            var dyy: Float = this.cy + this.yr - footK * this.hei - (e1.cy + e1.yr - footK * e1.hei);
                            value3 = dxx * dxx + dyy * dyy;
                        }
                        value2 = Math.sqrt(value3);
                    }
                    var inf2: Rows.MobSkillRow = inf;
                    flag = value2 <= cast(inf2.props.distance, Float);
                } else {
                    flag = false;
                }
                var sightCheckCase: Bool;
                if (flag) {
                    var pickFlag: Bool = false;
                    var pickLimit: Null<Int> = null;
                    var this2: Entity = this;
                    if ((Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) && ((this._level == null ? null : this._level.map)).hasColl(e1.cx, e1.cy)) {
                        sightCheckCase = (!(this.sightCheckCase((e1.cx - 1), e1.cy, (null : Null<Int>))) ? this.sightCheckCase((e1.cx + 1), e1.cy, (null : Null<Int>)) : true);
                    } else {
                        var n: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var n2: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var n3: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                        var n4: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n5: Int;
                            n5 = n;
                            var n6: Int;
                            n6 = n2;
                            var n7: Int;
                            n7 = n3;
                            var n8: Int;
                            n8 = n4;
                            var levelMap: LevelMap = (this2._level == null ? null : this2._level.map);
                            var flag2: Bool = n >= 0 && n < levelMap.wid && n2 >= 0 && n2 < levelMap.hei && (!(levelMap.hasColl(n, n2)) || levelMap.collisions[n + n2 * levelMap.wid] & 4 != 0) || pickFlag && ({ var levelMap2: LevelMap = (this2._level == null ? null : this2._level.map); n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei && (levelMap2.collisions[n + n2 * levelMap2.wid] & 8 != 0 && (!(levelMap2.hasColl(n, n2 + 1)) || ({ var probeY: Int = n2 - 1; n >= 0 && n < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[n + probeY * levelMap2.wid] & 512 != 0; }))); });
                            var flag3: Bool;
                            if (!flag2) {
                                var levelMap3: LevelMap = (this2._level == null ? null : this2._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var wid6: Int;
                                var n9: Int;
                                n9 = n + n2 * levelMap3.wid;
                                if (n9 >= levelMap3.fastSpots.length) {
                                    flag3 = false;
                                } else {
                                    var fastSpots2: Array<Dynamic>;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap3.fastSpots[n9];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag3 = true; } else { flag3 = false; }
                                }
                            } else {
                                flag3 = true;
                            }
                            var flag4: Bool;
                            if (flag3) {
                                var levelMap4: LevelMap = (this2._level == null ? null : this2._level.map);
                                var flag5: Bool = n3 >= 0 && n3 < levelMap4.wid && n4 >= 0 && n4 < levelMap4.hei && (!(levelMap4.hasColl(n3, n4)) || levelMap4.collisions[n3 + n4 * levelMap4.wid] & 4 != 0) || pickFlag && ({ var levelMap5: LevelMap = (this2._level == null ? null : this2._level.map); n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei && (levelMap5.collisions[n3 + n4 * levelMap5.wid] & 8 != 0 && (!(levelMap5.hasColl(n3, n4 + 1)) || ({ var probeY: Int = n4 - 1; n3 >= 0 && n3 < levelMap5.wid && probeY >= 0 && probeY < levelMap5.hei && levelMap5.collisions[n3 + probeY * levelMap5.wid] & 512 != 0; }))); });
                                var flag6: Bool;
                                if (!flag5) {
                                    var levelMap6: LevelMap = (this2._level == null ? null : this2._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    var n10: Int;
                                    n10 = n3 + n4 * levelMap6.wid;
                                    if (n10 >= levelMap6.fastSpots.length) {
                                        flag6 = false;
                                    } else {
                                        var fastSpots3: Array<Dynamic>;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap6.fastSpots[n10];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag6 = true; } else { flag6 = false; }
                                    }
                                } else {
                                    flag6 = true;
                                }
                                flag4 = !flag6;
                            } else {
                                flag4 = true;
                            }
                            if (flag4) {
                                sightCheckCase = false;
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
                                    var swapA: Int = n5;
                                    n5 = n7;
                                    n7 = swapA;
                                    var swapB: Int = n6;
                                    n6 = n8;
                                    n8 = swapB;
                                }
                                var n15: Int;
                                n15 = n7 - n5;
                                var n16: Int;
                                n16 = n8 - n6;
                                var n17: Int;
                                n17 = Math.floor((((n16 < 0 ? -n16 : n16) : Int)));
                                var n18: Int;
                                n18 = Math.floor(n15 / 2.0);
                                var n19: Int;
                                n19 = n6;
                                var n20: Int;
                                n20 = (n6 < n8 ? 1 : -1);
                                var flag8: Bool;
                                flag8 = true;
                                if (flag7) {
                                    for (i in n5...(n7 + 1)) {
                                        var levelMap7: LevelMap = (this2._level == null ? null : this2._level.map);
                                        var flag9: Bool = n19 >= 0 && n19 < levelMap7.wid && i >= 0 && i < levelMap7.hei && (!(levelMap7.hasColl(n19, i)) || levelMap7.collisions[n19 + i * levelMap7.wid] & 4 != 0) || pickFlag && ({ var levelMap8: LevelMap = (this2._level == null ? null : this2._level.map); n19 >= 0 && n19 < levelMap8.wid && i >= 0 && i < levelMap8.hei && (levelMap8.collisions[n19 + i * levelMap8.wid] & 8 != 0 && (!(levelMap8.hasColl(n19, i + 1)) || ({ var probeY: Int = i - 1; n19 >= 0 && n19 < levelMap8.wid && probeY >= 0 && probeY < levelMap8.hei && levelMap8.collisions[n19 + probeY * levelMap8.wid] & 512 != 0; }))); });
                                        var flag10: Bool;
                                        if (!flag9) {
                                            var levelMap9: LevelMap = (this2._level == null ? null : this2._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            var n21: Int;
                                            n21 = n19 + i * levelMap9.wid;
                                            if (n21 >= levelMap9.fastSpots.length) {
                                                flag10 = false;
                                            } else {
                                                var fastSpots4: Array<Dynamic>;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap9.fastSpots[n21];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                            }
                                        } else {
                                            flag10 = true;
                                        }
                                        if (!flag10) {
                                            flag8 = false;
                                            break;
                                        }
                                        var n22: Int;
                                        n22 = n18 - n17;
                                        n18 = n22;
                                        if (n22 < 0) {
                                            n19 += n20;
                                            n18 += n15;
                                        }
                                    }
                                } else {
                                    for (i2 in n5...(n7 + 1)) {
                                        var levelMap10: LevelMap = (this2._level == null ? null : this2._level.map);
                                        var flag11: Bool = i2 >= 0 && i2 < levelMap10.wid && n19 >= 0 && n19 < levelMap10.hei && (!(levelMap10.hasColl(i2, n19)) || levelMap10.collisions[i2 + n19 * levelMap10.wid] & 4 != 0) || pickFlag && ({ var levelMap11: LevelMap = (this2._level == null ? null : this2._level.map); i2 >= 0 && i2 < levelMap11.wid && n19 >= 0 && n19 < levelMap11.hei && (levelMap11.collisions[i2 + n19 * levelMap11.wid] & 8 != 0 && (!(levelMap11.hasColl(i2, n19 + 1)) || ({ var probeY: Int = n19 - 1; i2 >= 0 && i2 < levelMap11.wid && probeY >= 0 && probeY < levelMap11.hei && levelMap11.collisions[i2 + probeY * levelMap11.wid] & 512 != 0; }))); });
                                        var flag12: Bool;
                                        if (!flag11) {
                                            var levelMap12: LevelMap = (this2._level == null ? null : this2._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            var n23: Int;
                                            n23 = i2 + n19 * levelMap12.wid;
                                            if (n23 >= levelMap12.fastSpots.length) {
                                                flag12 = false;
                                            } else {
                                                var fastSpots5: Array<Dynamic>;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap12.fastSpots[n23];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                            }
                                        } else {
                                            flag12 = true;
                                        }
                                        if (!flag12) {
                                            flag8 = false;
                                            break;
                                        }
                                        var n24: Int;
                                        n24 = n18 - n17;
                                        n18 = n24;
                                        if (n24 < 0) {
                                            n19 += n20;
                                            n18 += n15;
                                        }
                                    }
                                }
                                sightCheckCase = flag8;
                            }
                        } else {
                            var n25: Int;
                            n25 = n;
                            var n26: Int;
                            n26 = n2;
                            var n27: Int;
                            n27 = n3;
                            var n28: Int;
                            n28 = n4;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                                sightCheckCase = false;
                            } else {
                                var n29: Int;
                                n29 = n4 - n2;
                                var n30: Int;
                                n30 = n3 - n;
                                var n31: Int;
                                n31 = (n29 < 0 ? -n29 : n29);
                                var n32: Int;
                                n32 = (n30 < 0 ? -n30 : n30);
                                var flag13: Bool;
                                flag13 = n31 > n32;
                                if (flag13) {
                                    n25 = n2;
                                    n26 = n;
                                    n27 = n4;
                                    n28 = n3;
                                }
                                if (n27 < n25) {
                                    var swapA: Int = n25;
                                    n25 = n27;
                                    n27 = swapA;
                                    var swapB: Int = n26;
                                    n26 = n28;
                                    n28 = swapB;
                                }
                                var n33: Int;
                                n33 = n27 - n25;
                                var n34: Int;
                                n34 = n28 - n26;
                                var n35: Int;
                                n35 = Math.floor((((n34 < 0 ? -n34 : n34) : Int)));
                                var n36: Int;
                                n36 = Math.floor(n33 / 2.0);
                                var n37: Int;
                                n37 = n26;
                                var n38: Int;
                                n38 = (n26 < n28 ? 1 : -1);
                                var flag14: Bool;
                                flag14 = true;
                                if (flag13) {
                                    for (i3 in n25...(n27 + 1)) {
                                        if (!isPositionEmptyWithoutOneWay(n37, i3)) {
                                            flag14 = false;
                                            break;
                                        }
                                        var n39: Int;
                                        n39 = n36 - n35;
                                        n36 = n39;
                                        if (n39 < 0) {
                                            n37 += n38;
                                            n36 += n33;
                                        }
                                    }
                                } else {
                                    for (i4 in n25...(n27 + 1)) {
                                        if (!isPositionEmptyWithoutOneWay(i4, n37)) {
                                            flag14 = false;
                                            break;
                                        }
                                        var n40: Int;
                                        n40 = n36 - n35;
                                        n36 = n40;
                                        if (n40 < 0) {
                                            n37 += n38;
                                            n36 += n33;
                                        }
                                    }
                                }
                                sightCheckCase = flag14;
                            }
                        }
                    }
                } else {
                    sightCheckCase = false;
                }
                if (sightCheckCase) {
                    var inf3: Rows.MobSkillRow = inf;
                    var power: Dynamic = inf3.power;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                    a.addTag(9);
                    a.addTag(21);
                    tool.atk.AttackUtils.hit(a, e1);
                    e1.bump((e1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)) * (0.5 + Math.random() * 0.19999999999999996), (((this.cy + this.yr) * 24.0 - this.hei * 0.5) < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 ? 1 : -1) * (0.2 + Math.random() * 0.09999999999999998), null);
                    if (a.isSuccess()) {
                        var inf4: Rows.MobSkillRow;
                        inf4 = inf;
                        var props: Rows.MobSkillRowProps;
                        props = inf4.props;
                        e1.setAffectS(8, cast(inf4.props.stunTime, Float));
                    }
                }
            }
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 16719904, 5687704, true);
        };
        this.explode = atk;
        this.explodeInf = inf;
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("spikes");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(inf1.radius);
        atk1.canUse = function(): Bool {
        var lifeRatio: Float = this.getLifeRatio();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return lifeRatio > cast(this._infos.props.prct, Float);
    };
        var dynOnChargeStart: (Void -> AnimManager) = () -> {
        atk1.playChargeSfx(null, null);
        var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        return loop;
    };
        atk1.dynOnChargeStart = dynOnChargeStart;
        var dynOnAttackAnim: (Void -> AnimManager) = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        return play;
    };
        atk1.dynOnAttackAnim = dynOnAttackAnim;
        atk1.dynOnExecute = function(_arg): Void { this.shootSpikes(); };
        this.spikes = atk1;
        this.spikesInf = inf1;
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 16616) : Array<en.mob.Mimic>)) {
            result.push(item);
        }
        return result;
    };
    }

    public override function reveal(): Void {
        if (!this.hidden) {
            return;
        }
        this.hidden = false;
        super.enableRepelling();
        if (this.revealer != null) {
            var revealer: Entity = this.revealer;
            var dir: Int = (revealer == null ? this.dir : ((revealer.cx + revealer.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            super.addThreat(this.revealer, 100.0);
        }
        this.visible = true;
        super.lockAiS(this.revealDurationS);
        this.spr.get_anim().play("appear", null, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(262144000);
        var frames: Float = (get2 == null ? 0.0 : get2.frames);
        cd2._setF(260046848, frames / this.cd.baseFps * 0.75 * cd3.baseFps, false);
        this.hideSpr.set_visible(false);
        this.hideSpr = null;
        this._level.fx.radiusExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(this.spikesInf.props.distance, Float), 16711680);
        this._level.lAudio.playEventOn(this.sfxAppear, this, null, null, null);
        for (i in 0...5) {
            var name: String;
            name = "fxDistillerySmoke";
            if (Math.random() < 0.5) {
                name = name + "2";
            }
            var angle: Float;
            angle = -Math.PI * (0.09999999999999998 + i * 0.2);
            var offsetX: Float;
            offsetX = this.radius * Math.cos(angle);
            var offsetY: Float;
            offsetY = this.radius * Math.cos(angle);
            var p: HParticle;
            p = this._level.fx.playAnimOld(name, (this.cx + this.xr) * 24.0 + offsetX, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + offsetY, 1, 0.45 + Math.random() * 0.2, 1.0 + Math.random() * 0.5, true);
            var pT: h2d.Tile;
            pT = p.t;
            var width: Int;
            width = pT.width;
            pT.dx = -Std.int(0.0 * pT.width);
            var height: Int;
            height = pT.height;
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            p.rotation = angle;
            p.a = 0.75;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
        if (this.spr.groupName == "appear" && this.spr.frame == 1 && !this.hasAppearFxBeenPlayed) {
            this._level.fx.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 18.0, 20, null);
            this.hasAppearFxBeenPlayed = true;
        }
        if (this.cd.fastCheck.exists(1931476992)) {
            var t: Float = this.cd._getRatio(1931476992);
            this.updateEnrageEffects((0.05 + t * t) * 0.5);
        } else {
            var flag: Bool;
            if (this.hidden) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var value: Float = (2.4 + Math.random() * 1.8000000000000003) * cd2.baseFps;
                var flag2: Bool;
                if (cd3.fastCheck.exists(1933574144)) {
                    flag2 = true;
                } else {
                    cd3._setF(1933574144, value, false);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
                this.smokeEffect(16777215, 30.0, 0.1);
            }
        }
    }

    public function updateEnrageEffects(delay: Float): Void {
        if (!this.cd._hasSetF(1929379840, delay * this.cd.baseFps, false)) {
            super.colorBlink(16711680, cast 1, 0.15);
            this.smokeEffect(16711680);
            pr.Game.ME.curLevel.lAudio.playEventOn(this.sfxBip, this, cast 1, cast 1, null);
        }
    }

    public function smokeEffect(color: Int = 16777215, dy: Float = 0.0, alpha: Float = 0.5): Void {
        var name: String = "fxDistillerySmoke";
        if (Math.random() < 0.5) {
            name = name + "2";
        }
        var angle: Float = -Math.PI * (this.angleSign * 0.05 + 0.5);
        var offsetX: Float = (this.radius + 10.0) * Math.cos(angle);
        var offsetY: Float = (this.radius + 10.0) * Math.cos(angle) + dy;
        var p: HParticle = this._level.fx.playAnimOld(name, (this.cx + this.xr) * 24.0 + offsetX, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + offsetY, 1, 0.32 + Math.random() * 0.12, 0.7 + Math.random() * 0.30000000000000004, true);
        {
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.0 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
        }
        p.animXr = 0.0;
        p.animYr = 0.5;
        {
            var rtChannelWeight: Float = 1.0;
            var value: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value2: Float = value + (((color >>> 16) : UInt) - value) * rtChannelWeight;
            p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
            var value3: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value4: Float = value3 + (((color >>> 8 & 255) : UInt) - value3) * rtChannelWeight;
            p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
            var value5: Float = (((16777215 : UInt) & 255) : UInt);
            var value6: Float = value5 + (((color & 255) : UInt) - value5) * rtChannelWeight;
            p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
        }
        p.rotation = angle;
        p.a = alpha;
        p.onUpdate = (function(particle: HParticle): Float {
            p.x = (this.cx + this.xr) * 24.0 + offsetX;
            return p.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + offsetY;
        } : HParticle -> Float);
        this.angleSign *= -1;
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        var value: Float;
        if (h.canBeDetected() && h.get_pf() == super.get_pf()) {
            if (h == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                value2 = this.cx + this.xr - (h.cx + h.xr);
                var value3: Float;
                value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                value = value2 * value2 + value3 * value3;
            }
        } else {
            return false;
        }
        return value <= 81.0;
    }

    public function shootSpikes(): Void {
        this.spikes.playReleaseSfx(null, null);
        this._level.fx.radiusExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(this.spikesInf.props.distance, Float), 10370559);
        var hitLimit: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        var n: Null<Int> = this.spikesInf.props.count;
        for (i in 0...cast(n, Int)) {
            var ang: Float = 6.28 * i / cast(n, Int);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.spikesInf.power, null);
            var b: en.Bullet = new en.Bullet(this, a, ang, 0.8, "smallArrow");
            b.init();
            b.maxDist = cast(this.spikesInf.props.distance, Float) * 0.8 * 24.0;
            b.canStickInWall = true;
            b.tail = en.BulletTail.Line(10370559, 0.3, null);
            b.spr.set(null, "mimicSpike");
            b.removeAllLights(true);
            b.createLight(10370559, 1.2 * 0.7, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.canHit = (e) -> !hitLimit.exists(e.__uid) || hitLimit.get(e.__uid) < 3;
            b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
                if (a.isSuccess()) {
                    if (hitLimit.exists(e.__uid)) {
                        hitLimit.set(e.__uid, hitLimit.get(e.__uid) + 1);
                    } else {
                        hitLimit.set(e.__uid, 1);
                    }
                }
            };
            this._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        }
        FlashLight.create(this._level, super.get_shootX(), super.get_shootY(), 10370559, 48.0, 0.8, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        super.behaviourAi();
        var lifeRatio: Float = super.getLifeRatio();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (cast(this._infos.props.prct, Float) >= lifeRatio && !super.isUnconscious()) {
            if (this.shouldExplode) {
                this.explode.prepare(null);
            } else {
                if (!this.cd.fastCheck.exists(1931476992)) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var ffloor: Float = Math.ffloor(cast(this.explodeInf.props.duration, Float) * this.cd.baseFps * 1000.0);
                    ffloor /= 1000.0;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = cd2.fastCheck.get(1931476992);
                    if (!(get2 != null && ffloor < get2.frames && false)) {
                        if (ffloor <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = ffloor;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst;
                                cdInst = new tool.Cooldown.ToolCdInst(1931476992, ffloor);
                                cd2.fastCheck.set(1931476992, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    super.setGlowColor(16711680, 16711680, null, null);
                }
            }
        }
        var flag: Bool;
        if (!this.shouldExplode) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var n: Int = this.cy + 1;
                if (!(levelMap.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            var aTarget: Entity = this.aTarget;
            if (aTarget._level != null && (aTarget._level == null ? null : aTarget._level.map) != null) {
                var levelMap3: LevelMap = (aTarget._level == null ? null : aTarget._level.map);
                var cx3: Int = aTarget.cx;
                var n2: Int = aTarget.cy + 1;
                if (!(levelMap3.hasColl(cx3, n2) && aTarget.yr >= (aTarget._level == null ? null : aTarget._level.map).getGroundYr(aTarget.cx, aTarget.cy, aTarget.xr, aTarget.yr) && aTarget.dy == 0.0)) {
                    if (!aTarget.ignoreSlopes && Math.abs(aTarget.dy) < 0.1) {
                        var levelMap4: LevelMap = (aTarget._level == null ? null : aTarget._level.map);
                        var cx4: Int = aTarget.cx;
                        var cy2: Int = aTarget.cy;
                        flag2 = cx4 >= 0 && cx4 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei && levelMap4.collisions[cx4 + cy2 * levelMap4.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2 && this.aTarget.get_pf() != super.get_pf()) {
            this.teleJump.prepare(null);
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && this.nemesisTarget != this.aTarget && Std.is(this.aTarget, en.Hero)) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "countdown") {
            this.shouldExplode = true;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Mimic.__eclids;
    }
}
