// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Worm extends en.Mob {
    public static var __eclids: Array<Int> = [18959, 32068, 38538];

    @:s public var oldDir: Int;
    public var volte: Float;
    public var crawl: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Worm", dmgTier, lifeTier);
        this.oldDir = this.dir;
        this.volte = -1.0;
        this.radius = 18.0;
        this.hei = 30.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Worm {
        var e: en.mob.Worm = new en.mob.Worm(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/unstableWorm.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.unstableWorm_n));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        atk.playReleaseSfx(null, null);
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.35, atk.getCastSpeed(), null);
        var anim: libs.heaps.slib.AnimManager = this.spr.get_anim();
        anim.play("atk", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 9.0;
        }
    };
        atk.dynOnTouchEntity = function(e: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        };
    }

    public override function getMovePauseMul(): Float {
        return super.getMovePauseMul() + (this.aTarget != null ? 0.25 : 1.0);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() + (this.aTarget != null ? 2 : 1);
    }

    public override function onDie(): Void {
        var inf: Data.Mob_skill = super.getOldSkillInfos("egg");
        for (i in 0...cast(inf.props.count, Int)) {
            var g: en.Grenade = new en.Grenade(this, 3.0);
            g.init();
            this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_leech_egg_charge, g, null, null, null);
            var rand: Float = 0.05 + Math.random() * 0.3;
            var rand2: Float = 0.1 + Math.random() * 0.5;
            g.throwFree(rand * (i % 2 == 0 ? -1 : 1), -rand2);
            var gSpr: HSprite = g.spr;
            var rtVisualLibrary:SpriteLib = null;
            var rtVisualFrame:Int = 0;
            if (rtVisualLibrary != null) {
                if (rtVisualLibrary.pages == null || rtVisualLibrary.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (gSpr.allocated && gSpr.lib != null) {
                    gSpr.lib.removeChild(gSpr);
                }
                gSpr.lib = rtVisualLibrary;
                if (gSpr.allocated) {
                    gSpr.lib.addChild(gSpr);
                }
                if (gSpr.pivot.isUndefined) {
                    var pivot: SpritePivot = gSpr.pivot;
                    pivot.centerFactorX = gSpr.lib.defaultCenterX;
                    pivot.centerFactorY = gSpr.lib.defaultCenterY;
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
                }
            }
            if ("egg" != gSpr.groupName) {
                gSpr.groupName = "egg";
            }
            if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
                var lib3: SpriteLib = gSpr.lib;
                var groupName2: String = gSpr.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                gSpr.group = currentGroup;
                var lib2: SpriteLib = gSpr.lib;
                var groupName3: String = gSpr.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[rtVisualFrame]);
                gSpr.frameData = frame;
                if (gSpr.frameData == null) {
                    throw 'Unknown frame: ${gSpr.groupName}(${rtVisualFrame})';
                }
                if (gSpr.rawTile == null) {
                    gSpr.rawTile = gSpr.lib.pages[gSpr.frameData.page].clone();
                } else {
                    gSpr.rawTile.setTexture(gSpr.lib.pages[gSpr.frameData.page].innerTex);
                }
                if (gSpr.lastPage != gSpr.frameData.page && gSpr.onPageChange != null) {
                    gSpr.onPageChange();
                }
                gSpr.lastPage = gSpr.frameData.page;
                gSpr.setFrame(rtVisualFrame);
            } else {
                gSpr.setEmptyTexture();
            }
            g.color = 10106010;
            var value3: Float = cast(inf.props.triggerDelay, Float) + i * 0.25;
            var value4: Float = Math.random() * 0.15;
            var gCd: tool.Cooldown = g.cd;
            var gCd2: tool.Cooldown = g.cd;
            gCd.setF("gTimer", (value3 + value4) * g.cd.baseFps, false);
            g.onTrigger = function(): Void {
        var e: tool.Team.TeamIterator;
        var dist: Float;
        var distSq: Float;
        var power3: Float;
        var value7: Float;
        var value8: Float;
        var distSq2: Float;
        var r: Float = inf.radius;
        g._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 16711680, null);
        g._level.viewport.shakeS(0.15, 0.25, 0.25);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(9);
        a.carrier = g;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (e == null) {
                dist = 99999.0;
            } else {
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = g.cx + g.xr - (e.cx + e.xr);
                    var gCenterY: Float = g.cy + g.yr - 0.020833333333333332 * g.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + gCenterY * gCenterY;
                }
                dist = Math.sqrt(distSq);
            }
            if (r >= dist) {
                tool.atk.AttackUtils.hit(a, e);
            }
        }
        var radius: Float = inf.radius;
        var power: Dynamic = inf.power;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(power);
            switch (typeof) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(var35):
                    if (var35 != hl.types.ArrayBase) {
                        if (var35 != String) {
                            power3 = 0.0;
                        } else {
                            var power4: String = (power == null ? null : Std.string(power));
                            power3 = cast(Std.parseInt("0x" + power4.substr(1, 999)), Int);
                        }
                    } else {
                        var power5: Array<Float> = power;
                        if (power5.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var power6: Float = power5[0];
                                if (rangeRng == null) {
                                    value7 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value7 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value12: Float = power6 * value7;
                                var power: Float = (Type.typeof(power5[0]) == Type.ValueType.TInt ? Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) : value12);
                                power3 = power;
                            } else {
                                power3 = power5[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                power3 = (power5[0] + power5[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var power7: Float = power5[0];
                                    var rangeUpper: Float = power5[1];
                                    power3 = power7 + Math.random() * (rangeUpper - power7);
                                } else {
                                    var power8: Float = power5[0];
                                    var seed2: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    power3 = power8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (power5[1] - power8);
                                }
                            }
                        }
                    }
                default:
                    power3 = 0.0;
            }
        }
        if (!(0.0 >= power3) && g._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: Data.Level_flagsProps = g._level.map.infos.flagsProps;
            if (null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : (null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : (null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
                || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0)))) {
                for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                    if (listCurrentQuadElement == null) {
                        value8 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            distSq2 = 99999.0;
                        } else {
                            var dx: Float = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var gCenterY: Float = g.cy + g.yr - 0.020833333333333332 * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                            distSq2 = dx * dx + gCenterY * gCenterY;
                        }
                        value8 = Math.sqrt(distSq2);
                    }
                    if (value8 < radius) {
                        var baseDmg: Float = power3 * g.getIntensityFromDist(listCurrentQuadElement, radius);
                        if (baseDmg <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (g.parent != null) {
                            is2 = Std.is(g.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
    };
        }
        super.onDie();
    }

    public override function onHorizontalStep(): Void {
        super.onHorizontalStep();
        this.spr.get_anim().play("walk", null, null).setSpeed(2.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.oldDir != this.dir) {
            this.volte = 0.0;
            this.oldDir = this.dir;
        }
        if (this.volte >= 0.0) {
            this.volte += 0.25 * super.get_tmod();
            var spr2: HSprite = this.spr;
            var scaleX: Float = this.sprScaleX * this.dir * (1.0 - 0.45 * Math.sin(3.14 * this.volte));
            spr2.scaleX = scaleX;
            if (this.volte < 0.5) {
                var spr3: HSprite = this.spr;
                spr3.scaleX *= -1.0;
            }
            if (this.volte >= 1.0) {
                this.volte = -1.0;
            }
        }
        var spr4: HSprite = this.spr;
        var rotation: Float = spr4.rotation;
        var value: Float = (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab ? 0.0 : -this.dir * 1.6);
        var sprRotation: Float = this.spr.rotation;
        var value2: Float = value;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var sprRotation2: Float = sprRotation;
        while (sprRotation2 < -3.141592653589793) {
            sprRotation2 += 6.283185307179586;
        }
        while (sprRotation2 > 3.141592653589793) {
            sprRotation2 -= 6.283185307179586;
        }
        var value3: Float = value2 - sprRotation2;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        spr4.rotation = rotation + value3 * 0.4;
    }

    public override function behaviourAi(): Void {
        if (super.get_pf() == null) {
            return;
        }
        var dJump: Int = 6;
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            if (this.aTarget.cx > this.cx) {
                var cx2: Int = this.cx;
                var pf3: Platform = super.get_pf();
                if (cx2 < pf3.left + pf3.wid - 1) {
                    var move2: tool.AutoMove = this.move;
                    var pf: Platform = super.get_pf();
                    var n: Int = pf.left + pf.wid - 1;
                    var aTargetCx: Int = this.aTarget.cx;
                    move2.goto((n < aTargetCx ? n : aTargetCx), super.get_pf().walkY);
                } else {
                    var flag: Bool;
                    if (this.aTarget.cy >= this.cy) {
                        var aTarget2: Entity = this.aTarget;
                        if (aTarget2._level != null && aTarget2.getLevelMap() != null) {
                            var groundMap2: LevelMap = aTarget2.getLevelMap();
                            var groundX: Int = aTarget2.cx;
                            var groundY: Int = aTarget2.cy + 1;
                            if (!(groundMap2.hasColl(groundX, groundY) && aTarget2.yr >= aTarget2.getLevelMap().getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0)) {
                                if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                    var slopeMap: LevelMap = aTarget2.getLevelMap();
                                    var slopeX: Int = aTarget2.cx;
                                    var slopeY: Int = aTarget2.cy;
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
                    } else {
                        flag = false;
                    }
                    var inRange: Bool;
                    if (flag) {
                        var aTarget3: Entity = this.aTarget;
                        var dist: Float;
                        if (aTarget3 == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (aTarget3 == null) {
                                distSq = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var dx: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                                distSq = dx * dx + centerY * centerY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        inRange = dist <= dJump;
                    } else {
                        inRange = false;
                    }
                    var flag3: Bool;
                    if (inRange) {
                        var aTarget4: Entity = this.aTarget;
                        flag3 = this.sightCheck(aTarget4);
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        super.get_mvWalk().hJumpWithoutChecks(this.aTarget.cx - this.cx, 0.5, 1.5);
                    }
                }
            } else {
                if (this.cx > super.get_pf().left) {
                    var move3: tool.AutoMove = this.move;
                    var left: Int = super.get_pf().left;
                    var aTargetCx2: Int = this.aTarget.cx;
                    move3.goto((aTargetCx2 < left ? left : aTargetCx2), super.get_pf().walkY);
                } else {
                    var flag19: Bool;
                    if (this.aTarget.cy >= this.cy) {
                        var aTarget5: Entity = this.aTarget;
                        if (aTarget5._level != null && aTarget5.getLevelMap() != null) {
                            var groundMap: LevelMap = aTarget5.getLevelMap();
                            var groundX: Int = aTarget5.cx;
                            var groundY: Int = aTarget5.cy + 1;
                            if (!(groundMap.hasColl(groundX, groundY) && aTarget5.yr >= aTarget5.getLevelMap().getGroundYr(aTarget5.cx, aTarget5.cy, aTarget5.xr, aTarget5.yr) && aTarget5.dy == 0.0)) {
                                if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                                    var slopeMap: LevelMap = aTarget5.getLevelMap();
                                    var slopeX: Int = aTarget5.cx;
                                    var slopeY: Int = aTarget5.cy;
                                    flag19 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                                } else {
                                    flag19 = false;
                                }
                            } else {
                                flag19 = true;
                            }
                        } else {
                            flag19 = false;
                        }
                    } else {
                        flag19 = false;
                    }
                    var inRange: Bool;
                    if (flag19) {
                        var aTarget6: Entity = this.aTarget;
                        var dist: Float;
                        if (aTarget6 == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (aTarget6 == null) {
                                distSq = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var dx: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                                distSq = dx * dx + centerY * centerY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        inRange = dist <= dJump;
                    } else {
                        inRange = false;
                    }
                    var flag21: Bool;
                    if (inRange) {
                        var aTarget7: Entity = this.aTarget;
                        flag21 = this.sightCheck(aTarget7);
                    } else {
                        flag21 = false;
                    }
                    if (flag21) {
                        super.get_mvWalk().hJumpWithoutChecks(this.aTarget.cx - this.cx, 0.5, 1.5);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Worm.__eclids;
    }
}
