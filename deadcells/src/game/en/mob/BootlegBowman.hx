// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;

class BootlegBowman extends en.mob.BootlegBase {
    @:generated public static var __eclids: Array<Int> = [14634, 16926, 32068, 38538];

    @:s public var fleeDestination: { @:optional var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; } = null;
    public var bowAtk: tool.skill.OldMobSkill;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var targetCase: Dynamic = null;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "BootlegBowman", dmgTier, lifeTier, reveal);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.BootlegBowman {
        var e: en.mob.BootlegBowman = new en.mob.BootlegBowman(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public function get_isFleeing(): Bool {
        return this.fleeDestination != null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedBow.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BootlegBeheadedBow0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("bootlegRaise", 12, 0.0, () -> this.hidden);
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
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap2 = this._level == null ? null : this._level.map;
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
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
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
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
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap2 = this._level == null ? null : this._level.map;
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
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
        this.spr.get_anim().registerStateAnim("bootlegRun", 2, null, function(): Bool {
        if (this.isWalking()) {
            return this.get_isFleeing();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("bootlegWalk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("bootlegIdle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "bootlegIdle", "bootlegRaise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "bootlegIdle", "stunIdle", null, null, null);
        this.visible = true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * cast(super.getOldSkillInfos("bowShoot").props.x, Float);
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(super.getOldSkillInfos("bowShoot").props.y, Float);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("bowShoot");
        this.bowAtk = super.createOldMobSkill(inf);
        this.bowAtk.addFrontRect((11 : Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
        this.bowAtk.dynOnAttackAnim = () -> {
        this.bowAtk.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        this.lookAt(this.aTarget);
        return;
    };
        this.bowAtk.dynOnExecute = function(value: Float): Void {
                this.bowAtk.playReleaseSfx(null, null);
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.onHit = function(value: Entity, f: Entity) {
                f.cd._setF(1690304512 | (this.__uid & 2097151), f.cd.baseFps, false);
            };
                var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
                for (i in 0...(this.elite ? 2 : 1)) {
                    var value2: Null<Float>;
                    value2 = 0.5;
                    if (value2 == null) {
                        value2 = 1.0;
                    }
                    var b: en.Bullet;
                    b = new en.Bullet(this, a, ang, value2, "smallArrow");
                    b.init();
                    b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + i * 22);
                    this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                    b.maxDist = (cast 11) * 2.0 * 24.0;
                    b.tail = en.BulletTail.Line(16711680, 1.0, null);
                    b.sprScaleX = b.sprScaleY = 1.0;
                    b.canHit = (value) -> !value.cd.fastCheck.exists(1690304512 | (this.__uid & 2097151));
                    this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
                }
        };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 14634) : Array<en.mob.BootlegBowman>)) {
            result.push(item);
        }
        return result;
    };
        this.teleJump.chooseDestination = function(): { var x: Int; var y: Int; } {
        if (this.fleeDestination != null && this.fleeDestination.jumpDest != null) {
            return this.fleeDestination.jumpDest;
        }
        return null;
    };
        var teleJumpChargeStart: (Void -> Void) = this.teleJump.dynOnChargeStart;
        this.teleJump.dynOnChargeStart = () -> {
        if (this.fleeDestination != null) {
            var fleeDestination: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; } = this.fleeDestination;
            if (fleeDestination.jumpDest != null) {
                teleJumpChargeStart();
                this.fleeDestination = null;
                return;
            }
        }
        this.fleeDestination = null;
        this.teleJump.interrupt();
        return;
    };
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (this.get_isFleeing()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            speed = this._infos.props.speed;
        } else {
            speed = cast 1;
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public function isInDanger(): Bool {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero == null) {
            return false;
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var dangerDist: Float = cast(this._infos.props.range, Float) * (hero.get_pf() == super.get_pf() ? 2 : 1) * (((this.cx + this.xr) * 24.0 < (hero.cx + hero.xr) * 24.0 ? -1 : 1) == hero.dir ? 1.5 : 1.0);
        if (hero == null) {
            value = 99999.0;
        } else {
            if (hero == null) {
                value2 = 99999.0;
            } else {
                value3 = this.cx + this.xr - (hero.cx + hero.xr);
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        return value < dangerDist;
    }

    public function flee(): Void {
        var owner = this;
        var pf: Platform = super.get_pf();
        if (pf == null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var groundY: Int = levelMap.getGroundY(cx2, this.cy);
            pf = levelMap.platformGrid[cx2 + groundY * levelMap.wid];
        }
        if (pf == null) {
            return;
        }
        var jumpChoices: Array<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = ([] : Array<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }>);
        for (jumpOrigin in pf.getPoints()) {
            var teleJumpInfos: Rows.MobSkillRow;
            teleJumpInfos = this.teleJump.infos;
            var props: Rows.MobSkillRowProps;
            props = teleJumpInfos.props;
            var distance = cast(props.distance, Float);
            var chooser: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper((cast Bresenham.getDisc(jumpOrigin.cx, jumpOrigin.cy, Std.int(distance)) : Array<h2d.col.IPoint>));
            for (i in 0...chooser.elementsCount) {
                var flag: Bool;
                if (!chooser.all[i].out) {
                    var all: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = chooser.all[i];
                    var item3: h2d.col.IPoint = all.item;
                    var item2: h2d.col.IPoint = item3;
                    var levelMap3: LevelMap = (owner._level == null ? null : owner._level.map);
                    var x2: Int = item2.x;
                    var y2: Int = item2.y;
                    var decoGrid: Int;
                    if (x2 >= 0 && x2 < levelMap3.wid && y2 >= 0 && y2 < levelMap3.hei) {
                        decoGrid = levelMap3.decoGrid[x2 + y2 * levelMap3.wid];
                    } else {
                        decoGrid = 0;
                    }
                    flag = decoGrid & 512 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    chooser.all[i].out = true;
                }
            }
            for (i2 in 0...chooser.elementsCount) {
                var flag2: Bool;
                if (!chooser.all[i2].out) {
                    var all2: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = chooser.all[i2];
                    var item4: h2d.col.IPoint = all2.item;
                    var item5: h2d.col.IPoint = item4;
                    var levelMap4: LevelMap = (owner._level == null ? null : owner._level.map);
                    var platformGrid: Platform = levelMap4.platformGrid[item5.x + item5.y * levelMap4.wid];
                    if (platformGrid != owner.aTarget.get_pf()) {
                        var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                        flag2 = levelMap2.platformGrid[item5.x + item5.y * levelMap2.wid] == pf;
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    chooser.all[i2].out = true;
                }
            }
            for (i3 in 0...chooser.elementsCount) {
                var flag3: Bool;
                if (!chooser.all[i3].out) {
                    var all4: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = chooser.all[i3];
                    var item6: h2d.col.IPoint = all4.item;
                    var item7: h2d.col.IPoint = item6;
                    var spot:Null<Int> = null;
                    var caster:Entity = owner;
                    var cx: Int = jumpOrigin.cx;
                    var jumpOriginCy: Int = jumpOrigin.cy;
                    var n: Int = jumpOriginCy - 1;
                    var n2: Int = item7.x;
                    var y3: Int = item7.y;
                    var n3: Int = y3 - 1;
                    var levelMap5: LevelMap = (owner._level == null ? null : owner._level.map);
                    var flag4: Bool;
                    if (levelMap5 == null) {
                        flag4 = true;
                    } else {
                        var levelMap6: LevelMap = (owner._level == null ? null : owner._level.map);
                        var levelMap7: LevelMap;
                        var flag5: Bool;
                        if (!(cx >= 0 && cx < levelMap6.wid && n >= 0 && n < levelMap6.hei && (!levelMap6.hasColl(cx, n) || levelMap6.collisions[cx + n * levelMap6.wid] & 4 != 0))) {
                            if (owner._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = owner._level.map;
                            }
                            if (cx >= 0 && cx < levelMap7.wid && n >= 0 && n < levelMap7.hei) {
                                if (levelMap7.collisions[cx + n * levelMap7.wid] & 8 != 0) {
                                    if (levelMap7.hasColl(cx, n + 1)) {
                                        var rpAbove = n - 1;
                                        flag5 = cx >= 0 && cx < levelMap7.wid && rpAbove >= 0 && rpAbove < levelMap7.hei && levelMap7.collisions[cx + rpAbove * levelMap7.wid] & 512 != 0;
                                    } else {
                                        flag5 = true;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else flag5 = true;
                        if (!flag5) {
                            if (spot != null) {
                                var levelMap8: LevelMap = (owner._level == null ? null : owner._level.map);
                                var spot2: Int = cast(spot, Int);
                                var n4: Int = cx + n * levelMap8.wid;
                                if (n4 >= levelMap8.fastSpots.length) {
                                    flag4 = false;
                                } else {
                                    var fastSpot: SpotFlags = levelMap8.fastSpots[n4];
                                    var flag6: Bool;
                                    if (fastSpot != null && (31 < spot2 ? fastSpot.high : fastSpot.low) & 1 << spot2 != 0) { flag6 = true; } else { flag6 = false; }
                                    flag4 = flag6;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = true;
                        }
                    }
                    var flag7: Bool;
                    if (flag4) {
                        var levelMap9: LevelMap = (owner._level == null ? null : owner._level.map);
                        var flag8: Bool;
                        if (levelMap9 == null) {
                            flag8 = true;
                        } else {
                            var levelMap10: LevelMap = (owner._level == null ? null : owner._level.map);
                            var levelMap11: LevelMap;
                            var flag9: Bool;
                            if (!(n2 >= 0 && n2 < levelMap10.wid && n3 >= 0 && n3 < levelMap10.hei && (!levelMap10.hasColl(n2, n3) || levelMap10.collisions[n2 + n3 * levelMap10.wid] & 4 != 0))) {
                                if (owner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = owner._level.map;
                                }
                                if (n2 >= 0 && n2 < levelMap11.wid && n3 >= 0 && n3 < levelMap11.hei) {
                                    if (levelMap11.collisions[n2 + n3 * levelMap11.wid] & 8 != 0) {
                                        if (levelMap11.hasColl(n2, n3 + 1)) {
                                            var rpAbove3 = n3 - 1;
                                            flag9 = n2 >= 0 && n2 < levelMap11.wid && rpAbove3 >= 0 && rpAbove3 < levelMap11.hei && levelMap11.collisions[n2 + rpAbove3 * levelMap11.wid] & 512 != 0;
                                        } else {
                                            flag9 = true;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else flag9 = true;
                            if (!flag9) {
                                if (spot != null) {
                                    var levelMap12: LevelMap = (owner._level == null ? null : owner._level.map);
                                    var spot3: Int = cast(spot, Int);
                                    var n5: Int = n2 + n3 * levelMap12.wid;
                                    if (n5 >= levelMap12.fastSpots.length) {
                                        flag8 = false;
                                    } else {
                                        var fastSpot2: SpotFlags = levelMap12.fastSpots[n5];
                                        var flag10: Bool;
                                        if (fastSpot2 != null && (31 < spot3 ? fastSpot2.high : fastSpot2.low) & 1 << spot3 != 0) { flag10 = true; } else { flag10 = false; }
                                        flag8 = flag10;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = true;
                            }
                        }
                        flag7 = !flag8;
                    } else {
                        flag7 = true;
                    }
                    var flag11: Bool;
                    if (flag7) {
                        flag11 = false;
                    } else {
                        var n6: Int = n3 - n;
                        var n7: Int = n2 - cx;
                        var n8: Int = (n6 < 0 ? -n6 : n6);
                        var n9: Int = (n7 < 0 ? -n7 : n7);
                        var flag12: Bool = n8 > n9;
                        if (flag12) {
                            var cx3: Int = cx;
                            cx = n;
                            n = cx3;
                            var n10: Int = n2;
                            n2 = n3;
                            n3 = n10;
                        }
                        if (n2 < cx) {
                            var cx4: Int = cx;
                            cx = n2;
                            n2 = cx4;
                            var n11: Int = n;
                            n = n3;
                            n3 = n11;
                        }
                        var n12: Int = n2 - cx;
                        var n13: Int = n3 - n;
                        var n14: Int = (n13 < 0 ? -n13 : n13);
                        var n15: Int = Math.floor(n14);
                        var n16: Int = Math.floor(n12 / 2.0);
                        var n17: Int = n;
                        var n18: Int = (n < n3 ? 1 : -1);
                        var flag13: Bool = true;
                        if (flag12) {
                            for (i4 in cx...(n2 + 1)) {
                                var levelMap13: LevelMap = (caster._level == null ? null : caster._level.map);
                                var flag14: Bool;
                                if (levelMap13 == null) {
                                    flag14 = true;
                                } else {
                                    var levelMap14: LevelMap = (caster._level == null ? null : caster._level.map);
                                    var levelMap15: LevelMap;
                                    var flag15: Bool;
                                    if (!(n17 >= 0 && n17 < levelMap14.wid && i4 >= 0 && i4 < levelMap14.hei && (!levelMap14.hasColl(n17, i4) || levelMap14.collisions[n17 + i4 * levelMap14.wid] & 4 != 0))) {
                                        if (caster._level == null) {
                                            levelMap15 = null;
                                        } else {
                                            levelMap15 = caster._level.map;
                                        }
                                        if (n17 >= 0 && n17 < levelMap15.wid && i4 >= 0 && i4 < levelMap15.hei) {
                                            if (levelMap15.collisions[n17 + i4 * levelMap15.wid] & 8 != 0) {
                                                if (levelMap15.hasColl(n17, i4 + 1)) {
                                                    var rpAbove5 = i4 - 1;
                                                    flag15 = n17 >= 0 && n17 < levelMap15.wid && rpAbove5 >= 0 && rpAbove5 < levelMap15.hei && levelMap15.collisions[n17 + rpAbove5 * levelMap15.wid] & 512 != 0;
                                                } else {
                                                    flag15 = true;
                                                }
                                            } else {
                                                flag15 = false;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    } else flag15 = true;
                                    if (!flag15) {
                                        if (spot != null) {
                                            var levelMap16: LevelMap = (caster._level == null ? null : caster._level.map);
                                            var spot4: Int = cast(spot, Int);
                                            var n19: Int = n17 + i4 * levelMap16.wid;
                                            if (n19 >= levelMap16.fastSpots.length) {
                                                flag14 = false;
                                            } else {
                                                var fastSpot3: SpotFlags = levelMap16.fastSpots[n19];
                                                var flag16: Bool;
                                                if (fastSpot3 != null && (31 < spot4 ? fastSpot3.high : fastSpot3.low) & 1 << spot4 != 0) { flag16 = true; } else { flag16 = false; }
                                                flag14 = flag16;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                }
                                if (!flag14) {
                                    flag13 = false;
                                    break;
                                }
                                var n20: Int = n16 - n15;
                                n16 = n20;
                                if (n20 < 0) {
                                    n17 += n18;
                                    n16 += n12;
                                }
                            }
                        } else {
                            for (i5 in cx...(n2 + 1)) {
                                var levelMap17: LevelMap = (caster._level == null ? null : caster._level.map);
                                var flag17: Bool;
                                if (levelMap17 == null) {
                                    flag17 = true;
                                } else {
                                    var levelMap18: LevelMap = (caster._level == null ? null : caster._level.map);
                                    var levelMap19: LevelMap;
                                    var flag18: Bool;
                                    if (!(i5 >= 0 && i5 < levelMap18.wid && n17 >= 0 && n17 < levelMap18.hei && (!levelMap18.hasColl(i5, n17) || levelMap18.collisions[i5 + n17 * levelMap18.wid] & 4 != 0))) {
                                        if (caster._level == null) {
                                            levelMap19 = null;
                                        } else {
                                            levelMap19 = caster._level.map;
                                        }
                                        if (i5 >= 0 && i5 < levelMap19.wid && n17 >= 0 && n17 < levelMap19.hei) {
                                            if (levelMap19.collisions[i5 + n17 * levelMap19.wid] & 8 != 0) {
                                                if (levelMap19.hasColl(i5, n17 + 1)) {
                                                    var rpAbove7 = n17 - 1;
                                                    flag18 = i5 >= 0 && i5 < levelMap19.wid && rpAbove7 >= 0 && rpAbove7 < levelMap19.hei && levelMap19.collisions[i5 + rpAbove7 * levelMap19.wid] & 512 != 0;
                                                } else {
                                                    flag18 = true;
                                                }
                                            } else {
                                                flag18 = false;
                                            }
                                        } else {
                                            flag18 = false;
                                        }
                                    } else flag18 = true;
                                    if (!flag18) {
                                        if (spot != null) {
                                            var levelMap20: LevelMap = (caster._level == null ? null : caster._level.map);
                                            var spot5: Int = cast(spot, Int);
                                            var n21: Int = i5 + n17 * levelMap20.wid;
                                            if (n21 >= levelMap20.fastSpots.length) {
                                                flag17 = false;
                                            } else {
                                                var fastSpot4: SpotFlags = levelMap20.fastSpots[n21];
                                                var flag19: Bool;
                                                if (fastSpot4 != null && (31 < spot5 ? fastSpot4.high : fastSpot4.low) & 1 << spot5 != 0) { flag19 = true; } else { flag19 = false; }
                                                flag17 = flag19;
                                            }
                                        } else {
                                            flag17 = false;
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                }
                                if (!flag17) {
                                    flag13 = false;
                                    break;
                                }
                                var n22: Int = n16 - n15;
                                n16 = n22;
                                if (n22 < 0) {
                                    n17 += n18;
                                    n16 += n12;
                                }
                            }
                        }
                        flag11 = flag13;
                    }
                    flag3 = !flag11;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    chooser.all[i3].out = true;
                }
            }
            for (i6 in 0...chooser.elementsCount) {
                if (!chooser.all[i6].out) {
                    var all5: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = chooser.all[i6];
                    var item8: h2d.col.IPoint = all5.item;
                    var item9: h2d.col.IPoint = item8;
                    var x3: Int = item9.x;
                    var value: Float = jumpOrigin.cx - x3;
                    var y4: Int = item9.y;
                    var value2: Float = jumpOrigin.cy - y4;
                    var all6: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = chooser.all[i6];
                    all6.score += -Math.sqrt(value * value + value2 * value2);
                }
            }
            for (i7 in 0...chooser.elementsCount) {
                if (!chooser.all[i7].out) {
                    var all7: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = chooser.all[i7];
                    var item10: h2d.col.IPoint = all7.item;
                    item10;
                    var all8: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = chooser.all[i7];
                    all8.score += Math.random() * 5.0;
                }
            }
            jumpChoices.push({ jumpOrigin: jumpOrigin, jumpDest: chooser.getBest() });
        }
        var chooser1: tool.DecisionHelper<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = new tool.DecisionHelper((cast jumpChoices : Array<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }>));
        if (this.aTarget.get_pf() == pf) {
            for (i8 in 0...(chooser1.elementsCount)) {
                if (!chooser1.all[i8].out) {
                    var all9: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i8];
                    var item12: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
                    item12 = all9.item;
                    var jumpOrigin2: tool.CPoint = item12.jumpOrigin;
                    var jumpOriginCx: Int = jumpOrigin2.cx;
                    var aTarget3: Entity = owner.aTarget;
                    var n23: Int = jumpOriginCx - aTarget3.cx;
                    var aTarget4: Entity = owner.aTarget;
                    var all10: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i8];
                    all10.score += ((n23 < -1 ? -1 : (n23 > 1 ? 1 : n23)) == (aTarget4 == null ? owner.dir : ((owner.cx + owner.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)) ? -100.0 : 0.0);
                }
            }
            for (i9 in 0...(chooser1.elementsCount)) {
                if (!chooser1.all[i9].out) {
                    var all11: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i9];
                    var item14: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
                    item14 = all11.item;
                    var jumpOrigin3: tool.CPoint = item14.jumpOrigin;
                    var jumpOriginCx2: Int = jumpOrigin3.cx;
                    var cx7: Int = owner.cx;
                    var n24: Int = jumpOriginCx2 - cx7;
                    var aTarget5: Entity = owner.aTarget;
                    var all12: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i9];
                    all12.score += ((n24 < -1 ? -1 : (n24 > 1 ? 1 : n24)) == (aTarget5 == null ? owner.dir : ((owner.cx + owner.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1)) ? -50.0 : 0.0);
                }
            }
        }
        for (i10 in 0...(chooser1.elementsCount)) {
            if (!chooser1.all[i10].out) {
                var all13: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i10];
                var item16: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
                item16 = all13.item;
                var flag20: Bool;
                if (item16.jumpDest != null) {
                    var jumpOrigin4: tool.CPoint = item16.jumpOrigin;
                    var jumpOriginCx3: Int = jumpOrigin4.cx;
                    var aTarget6: Entity = owner.aTarget;
                    var n25: Int = jumpOriginCx3 - aTarget6.cx;
                    var jumpDest2: { var x: Int; var y: Int; };
                    jumpDest2 = item16.jumpDest;
                    var jumpDestX: Int = jumpDest2.x;
                    var aTarget7: Entity = owner.aTarget;
                    var n26: Int = jumpDestX - aTarget7.cx;
                    flag20 = (n25 < -1 ? -1 : (n25 > 1 ? 1 : n25)) == (n26 < -1 ? -1 : (n26 > 1 ? 1 : n26));
                } else {
                    flag20 = false;
                }
                var all14: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i10];
                all14.score += (flag20 ? 10.0 : 0.0);
            }
        }
        for (i11 in 0...(chooser1.elementsCount)) {
            if (!chooser1.all[i11].out) {
                var all15: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i11];
                var score: Float = all15.score;
                var all3: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i11];
                all15.score = score + ((cast all3.item : { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }).jumpDest == null ? -100.0 : 0.0);
            }
        }
        for (i12 in 0...(chooser1.elementsCount)) {
            if (!chooser1.all[i12].out) {
                var all16: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i12];
                var item18: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; } = all16.item;
                item18;
                var all17: tool.DecisionHelper.DecisionElement<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = chooser1.all[i12];
                all17.score += Math.random();
            }
        }
        this.fleeDestination = chooser1.getBest();
        super.disableRepellingForS(15.0, false);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            flag = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            flag = false;
        }
        if (flag) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this.get_isFleeing()) {
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var cx2: Int = this.cx;
                        var cy2: Int = this.cy;
                        flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var fleeDestinationJumpOrigin: tool.CPoint = this.fleeDestination.jumpOrigin;
            if (this.cx == fleeDestinationJumpOrigin.cx && this.cy == this.fleeDestination.jumpOrigin.cy && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
                this.teleJump.prepare(null);
            } else {
                var moveGoto: Bool;
                moveGoto = this.move.goto(this.fleeDestination.jumpOrigin.cx, this.fleeDestination.jumpOrigin.cy);
                if (!moveGoto) {
                    this.fleeDestination = null;
                }
            }
        } else {
            super.behaviourAi();
        }
        if (this.isInDanger() && this.aTarget != null) {
            this.flee();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegBowman.__eclids;
    }
}
