// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;
import shader.Stone;

class AxeStatue extends en.Mob {
    public static var __eclids: Array<Int> = [22484, 32068, 38538];

    @:s public var isAwake: Bool;
    public var awakeningDistance: Float = 3.0;
    public var antichamber: en.inter.zdoor.TumulusAntichamberZDoor;
    public var hideSpr: HSprite;
    public var isRevealed: Bool;
    public var glowShader: GlowKey;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "AxeStatue", dmgTier, lifeTier);
        this.hei = 144.0;
        this.radius = 36.0;
        this.useRectHitbox = true;
        this.isAwake = false;
        this.isRevealed = false;
        this.disableDeathSplatter = true;
        super.disableAllPhysics(true);
        super.hide(0.8);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.AxeStatue {
        var e: en.mob.AxeStatue = new en.mob.AxeStatue(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        for (zDoor in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48490) : Array<en.inter.zdoor.TumulusAntichamberZDoor>)) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            var roomAt2: Room;
            if (zDoor._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (zDoor._level == null ? null : zDoor._level.map);
                roomAt2 = levelMap2.getRoomAt(zDoor.cx, zDoor.cy);
            }
            if (roomAt == roomAt2) {
                this.antichamber = zDoor;
                break;
            }
        }
    }

    public function enablePhysics(): Void {
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.baseWeight = cast(this._infos.weight, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Statue4.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "inactive", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Statue40_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprScaleX = 1.0;
        this.sprScaleY = 1.0;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.isAwake) {
            if (this.cd != null && this.cd.fastCheck.exists(46137344)) {
                return true;
            }
            return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        var flag3: Bool;
        if (this.isAwake) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
            flag2 = !flag;
        } else {
            flag2 = false;
        }
        if (flag2) {
            flag3 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag3;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap4: LevelMap;
        var arg0Cx: Int;
        var n2: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value2: LevelMap;
        var cx2: Int;
        var cx: Int;
        if (this.isAwake) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value2 = (this._level == null ? null : this._level.map); var cx2 = this.cx; var cx = this.cy; cx2 >= 0 && cx2 < value2.wid && cx >= 0 && cx < value2.hei && value2.collisions[cx2 + cx * value2.wid] & 512 != 0; });
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 2, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap4: LevelMap;
        var arg0Cx: Int;
        var n2: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value2: LevelMap;
        var cx2: Int;
        var cx: Int;
        var flag4: Bool;
        if (this.isAwake) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value2 = (this._level == null ? null : this._level.map); var cx2 = this.cx; var cx = this.cy; cx2 >= 0 && cx2 < value2.wid && cx >= 0 && cx < value2.hei && value2.collisions[cx2 + cx * value2.wid] & 512 != 0; });
        } else {
            flag = false;
        }
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag4 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.001;
        } else {
            flag4 = false;
        }
        if (flag4 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 1, null, () -> this.isAwake);
        this.spr.get_anim().registerStateAnim("inactive", 0, null, () -> !this.isAwake);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        if (this.hidden) {
            this.hideSpr = Assets.getSprMob("AxeStatue", false);
            this.hideSpr.get_anim().play("inactive", null, null);
            this.hideSpr.setFrame(0);
            this.hideSpr.get_anim().stopWithoutStateAnims(null, null);
            (cast this.hideSpr.addShader(new Stone(3.0, 1.25)) : Stone);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: cast(this._infos.props.color, Int) }];
            this.glowShader = new GlowKey(colorsData);
            (cast this.hideSpr.addShader(this.glowShader) : GlowKey);
            this._level.scroller.addChildAt(this.hideSpr, Const.DP_ROOM_BACK_FX);
            this.hideSpr.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(this.hideSpr, "MainProps");
            var hideSpr: HSprite = this.hideSpr;
            hideSpr.x = (this.cx + this.xr) * 24.0;
            hideSpr.y = (this.cy + this.yr) * 24.0;
        }
    }

    public override function onDie(): Void {
        super.onDie();
        if (this.lastAtkData != null) {
            this._level.fx.axeStatueDeath(this.lastAtkData.getHitX(), this.lastAtkData.getHitY(), this.radius * 2.0, this.hei, this.lastAtkData.dirSourceToTarget(), (this.cy + this.yr) * 24.0);
        }
        this._level.viewport.shakeS(1.2, 1.2, 0.5);
        if (this.antichamber != null) {
            this.antichamber.decrementNbOfDefenders();
        }
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget != null ? 1.8 : 1.0);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.isRevealed = true;
        this.hidden = false;
        this.visible = true;
        this.isAwake = true;
        this.hideSpr.set_visible(false);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        return this.isAwake;
    }

    public override function canApplyRepelling(): Bool {
        if (this.isAwake) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("stomp");
        var stompOffset: Float = -inf.radius * 0.5 + 3.0;
        var stomp: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        stomp.addFrontRect(inf.radius, cast(inf.props.height, Float), stompOffset, inf.props.distance, false);
        stomp.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play.play("loadAtkA", 99999, true);
        stomp.playChargeSfx(null, null);
        return;
    };
        stomp.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play.play("atkALoadIdle", 1, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float) * 2.0;
        }
        return;
    };
        stomp.dynOnExecute = function(_arg): Void { stomp.playReleaseSfx(null, null); };
        stomp.dynOnChargeComplete = () -> {
        var stompCenterX: Float = (this.cx + this.xr) * 24.0 - stompOffset * 24.0 * this.dir;
        var stompRadius: Float = (inf.radius + 2.0) * 24.0;
        this._level.fx.axeStatueStomp(stompCenterX, (this.cy + 1) * 24, stompRadius, 8945266);
        this._level.viewport.shakeS(0.0, 1.0, 0.5);
        return;
    };
        stomp.dynOnTouchEntity = (this_) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, this_);
        if (a.isSuccess()) {
            this_.bump((this_ == null ? this.dir : ((this.cx + this.xr) * 24.0 > (this_.cx + this_.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), 0.1, null);
            this_.setAffectS(8, cast(inf.props.duration, Float));
        }
        return;
    };
        stomp.applyOnTouchOtherMobsMethod = true;
        stomp.dynOnTouchOtherMobs = (this_) -> {
        var n: Int;
        var value: Float;
        var mob: en.mob.AxeStatue = Std.downcast(this_, en.mob.AxeStatue);
        if (mob == null) {
            this_.bump((this_ == null ? this.dir : ((this.cx + this.xr) * 24.0 > (this_.cx + this_.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), 0.1, null);
            var propsDuration: Float = cast(inf.props.duration, Float);
            this_.setAffectS(8, propsDuration);
        }
        return;
    };
        var slashOffset: Int = 3;
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("slash");
        var slash: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        slash.addFrontRect(inf1.radius, cast(inf1.props.height, Float), (slashOffset : Float), inf1.props.distance, false);
        slash.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play.play("loadAtkB", 99999, true);
        slash.playChargeSfx(null, null);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 24 * 2.8, (this.cy + this.yr) * 24.0 - 72.0, inf1.charge, 10862801);
        return;
    };
        slash.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play.playCustomSequence("atkBLoadIdle", 0, 31, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float) * 2.0;
        }
        return;
    };
        slash.dynOnChargeComplete = () -> {
        slash.playReleaseSfx(null, null);
        this._level.fx.playEnmAnim("FxStatueAtkB/fxStatueAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 7.0, this.dir, cast 1, 1.25 * slash.getCastSpeed(), true, 0.8);
        return;
    };
        slash.dynOnTouchEntity = (inf) -> {
        var hasColl: Bool;
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var flag2: Bool;
        var n2: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var flag3: Bool;
        var n3: Int;
        var flag4: Bool;
        var levelMap8: LevelMap;
        var flag6: Bool;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var flag7: Bool;
        var n4: Int;
        var levelMap11: LevelMap;
        var flag8: Bool;
        var levelMap12: LevelMap;
        var levelMap13: LevelMap;
        var flag10: Bool;
        var n5: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var n6: Int;
        var value2: Float;
        var noOneWay: Bool = false;
        var omitted: Null<Int> = null;
        var this2: Entity = this;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            hasColl = levelMap.hasColl(infCx, infCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            flag = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var n7: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var n8: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var n9: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var n10: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (omitted != null) {
                var n11: Int = n7;
                var n12: Int = n8;
                var n13: Int = n9;
                var n14: Int = n10;
                if (this2._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this2._level.map;
                }
                var flag5: Bool = n7 >= 0 && n7 < levelMap2.wid && n8 >= 0 && n8 < levelMap2.hei && (!levelMap2.hasColl(n7, n8) || levelMap2.collisions[n7 + n8 * levelMap2.wid] & 4 != 0);
                if (!flag5) {
                    if (this2._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this2._level.map;
                    }
                    var n15: Int = cast(null, Int);
                    var n16: Int = n7 + n8 * levelMap4.wid;
                    if (n16 >= levelMap4.fastSpots.length) {
                        flag2 = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap4.fastSpots[n16];
                        if (fastSpot != null && (n15 > 31 ? fastSpot.high : fastSpot.low) & 1 << n15 != 0) { flag2 = true; } else { flag2 = false; }
                    }
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    if (this2._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = this2._level.map;
                    }
                    var flag11: Bool = n9 >= 0 && n9 < levelMap5.wid && n10 >= 0 && n10 < levelMap5.hei && (!levelMap5.hasColl(n9, n10) || levelMap5.collisions[n9 + n10 * levelMap5.wid] & 4 != 0);
                    if (!flag11) {
                        if (this2._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = this2._level.map;
                        }
                        var n17: Int = cast(null, Int);
                        var n18: Int = n9 + n10 * levelMap7.wid;
                        if (n18 >= levelMap7.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot2: SpotFlags = levelMap7.fastSpots[n18];
                            if (fastSpot2 != null && (n17 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n17 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    flag4 = !flag3;
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    flag = false;
                } else {
                    var n19: Int = n10 - n8;
                    var n20: Int = n9 - n7;
                    var n21: Int = (n19 < 0 ? -n19 : n19);
                    var n22: Int = (n20 < 0 ? -n20 : n20);
                    var flag12: Bool = n21 > n22;
                    if (flag12) {
                        n11 = n8;
                        n12 = n7;
                        n13 = n10;
                        n14 = n9;
                    }
                    if (n13 < n11) {
                        var n23: Int = n11;
                        n11 = n13;
                        n13 = n23;
                        var n24: Int = n12;
                        n12 = n14;
                        n14 = n24;
                    }
                    var n25: Int = n13 - n11;
                    var n26: Int = n14 - n12;
                    var n27: Int = (n26 < 0 ? -n26 : n26);
                    var n28: Int = Math.floor(n27);
                    var n29: Int = Math.floor(n25 / 2.0);
                    var n30: Int = n12;
                    var n31: Int = (n12 < n14 ? 1 : -1);
                    var flag13: Bool = true;
                    if (flag12) {
                        for (i in n11...n13 + 1) {
                            if (this2._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = this2._level.map;
                            }
                            var flag9: Bool = n30 >= 0 && n30 < levelMap8.wid && i >= 0 && i < levelMap8.hei && (!levelMap8.hasColl(n30, i) || levelMap8.collisions[n30 + i * levelMap8.wid] & 4 != 0);
                            if (!flag9) {
                                if (this2._level == null) {
                                    levelMap10 = null;
                                } else {
                                    levelMap10 = this2._level.map;
                                }
                                var n32: Int = cast(null, Int);
                                var n33: Int = n30 + i * levelMap10.wid;
                                if (n33 >= levelMap10.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpot3: SpotFlags = levelMap10.fastSpots[n33];
                                    if (fastSpot3 != null && (n32 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n32 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            if (!flag7) {
                                flag13 = false;
                                break;
                            }
                            var n34: Int = n29 - n28;
                            n29 = n34;
                            if (n34 < 0) {
                                n30 += n31;
                                n29 += n25;
                            }
                        }
                    } else {
                        for (i2 in n11...n13 + 1) {
                            if (this2._level == null) {
                                levelMap11 = null;
                            } else {
                                levelMap11 = this2._level.map;
                            }
                            var flag14: Bool = i2 >= 0 && i2 < levelMap11.wid && n30 >= 0 && n30 < levelMap11.hei && (!levelMap11.hasColl(i2, n30) || levelMap11.collisions[i2 + n30 * levelMap11.wid] & 4 != 0);
                            if (!flag14) {
                                if (this2._level == null) {
                                    levelMap13 = null;
                                } else {
                                    levelMap13 = this2._level.map;
                                }
                                var n35: Int = cast(null, Int);
                                var n36: Int = i2 + n30 * levelMap13.wid;
                                if (n36 >= levelMap13.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot4: SpotFlags = levelMap13.fastSpots[n36];
                                    if (fastSpot4 != null && (n35 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n35 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            if (!flag10) {
                                flag13 = false;
                                break;
                            }
                            var n37: Int = n29 - n28;
                            n29 = n37;
                            if (n37 < 0) {
                                n30 += n31;
                                n29 += n25;
                            }
                        }
                    }
                    flag = flag13;
                }
            } else {
                var n38: Int = n7;
                var n39: Int = n8;
                var n40: Int = n9;
                var n41: Int = n10;
                if (noOneWay) {
                    isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                } else {
                    isPositionEmptyWithoutOneWay = this.isPositionEmpty;
                }
                if (isPositionEmptyWithoutOneWay(n7, n8) && isPositionEmptyWithoutOneWay(n9, n10)) {
                    var n42: Int = n10 - n8;
                    var n43: Int = n9 - n7;
                    var n44: Int = (n42 < 0 ? -n42 : n42);
                    var n45: Int = (n43 < 0 ? -n43 : n43);
                    var flag15: Bool = n44 > n45;
                    if (flag15) {
                        n38 = n8;
                        n39 = n7;
                        n40 = n10;
                        n41 = n9;
                    }
                    if (n40 < n38) {
                        var n46: Int = n38;
                        n38 = n40;
                        n40 = n46;
                        var n47: Int = n39;
                        n39 = n41;
                        n41 = n47;
                    }
                    var n48: Int = n40 - n38;
                    var n49: Int = n41 - n39;
                    var n50: Int = (n49 < 0 ? -n49 : n49);
                    var n51: Int = Math.floor(n50);
                    var n52: Int = Math.floor(n48 / 2.0);
                    var n53: Int = n39;
                    var n54: Int = (n39 < n41 ? 1 : -1);
                    var flag16: Bool = true;
                    if (flag15) {
                        for (i3 in n38...n40 + 1) {
                            if (!isPositionEmptyWithoutOneWay(n53, i3)) {
                                flag16 = false;
                                break;
                            }
                            var n55: Int = n52 - n51;
                            n52 = n55;
                            if (n55 < 0) {
                                n53 += n54;
                                n52 += n48;
                            }
                        }
                    } else {
                        for (i4 in n38...n40 + 1) {
                            if (!isPositionEmptyWithoutOneWay(i4, n53)) {
                                flag16 = false;
                                break;
                            }
                            var n56: Int = n52 - n51;
                            n52 = n56;
                            if (n56 < 0) {
                                n53 += n54;
                                n52 += n48;
                            }
                        }
                    }
                    flag = flag16;
                } else {
                    flag = false;
                }
            }
        }
        if (!flag || inf.cd.fastCheck.exists(1923088384 | (this.__uid & 2097151))) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        a.addTag(22);
        tool.atk.AttackUtils.hit(a, inf);
        if (a.isSuccess()) {
            inf.bump((inf == null ? this.dir : ((this.cx + this.xr) * 24.0 > (inf.cx + inf.xr) * 24.0 ? -1 : 1)) * cast(inf1.props.bump, Float), 0.0, null);
            var infCd: tool.Cooldown = inf.cd;
            var n57: Int = 1923088384 | (this.__uid & 2097151);
            infCd._setF(n57, 0.5 * inf.cd.baseFps, false);
        }
        return;
    };
    }

    public override function playDamageSounds(a: tool.atk.AttackData): Void {
        if (this.life <= 0) {
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_statue_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            var dotCd: Float = 0.25;
            var enumIndex: Int = Type.enumIndex(a.dmgType);
            var snd: hxd.res.Sound;
            switch (enumIndex) {
                case 2, 11:
                    if (!this.cd._hasSetF(583008256, dotCd * this.cd.baseFps, false)) {
                        snd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_blood.wav", hxd.res.Sound); }) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                case 3:
                    if (!this.cd._hasSetF(585105408, dotCd * this.cd.baseFps, false)) {
                        snd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_poison.wav", hxd.res.Sound); }) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                case 5:
                    if (!this.cd._hasSetF(587202560, dotCd * this.cd.baseFps, false)) {
                        snd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_fire.wav", hxd.res.Sound); }) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                default:
                    snd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_zmb_dmg.wav", hxd.res.Sound); }) : hxd.res.Sound);
            }
            if (snd != null) {
                this._level.lAudio.playEventAt(snd, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function behaviourAi(): Void {
        if (this.isAwake) {
            super.behaviourAi();
            var flag: Bool;
            if (this.aTarget != null) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var dir: Int;
                dir = this.dir;
                var dir3: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                flag = dir == dir3;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag && super.get_pf() == this.aTarget.get_pf()) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var value: Float;
                if (aTarget3 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget3 == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag2 = value <= 4.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.move.stop();
            }
        }
    }

    public override function getSkillSpeedMul(): Float {
        return (this.elite ? 1.4 : 1.0);
    }

    public override function reveal(): Void {
        if (this.isRevealed) {
            return;
        }
        this.isRevealed = true;
        this._level.cm.__beginNewQueue();
        this._level.cm.__add(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_statue_wake.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null); }, 0, null);
        this._level.cm.__add(function() {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.changeStatueGlowColor(cast(glowInnerColor, Int), cast(this._infos.glowOuterColor, Int));
    }, 0, null);
        this._level.cm.__add(() -> this._level.viewport.shakeS(1.2, 1.2, 2.0), 0, null);
        this._level.cm.__add(function() {
        var fx2: Fx = this._level.fx;
        var value: Float = this.cx + this.xr;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Int = levelMap.getCeilY(this.cx, this.cy, null, null) * 24;
        var value2: Float = this.radius / 2.0;
        fx2.lightningBolt(value * 24.0, n, (this.cx + this.xr) * 24.0 + Math.random() * value2 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(function(): Void {
        }, 400, null);
        this._level.cm.__add(function() {
        var fx2: Fx = this._level.fx;
        var value: Float = this.cx + this.xr;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Int = levelMap.getCeilY(this.cx, this.cy, null, null) * 24;
        var value2: Float = this.radius / 2.0;
        fx2.lightningBolt(value * 24.0, n, (this.cx + this.xr) * 24.0 + Math.random() * value2 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(function(): Void {
        }, 400, null);
        this._level.cm.__add(function() {
        var fx2: Fx = this._level.fx;
        var value: Float = this.cx + this.xr;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Int = levelMap.getCeilY(this.cx, this.cy, null, null) * 24;
        var value2: Float = this.radius / 2.0;
        fx2.lightningBolt(value * 24.0, n, (this.cx + this.xr) * 24.0 + Math.random() * value2 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(function(): Void {
        }, 400, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 200), 0, null);
        this._level.cm.__add(function(): Void {
        var fn: ((Float) -> Void);
        this.tw.create_(function():Dynamic { return this.hideSpr.alpha; }, function(_setV:Dynamic) { this.hideSpr.alpha = cast(_setV, Float); }, null, 0.0, null, 400.0);
    }, 0, null);
        this._level.cm.__add(function(): Void {
        }, 200, null);
        this._level.cm.__add(function(): Void { this.hidden = false; }, 0, null);
        this._level.cm.__add(() -> this.enableRepelling(), 0, null);
        if (this.revealer != null) {
            this._level.cm.__add(function() {
        var arg0Revealer: Entity = this.revealer;
        var dir: Int = (arg0Revealer == null ? this.dir : ((this.cx + this.xr) * 24.0 > (arg0Revealer.cx + arg0Revealer.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
    }, 0, null);
            this._level.cm.__add(() -> this.addThreat(this.revealer, 100.0), 0, null);
        }
        this._level.cm.__add(function(): Void { this.visible = true; }, 0, null);
        this._level.cm.__add(() -> this.lockAiS(this.revealDurationS), 0, null);
        this._level.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        var arg0Cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(262144000);
        arg0Cd._setF(260046848, ((get2 == null ? 0.0 : get2.frames)) / this.cd.baseFps * 0.75 * arg0Cd2.baseFps, false);
    }, 0, null);
        this._level.cm.__add(function(): Void { this.isAwake = true; }, 0, null);
        this._level.cm.__add(() -> this.enablePhysics(), 0, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(262144000) && !this.cd._hasSetF(507510784, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.riseFromGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cd._getRatio(262144000), null);
        }
        if (!super.aiLocked() && !super.hasSkillCharging() && (this.spr.groupName == "atk" || this.spr.groupName == "hit" || this.spr.groupName == "atkLoad")) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public function changeStatueGlowColor(inner: Int, outer: Int): Void {
        if (this.glowShader != null) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: inner, outer: outer }];
            this.glowShader.setGlowDatas(colorsData);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AxeStatue.__eclids;
    }
}
