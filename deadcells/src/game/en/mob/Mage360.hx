// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13405;

class Mage360 extends en.Mob {
    public static var __eclids: Array<Int> = [58131, 32068, 38538];

    public var dodge: OldSkill;
    public var leftHandOrb: HSpriteBE;
    public var rightHandOrb: HSpriteBE;
    @:s public var distAngMax: Float = 1.0471666666666668;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Mage360", dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Mage360 {
        var e: en.mob.Mage360 = new en.mob.Mage360(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/mago360_tracks.json", hxd.res.Resource); }));
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/mago360.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/mago360_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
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
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            value = null;
                        } else {
                            value = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0;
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
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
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
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            value = null;
                        } else {
                            value = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0;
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var levelMap3: LevelMap;
        var arg0Cx: Int;
        var n2: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var leftHandOrb2: LevelMap;
        var cx2: Int;
        var cx: Int;
        var flag2: Float;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                arg0Cx = this.cx;
                n2 = this.cy + 1;
                if ((levelMap3.hasColl(arg0Cx, n2)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            leftHandOrb2 = null;
                        } else {
                            leftHandOrb2 = this._level.map;
                        }
                        cx2 = this.cx;
                        cx = this.cy;
                        flag = cx2 >= 0 && cx2 < leftHandOrb2.wid && cx >= 0 && cx < leftHandOrb2.hei && leftHandOrb2.collisions[cx2 + cx * leftHandOrb2.wid] & 512 != 0;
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
            var value2: Float = this.dx + this.bdx;
            flag2 = (value2 < 0.0 ? -value2 : value2);
        } else {
            return false;
        }
        return flag2 >= 0.01;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value3 = ["land"];
        var list: Array<String> = ["idle", "walk"];
        for (item in value3) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "fxMagicOrb", 0);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        if (hSpriteBE._animManager == null) {
            hSpriteBE._animManager = new AnimManager(hSpriteBE);
            if (hSpriteBE.batch != null) {
                hSpriteBE.batch.hasUpdate = true;
            }
            if (hSpriteBE.onAnimManAlloc != null) {
                hSpriteBE.onAnimManAlloc(hSpriteBE._animManager);
            }
        }
        hSpriteBE._animManager.play("fxMagicOrb", 99999, null);
        this.leftHandOrb = hSpriteBE;
        var assetsFx2: SpriteLib = Assets.fx;
        var fxMidAddSb2: HSpriteBatch = this._level.fx.midAddSb;
        if (fxMidAddSb2.tile.isDisposed() && assetsFx2.pages.length == 1) {
            fxMidAddSb2.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var hSpriteBE2: HSpriteBE = new HSpriteBE(fxMidAddSb2, assetsFx2, "fxMagicOrb", 0);
        var pivot3: SpritePivot = hSpriteBE2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        hSpriteBE2.updateTile();
        if (hSpriteBE2._animManager == null) {
            hSpriteBE2._animManager = new AnimManager(hSpriteBE2);
            if (hSpriteBE2.batch != null) {
                hSpriteBE2.batch.hasUpdate = true;
            }
            if (hSpriteBE2.onAnimManAlloc != null) {
                hSpriteBE2.onAnimManAlloc(hSpriteBE2._animManager);
            }
        }
        hSpriteBE2._animManager.play("fxMagicOrb", 99999, null);
        this.rightHandOrb = hSpriteBE2;
        var leftHandOrb2: HSpriteBE = this.leftHandOrb;
        var rtRgbMix229: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        var cx2: Float = value + ((((7819992 : UInt) >>> 16) : UInt) - value) * rtRgbMix229;
        leftHandOrb2.r = Std.int((cx2 > 0.0 ? cx2 + 0.5 : (cx2 < 0.0 ? cx2 - 0.5 : 0.0))) / 255.0;
        var value4: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value5: Float = value4 + ((((7819992 : UInt) >>> 8 & 255) : UInt) - value4) * rtRgbMix229;
        leftHandOrb2.g = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) / 255.0;
        var value6: Float = (((16777215 : UInt) & 255) : UInt);
        var value7: Float = value6 + ((((7819992 : UInt) & 255) : UInt) - value6) * rtRgbMix229;
        leftHandOrb2.b = Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) / 255.0;
        var rightHandOrb2: HSpriteBE = this.rightHandOrb;
        var rtRgbMix239: Float = 1.0;
        var value8: Float = (((16777215 : UInt) >>> 16) : UInt);
        var value9: Float = value8 + ((((7819992 : UInt) >>> 16) : UInt) - value8) * rtRgbMix239;
        rightHandOrb2.r = Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) / 255.0;
        var value10: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value11: Float = value10 + ((((7819992 : UInt) >>> 8 & 255) : UInt) - value10) * rtRgbMix239;
        rightHandOrb2.g = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / 255.0;
        var value12: Float = (((16777215 : UInt) & 255) : UInt);
        var value13: Float = value12 + ((((7819992 : UInt) & 255) : UInt) - value12) * rtRgbMix239;
        rightHandOrb2.b = Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) / 255.0;
        var leftHandOrb3: HSpriteBE = this.leftHandOrb;
        var pivot4: SpritePivot = leftHandOrb3.pivot;
        pivot4.centerFactorX = 0.5;
        pivot4.centerFactorY = 0.5;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        leftHandOrb3.updateTile();
        var rightHandOrb3: HSpriteBE = this.rightHandOrb;
        var pivot5: SpritePivot = rightHandOrb3.pivot;
        pivot5.centerFactorX = 0.5;
        pivot5.centerFactorY = 0.5;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        rightHandOrb3.updateTile();
    }

    public override function dispose(): Void {
        super.dispose();
        this.leftHandOrb.remove();
        this.rightHandOrb.remove();
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 72.0;
    }

    public override function onDie(): Void {
        super.onDie();
        this.leftHandOrb.remove();
        this.rightHandOrb.remove();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var shootAng: Null<Float> = 0.0;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(cast 11);
        atk.dynOnAttackAnim = function() {
        this.spr.get_anim().play("cast", null, null).loop(null);
        this.lookAt(this.aTarget);
    };
        atk.dynOnChargeStart = () -> {
        var leftHandOrb: HSpriteBE = this.leftHandOrb;
        if (leftHandOrb._animManager == null) {
            leftHandOrb._animManager = new AnimManager(leftHandOrb);
            if (leftHandOrb.batch != null) {
                leftHandOrb.batch.hasUpdate = true;
            }
            if (leftHandOrb.onAnimManAlloc != null) {
                leftHandOrb.onAnimManAlloc(leftHandOrb._animManager);
            }
        }
        var loop2: AnimManager = leftHandOrb._animManager.play("fxMagicOrbCast", null, null).loop(null);
        var castSpeed: Float = atk.getCastSpeed();
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = castSpeed;
        }
        var rightHandOrb: HSpriteBE = this.rightHandOrb;
        if (rightHandOrb._animManager == null) {
            rightHandOrb._animManager = new AnimManager(rightHandOrb);
            if (rightHandOrb.batch != null) {
                rightHandOrb.batch.hasUpdate = true;
            }
            if (rightHandOrb.onAnimManAlloc != null) {
                rightHandOrb.onAnimManAlloc(rightHandOrb._animManager);
            }
        }
        var loop3: AnimManager = rightHandOrb._animManager.play("fxMagicOrbCast", null, null).loop(null);
        var castSpeed2: Float = atk.getCastSpeed();
        if (!loop3.destroyed && loop3.stack.length > 0) {
            loop3.stack[loop3.stack.length - 1].speed = castSpeed2;
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnCharging = (this_) -> {
        var aTarget2: Entity = this.aTarget;
        if ((aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) != this.dir) {
            atk.interrupt();
        } else {
            this._level.fx.chargeMage360(this, this_, 7819992, 13186677);
        }
        return;
    };
        atk.dynOnAnnounce = () -> {
        var value: Float;
        var value2: Float;
        var aTarget2: Entity = this.aTarget;
        var value3: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX()));
        var aTarget3: Entity = this.aTarget;
        var value4: Float = ((aTarget3 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) == 1 ? 0.0 : 3.14);
        var value5: Float = value3;
        while (value5 < -3.141592653589793) {
            value5 += 6.283185307179586;
        }
        while (value5 > 3.141592653589793) {
            value5 -= 6.283185307179586;
        }
        var value6: Float = value4;
        while (value6 < -3.141592653589793) {
            value6 += 6.283185307179586;
        }
        while (value6 > 3.141592653589793) {
            value6 -= 6.283185307179586;
        }
        var value7: Float = value5 - value6;
        while (value7 < -3.141592653589793) {
            value7 += 6.283185307179586;
        }
        while (value7 > 3.141592653589793) {
            value7 -= 6.283185307179586;
        }
        var ang: Null<Float> = ((value7 < 0.0 ? -value7 : value7) < this.distAngMax ? value3 : null);
        shootAng = ((ang != null ? ang : shootAng) : Null<Float>);
        var fx2: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        var shootAng2: Null<Float> = shootAng;
        var aTarget4: Entity = this.aTarget;
        if (aTarget4 == null) {
            value = 99999.0;
        } else {
            if (aTarget4 == null) {
                value2 = 99999.0;
            } else {
                var value8: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                var value9: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                value2 = value8 * value8 + value9 * value9;
            }
            value = Math.sqrt(value2);
        }
        fx2.linePreview(shootX, shootY, cast(shootAng2, Float), 24.0 * (value < 10.0 ? value : 10.0), 0.6, 7819992, null);
        return;
    };
        atk.dynOnExecute = function(value10: Float): Void {
            atk.playReleaseSfx(null, null);
            var magicBall: en.bu.MagicBall = new en.bu.MagicBall(this, tool.atk.AttackUtils.createFromMob(this, inf.power, null), cast(shootAng, Float), cast(inf.props.speed, Float), 7819992);
            magicBall.init();
            this._level.fx.playAnimOld("shot", (magicBall.cx + magicBall.xr) * 24.0, (magicBall.cy + magicBall.yr) * 24.0 - magicBall.hei * 0.5, this.dir, null, null, null);
            magicBall.maxDist = (cast 11) * 1.5 * 24.0;
            magicBall.tail = en.BulletTail.Line(7819992, 1.0, null);
            var spr: HSprite = magicBall.spr;
            spr.scaleX = 1.0;
            spr.scaleY = 1.0;
            magicBall.ignoreWalls = true;
            this._level.fx.shoot(this.get_shootX(), this.get_shootY(), cast(shootAng, Float), 7819992);
            var leftHandOrb: HSpriteBE = this.leftHandOrb;
            if (leftHandOrb._animManager == null) {
                leftHandOrb._animManager = new AnimManager(leftHandOrb);
                if (leftHandOrb.batch != null) {
                    leftHandOrb.batch.hasUpdate = true;
                }
                if (leftHandOrb.onAnimManAlloc != null) {
                    leftHandOrb.onAnimManAlloc(leftHandOrb._animManager);
                }
            }
            leftHandOrb._animManager.play("fxMagicOrb", null, null).loop(null);
            var rightHandOrb: HSpriteBE = this.rightHandOrb;
            if (rightHandOrb._animManager == null) {
                rightHandOrb._animManager = new AnimManager(rightHandOrb);
                if (rightHandOrb.batch != null) {
                    rightHandOrb.batch.hasUpdate = true;
                }
                if (rightHandOrb.onAnimManAlloc != null) {
                    rightHandOrb.onAnimManAlloc(rightHandOrb._animManager);
                }
            }
            rightHandOrb._animManager.play("fxMagicOrb", null, null).loop(null);
        };
        atk.canUseOn = (this_) -> {
        var aTarget2: Entity = this.aTarget;
        var value11: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX()));
        var aTarget3: Entity = this.aTarget;
        var value12: Float = ((aTarget3 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) == 1 ? 0.0 : 3.14);
        var value13: Float = value11;
        while (value13 < -3.141592653589793) {
            value13 += 6.283185307179586;
        }
        while (value13 > 3.141592653589793) {
            value13 -= 6.283185307179586;
        }
        var value14: Float = value12;
        while (value14 < -3.141592653589793) {
            value14 += 6.283185307179586;
        }
        while (value14 > 3.141592653589793) {
            value14 -= 6.283185307179586;
        }
        var value5: Float = value13 - value14;
        while (value5 < -3.141592653589793) {
            value5 += 6.283185307179586;
        }
        while (value5 > 3.141592653589793) {
            value5 -= 6.283185307179586;
        }
        shootAng = (((value5 < 0.0 ? -value5 : value5) < this.distAngMax ? value11 : null) : Null<Float>);
        return shootAng != null;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("dodge");
        this.dodge = new OldSkill(inf1.id, this, (this_) -> {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        this.get_mvWalk().hJump(cast(this.dodge.data, Int) * cast(inf1.props.distance, Float), 0.5, 2.0, false);
        return;
    });
        this.dodge.setTimers(inf1.charge, inf1.coolDown, null);
    }

    public override function inDetectArea(e: Entity): Bool {
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var flag: Bool;
        if (roomAt != null) {
            var roomAt2: Room;
            if (e._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
            }
            if (roomAt2 != null) {
                var n: Int;
                if (this._level == null) {
                    n = -1;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                    n = cellToRoom;
                }
                var n2: Int;
                if (e._level == null) {
                    n2 = -1;
                } else {
                    var levelMap4: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                    n2 = cellToRoom2;
                }
                flag = n == n2 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var value: Float;
        if (flag) {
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

        var value5: Float;
        if (this.affects[33].length > 0) {
            var value6: Float = this.cy - e.cy;
            value5 = ((value6 < 0.0 ? -value6 : value6) <= 3.0 ? 0.75 : 0.4);
        } else {
            value5 = 1.0;
        }
        return value <= (cast 15) * value5;
        } else {
            return false;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "cast" && !super.aiLocked()) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
        if (!this.cd._hasSetF(-2134900736, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.shooterOrb(this.get_shootX(), this.get_shootY(), 7819992);
        }
        var lp: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("miniOrbA");
        var rp: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("miniOrbB");
        var px: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        var py: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        var leftHandOrb: HSpriteBE = this.leftHandOrb;
        var x: Float = px + (lp : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        var y: Float = py + (lp : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        leftHandOrb.x = x;
        leftHandOrb.y = y;
        var rightHandOrb: HSpriteBE = this.rightHandOrb;
        var x2: Float = px + (rp : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        var y2: Float = py + (rp : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        rightHandOrb.x = x2;
        rightHandOrb.y = y2;
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var aTarget3: Entity = this.aTarget;
            var value: Float;
            if (aTarget3 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget3 == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if ((cast 11) >= value) {
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("shoot");
                var a: tool.skill.OldMobSkill;
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                a = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                var flag2: Bool;
                if (a.getTouchingAreaFor(this.aTarget) != null && !a.canUseOn(this.aTarget) && super.get_pf() != null) {
                    var pf2: Platform;
                    pf2 = super.get_pf();
                    var cx3: Int;
                    cx3 = this.cx;
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var dir: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                    var n: Int = (-dir == -1 ? cx3 - pf2.left : pf2.left + pf2.wid - 1 - cx3);
                    flag2 = n > 2;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var dodge2: OldSkill;
                    dodge2 = this.dodge;
                    dodge2.prepare(-(aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1)));
                }
                this.move.stop();
                var inf: Rows.MobSkillRow;
                inf = super.getOldSkillInfos("dodge");
                var aTarget6: Entity;
                aTarget6 = this.aTarget;
                var value5: Float;
                if (aTarget6 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (aTarget6 == null) {
                        value6 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value7: Float;
                        value7 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                        var value8: Float;
                        value8 = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                        value6 = value7 * value7 + value8 * value8;
                    }
                    value5 = Math.sqrt(value6);
                }
                var flag3: Bool;
                if ((cast 11) - cast(inf.props.distance, Float) >= value5) {
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    var dir2: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                    var value9: Float;
                    if (super.get_pf() == null) {
                        value9 = 0.0;
                    } else {
                        var value10: Float;
                        value10 = this.cx + this.xr;
                        var left: Int;
                        if (dir2 == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf3: Platform;
                            pf3 = super.get_pf();
                            left = pf3.left + pf3.wid - 1 + 1;
                        }
                        var value11: Float;
                        value11 = value10 - left;
                        value9 = (value11 < 0.0 ? -value11 : value11);
                    }
                    flag3 = value9 < cast(inf.props.distance, Float);
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var aTarget7: Entity;
                    aTarget7 = this.aTarget;
                    var dodge3: OldSkill;
                    dodge3 = this.dodge;
                    dodge3.prepare(-(aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1)));
                } else {
                    super.lookAtDelayed(this.aTarget);
                }
            } else {
                var aTarget8: Entity;
                aTarget8 = this.aTarget;
                var dir3: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                var value12: Float;
                if (super.get_pf() == null) {
                    value12 = 0.0;
                } else {
                    var value13: Float;
                    value13 = this.cx + this.xr;
                    var left2: Int;
                    if (dir3 == -1) {
                        left2 = super.get_pf().left;
                    } else {
                        var pf4: Platform;
                        pf4 = super.get_pf();
                        left2 = pf4.left + pf4.wid - 1 + 1;
                    }
                    var value14: Float;
                    value14 = value13 - left2;
                    value12 = (value14 < 0.0 ? -value14 : value14);
                }
                if (value12 <= 1.0) {
                    super.lookAtDelayed(this.aTarget);
                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                } else {
                    var move: tool.AutoMove;
                    move = this.move;
                    var pf5: Platform;
                    pf5 = super.get_pf();
                    var aTarget9: Entity;
                    aTarget9 = this.aTarget;
                    move.goto(((aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1)) == -1 ? pf5.left : pf5.left + pf5.wid - 1), super.get_pf().walkY);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Mage360.__eclids;
    }
}
