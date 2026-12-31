// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_14377;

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
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/unstableWorm.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/unstableWorm_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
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
        atk.dynOnTouchEntity = function(this_: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
    }

    public override function getMovePauseMul(): Float {
        return super.getMovePauseMul() + (this.aTarget != null ? 0.25 : 1.0);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() + (this.aTarget != null ? 2 : 1);
    }

    public override function onDie(): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("egg");
        for (i in 0...cast(inf.props.count, Int)) {
            var g: en.Grenade = new en.Grenade(this, 3.0);
            g.init();
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventOn(loaderTmp.loadCache("sfx/enm/enm_leech_egg_charge.wav", hxd.res.Sound), g, null, null, null);
            var value: Float = 0.05 + Math.random() * 0.3;
            var value2: Float = 0.1 + Math.random() * 0.5;
            g.throwFree(value * (i % 2 == 0 ? -1 : 1), -value2);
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
            gCd._setF(369098752, (value3 + value4) * g.cd.baseFps, false);
            g.onTrigger = function(): Void {
        var e: tool.Team.TeamIterator;
        var value5: Float;
        var value6: Float;
        var power3: Float;
        var value7: Float;
        var value8: Float;
        var value9: Float;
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
            var e1: Entity = e.next();
            if (e1 == null) {
                value5 = 99999.0;
            } else {
                if (e1 == null) {
                    value6 = 99999.0;
                } else {
                    var value10: Float = g.cx + g.xr - (e1.cx + e1.xr);
                    var value11: Float = g.cy + g.yr - 0.020833333333333332 * g.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    value6 = value10 * value10 + value11 * value11;
                }
                value5 = Math.sqrt(value6);
            }
            if (r >= value5) {
                tool.atk.AttackUtils.hit(a, e1);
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
                                var value13: Float = (Type.typeof(power5[0]) == Type.ValueType.TInt ? Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) : value12);
                                power3 = value13;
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
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
            var flag: Bool = (null != null ? infosFlagsProps.genFlags & 1 << cast(null, Int) != 0 : (null != null ? infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0 : (null != null ? infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0 : null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0))));
            if (flag) {
                for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                    if (listCurrentQuadElement == null) {
                        value8 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            value9 = 99999.0;
                        } else {
                            var value14: Float = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var value15: Float = g.cy + g.yr - 0.020833333333333332 * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                            value9 = value14 * value14 + value15 * value15;
                        }
                        value8 = Math.sqrt(value9);
                    }
                    if (value8 < radius) {
                        var value16: Float = power3 * g.getIntensityFromDist(listCurrentQuadElement, radius);
                        if (value16 <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (g.parent != null) {
                            is2 = Std.is(g.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(g.parent, value16, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(g.parent, value16, null, listCurrentQuadElement);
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
        var play: AnimManager = this.spr.get_anim().play("walk", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 2.0;
        }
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
                var spr3: HSprite;
                spr3 = this.spr;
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
                        if (aTarget2._level != null && (aTarget2._level == null ? null : aTarget2._level.map) != null) {
                            var groundMap2: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                            var groundX: Int = aTarget2.cx;
                            var groundY: Int = aTarget2.cy + 1;
                            if (!(groundMap2.hasColl(groundX, groundY) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0)) {
                                if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                    var slopeMap: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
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
                    var flag2: Bool;
                    if (flag) {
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
                                var value3: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                                var value4: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                                value2 = value3 * value3 + value4 * value4;
                            }
                            value = Math.sqrt(value2);
                        }
                        flag2 = value <= dJump;
                    } else {
                        flag2 = false;
                    }
                    var flag3: Bool;
                    if (flag2) {
                        var aTarget4: Entity = this.aTarget;
                        var hasColl: Bool;
                        var rtFlag0:Bool = false;
                        var rtLimit0:Null<Int> = null;
                        var rtOwner0:Entity = this;
                        if (Std.is(aTarget4, en.inter.Door) || Std.is(aTarget4, en.active.EtheralDoorSocle)) {
                            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                            var cx4: Int = aTarget4.cx;
                            var cy2: Int = aTarget4.cy;
                            hasColl = levelMap.hasColl(cx4, cy2);
                        } else {
                            hasColl = false;
                        }
                        if (hasColl) {
                            flag3 = super.sightCheckCase(aTarget4.cx - 1, aTarget4.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget4.cx + 1, aTarget4.cy, (null : Null<Int>));
                        } else {
                            var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var n4: Int = Std.int((aTarget4.cx + aTarget4.xr) * 24.0 / 24.0);
                            var n5: Int = Std.int(((aTarget4.cy + aTarget4.yr) * 24.0 - aTarget4.hei * 0.5) / 24.0);
                            if (rtLimit0 != null) {
                                var n6: Int = n2;
                                var n7: Int = n3;
                                var n8: Int = n4;
                                var n9: Int = n5;
                                var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var levelMap3: LevelMap;
                                var flag4: Bool;
                                if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = (this : Entity)._level.map;
                                        }
                                        if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                            if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                                if (levelMap3.hasColl(n2, n3 + 1)) {
                                                    var rtIndex = n3 - 1;
                                                    flag4 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = true;
                                }
                                var flag5: Bool;
                                if (!flag4) {
                                    var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var rtLimit: Int = cast(rtLimit0, Int);
                                    var n10: Int = n2 + n3 * levelMap4.wid;
                                    if (n10 >= levelMap4.fastSpots.length) {
                                        flag5 = false;
                                    } else {
                                        var fastSpot: SpotFlags = levelMap4.fastSpots[n10];
                                        if (fastSpot != null && (rtLimit > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit != 0) { flag5 = true; } else { flag5 = false; }
                                    }
                                } else {
                                    flag5 = true;
                                }
                                var flag6: Bool;
                                if (flag5) {
                                    var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var levelMap6: LevelMap;
                                    var flag7: Bool;
                                    if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                        if (rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = (this : Entity)._level.map;
                                            }
                                            if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                                if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                                    if (levelMap6.hasColl(n4, n5 + 1)) {
                                                        var rtIndex = n5 - 1;
                                                        flag7 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                                    } else {
                                                        flag7 = true;
                                                    }
                                                } else {
                                                    flag7 = false;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                    var flag8: Bool;
                                    if (!flag7) {
                                        var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                        var rtLimit2: Int = cast(rtLimit0, Int);
                                        var n11: Int = n4 + n5 * levelMap7.wid;
                                        if (n11 >= levelMap7.fastSpots.length) {
                                            flag8 = false;
                                        } else {
                                            var fastSpot2: SpotFlags = levelMap7.fastSpots[n11];
                                            if (fastSpot2 != null && (rtLimit2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit2 != 0) { flag8 = true; } else { flag8 = false; }
                                        }
                                    } else {
                                        flag8 = true;
                                    }
                                    flag6 = !flag8;
                                } else {
                                    flag6 = true;
                                }
                                if (flag6) {
                                    flag3 = false;
                                } else {
                                    var n12: Int = n5 - n3;
                                    var n13: Int = n4 - n2;
                                    var n14: Int = (n12 < 0 ? -n12 : n12);
                                    var n15: Int = (n13 < 0 ? -n13 : n13);
                                    var flag9: Bool = n14 > n15;
                                    if (flag9) {
                                        n6 = n3;
                                        n7 = n2;
                                        n8 = n5;
                                        n9 = n4;
                                    }
                                    if (n8 < n6) {
                                        var n16: Int = n6;
                                        n6 = n8;
                                        n8 = n16;
                                        var n17: Int = n7;
                                        n7 = n9;
                                        n9 = n17;
                                    }
                                    var n18: Int = n8 - n6;
                                    var n19: Int = n9 - n7;
                                    var n20: Int = (n19 < 0 ? -n19 : n19);
                                    var n21: Int = Math.floor(n20);
                                    var n22: Int = Math.floor(n18 / 2.0);
                                    var n23: Int = n7;
                                    var n24: Int = (n7 < n9 ? 1 : -1);
                                    var flag10: Bool = true;
                                    if (flag9) {
                                        for (i in n6...(n8 + 1)) {
                                            var levelMap8: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            var list: Array<Int>;
                                            var flag11: Bool;
                                            if (!(n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                                if (rtFlag0) {
                                                    var levelMap9: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                    if (n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        var collision: Int = levelMap9.collisions[n23 + i * levelMap9.wid];
                                                        if (collision & 8 != 0) {
                                                            if (levelMap9.hasColl(n23, i + 1)) {
                                                                var rtIndex = i - 1;
                                                                flag11 = n23 >= 0 && n23 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n23 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = true;
                                            }
                                            var flag12: Bool;
                                            if (!flag11) {
                                                var levelMap10: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                var rtLimit3: Int = cast(rtLimit0, Int);
                                                var n25: Int = n23 + i * levelMap10.wid;
                                                if (n25 >= levelMap10.fastSpots.length) {
                                                    flag12 = false;
                                                } else {
                                                    var fastSpots2: Array<SpotFlags>;
                                                    var fastSpot3: SpotFlags = levelMap10.fastSpots[n25];
                                                    if (fastSpot3 != null && (rtLimit3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit3 != 0) { flag12 = true; } else { flag12 = false; }
                                                }
                                            } else {
                                                flag12 = true;
                                            }
                                            if (!flag12) {
                                                flag10 = false;
                                                break;
                                            }
                                            n22 -= n21;
                                            if (n22 < 0) {
                                                n23 += n24;
                                                n22 += n18;
                                            }
                                        }
                                    } else {
                                        for (i2 in n6...(n8 + 1)) {
                                            var levelMap11: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            var list2: Array<Int>;
                                            var flag13: Bool;
                                            if (!(i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei ? levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                                if (rtFlag0) {
                                                    var levelMap12: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                    if (i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) {
                                                        var collision2: Int = levelMap12.collisions[i2 + n23 * levelMap12.wid];
                                                        if (collision2 & 8 != 0) {
                                                            if (levelMap12.hasColl(i2, n23 + 1)) {
                                                                var rtIndex = n23 - 1;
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
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                            var flag14: Bool;
                                            if (!flag13) {
                                                var levelMap13: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                var rtLimit4: Int = cast(rtLimit0, Int);
                                                var n26: Int = i2 + n23 * levelMap13.wid;
                                                if (n26 >= levelMap13.fastSpots.length) {
                                                    flag14 = false;
                                                } else {
                                                    var fastSpots3: Array<SpotFlags>;
                                                    var fastSpot4: SpotFlags = levelMap13.fastSpots[n26];
                                                    if (fastSpot4 != null && (rtLimit4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit4 != 0) { flag14 = true; } else { flag14 = false; }
                                                }
                                            } else {
                                                flag14 = true;
                                            }
                                            if (!flag14) {
                                                flag10 = false;
                                                break;
                                            }
                                            n22 -= n21;
                                            if (n22 < 0) {
                                                n23 += n24;
                                                n22 += n18;
                                            }
                                        }
                                    }
                                    flag3 = flag10;
                                }
                            } else {
                                var n27: Int = n2;
                                var n28: Int = n3;
                                var n29: Int = n4;
                                var n30: Int = n5;
                                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                                    flag3 = false;
                                } else {
                                    var n31: Int = n5 - n3;
                                    var n32: Int = n4 - n2;
                                    var n33: Int = (n31 < 0 ? -n31 : n31);
                                    var n34: Int = (n32 < 0 ? -n32 : n32);
                                    var flag15: Bool = n33 > n34;
                                    if (flag15) {
                                        n27 = n3;
                                        n28 = n2;
                                        n29 = n5;
                                        n30 = n4;
                                    }
                                    if (n29 < n27) {
                                        var n35: Int = n27;
                                        n27 = n29;
                                        n29 = n35;
                                        var n36: Int = n28;
                                        n28 = n30;
                                        n30 = n36;
                                    }
                                    var n37: Int = n29 - n27;
                                    var n38: Int = n30 - n28;
                                    var n39: Int = (n38 < 0 ? -n38 : n38);
                                    var n40: Int = Math.floor(n39);
                                    var n41: Int = Math.floor(n37 / 2.0);
                                    var n42: Int = n28;
                                    var n43: Int = (n28 < n30 ? 1 : -1);
                                    var flag16: Bool = true;
                                    if (flag15) {
                                        for (i3 in n27...(n29 + 1)) {
                                            var flag17: Bool = isPositionEmptyWithoutOneWay(n42, i3);
                                            if (!flag17) {
                                                flag16 = false;
                                                break;
                                            }
                                            n41 -= n40;
                                            if (n41 < 0) {
                                                n42 += n43;
                                                n41 += n37;
                                            }
                                        }
                                    } else {
                                        for (i4 in n27...(n29 + 1)) {
                                            var flag18: Bool = isPositionEmptyWithoutOneWay(i4, n42);
                                            if (!flag18) {
                                                flag16 = false;
                                                break;
                                            }
                                            n41 -= n40;
                                            if (n41 < 0) {
                                                n42 += n43;
                                                n41 += n37;
                                            }
                                        }
                                    }
                                    flag3 = flag16;
                                }
                            }
                        }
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
                        if (aTarget5._level != null && (aTarget5._level == null ? null : aTarget5._level.map) != null) {
                            var groundMap: LevelMap = (aTarget5._level == null ? null : aTarget5._level.map);
                            var groundX: Int = aTarget5.cx;
                            var groundY: Int = aTarget5.cy + 1;
                            if (!(groundMap.hasColl(groundX, groundY) && aTarget5.yr >= (aTarget5._level == null ? null : aTarget5._level.map).getGroundYr(aTarget5.cx, aTarget5.cy, aTarget5.xr, aTarget5.yr) && aTarget5.dy == 0.0)) {
                                if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                                    var slopeMap: LevelMap = (aTarget5._level == null ? null : aTarget5._level.map);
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
                    var flag20: Bool;
                    if (flag19) {
                        var aTarget6: Entity = this.aTarget;
                        var value5: Float;
                        if (aTarget6 == null) {
                            value5 = 99999.0;
                        } else {
                            var value6: Float;
                            if (aTarget6 == null) {
                                value6 = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var value7: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var value8: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                                value6 = value7 * value7 + value8 * value8;
                            }
                            value5 = Math.sqrt(value6);
                        }
                        flag20 = value5 <= dJump;
                    } else {
                        flag20 = false;
                    }
                    var flag21: Bool;
                    if (flag20) {
                        var aTarget7: Entity = this.aTarget;
                        var hasColl2: Bool;
                        var rtFlag1:Bool = false;
                        var rtLimit1:Null<Int> = null;
                        var rtOwner1:Entity = this;
                        if (Std.is(aTarget7, en.inter.Door) || Std.is(aTarget7, en.active.EtheralDoorSocle)) {
                            var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                            var cx6: Int = aTarget7.cx;
                            var cy3: Int = aTarget7.cy;
                            hasColl2 = levelMap14.hasColl(cx6, cy3);
                        } else {
                            hasColl2 = false;
                        }
                        if (hasColl2) {
                            flag21 = super.sightCheckCase(aTarget7.cx - 1, aTarget7.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget7.cx + 1, aTarget7.cy, (null : Null<Int>));
                        } else {
                            var n44: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var n45: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var n46: Int = Std.int((aTarget7.cx + aTarget7.xr) * 24.0 / 24.0);
                            var n47: Int = Std.int(((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5) / 24.0);
                            if (rtLimit1 != null) {
                                var n48: Int = n44;
                                var n49: Int = n45;
                                var n50: Int = n46;
                                var n51: Int = n47;
                                var levelMap15: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var levelMap16: LevelMap;
                                var flag22: Bool;
                                if (!(n44 >= 0 && n44 < levelMap15.wid && n45 >= 0 && n45 < levelMap15.hei) || levelMap15.hasColl(n44, n45) && levelMap15.collisions[n44 + n45 * levelMap15.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if ((this : Entity)._level == null) {
                                            levelMap16 = null;
                                        } else {
                                            levelMap16 = (this : Entity)._level.map;
                                        }
                                        if (n44 >= 0 && n44 < levelMap16.wid && n45 >= 0 && n45 < levelMap16.hei) {
                                            if (levelMap16.collisions[n44 + n45 * levelMap16.wid] & 8 != 0) {
                                                if (levelMap16.hasColl(n44, n45 + 1)) {
                                                    var rtIndex = n45 - 1;
                                                    flag22 = n44 >= 0 && n44 < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[n44 + (rtIndex) * levelMap16.wid] & 512 != 0;
                                                } else {
                                                    flag22 = true;
                                                }
                                            } else {
                                                flag22 = false;
                                            }
                                        } else {
                                            flag22 = false;
                                        }
                                    } else {
                                        flag22 = false;
                                    }
                                } else {
                                    flag22 = true;
                                }
                                var flag23: Bool;
                                if (!flag22) {
                                    var levelMap17: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var rtLimit5: Int = cast(rtLimit1, Int);
                                    var n52: Int = n44 + n45 * levelMap17.wid;
                                    if (n52 >= levelMap17.fastSpots.length) {
                                        flag23 = false;
                                    } else {
                                        var fastSpot5: SpotFlags = levelMap17.fastSpots[n52];
                                        if (fastSpot5 != null && (rtLimit5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << rtLimit5 != 0) { flag23 = true; } else { flag23 = false; }
                                    }
                                } else {
                                    flag23 = true;
                                }
                                var flag24: Bool;
                                if (flag23) {
                                    var levelMap18: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var levelMap19: LevelMap;
                                    var flag25: Bool;
                                    if (!(n46 >= 0 && n46 < levelMap18.wid && n47 >= 0 && n47 < levelMap18.hei) || levelMap18.hasColl(n46, n47) && levelMap18.collisions[n46 + n47 * levelMap18.wid] & 4 == 0) {
                                        if (rtFlag1) {
                                            if ((this : Entity)._level == null) {
                                                levelMap19 = null;
                                            } else {
                                                levelMap19 = (this : Entity)._level.map;
                                            }
                                            if (n46 >= 0 && n46 < levelMap19.wid && n47 >= 0 && n47 < levelMap19.hei) {
                                                if (levelMap19.collisions[n46 + n47 * levelMap19.wid] & 8 != 0) {
                                                    if (levelMap19.hasColl(n46, n47 + 1)) {
                                                        var rtIndex = n47 - 1;
                                                        flag25 = n46 >= 0 && n46 < levelMap19.wid && rtIndex >= 0 && rtIndex < levelMap19.hei && levelMap19.collisions[n46 + (rtIndex) * levelMap19.wid] & 512 != 0;
                                                    } else {
                                                        flag25 = true;
                                                    }
                                                } else {
                                                    flag25 = false;
                                                }
                                            } else {
                                                flag25 = false;
                                            }
                                        } else {
                                            flag25 = false;
                                        }
                                    } else {
                                        flag25 = true;
                                    }
                                    var flag26: Bool;
                                    if (!flag25) {
                                        var levelMap20: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                        var rtLimit6: Int = cast(rtLimit1, Int);
                                        var n53: Int = n46 + n47 * levelMap20.wid;
                                        if (n53 >= levelMap20.fastSpots.length) {
                                            flag26 = false;
                                        } else {
                                            var fastSpot6: SpotFlags = levelMap20.fastSpots[n53];
                                            if (fastSpot6 != null && (rtLimit6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << rtLimit6 != 0) { flag26 = true; } else { flag26 = false; }
                                        }
                                    } else {
                                        flag26 = true;
                                    }
                                    flag24 = !flag26;
                                } else {
                                    flag24 = true;
                                }
                                if (flag24) {
                                    flag21 = false;
                                } else {
                                    var n54: Int = n47 - n45;
                                    var n55: Int = n46 - n44;
                                    var n56: Int = (n54 < 0 ? -n54 : n54);
                                    var n57: Int = (n55 < 0 ? -n55 : n55);
                                    var flag27: Bool = n56 > n57;
                                    if (flag27) {
                                        n48 = n45;
                                        n49 = n44;
                                        n50 = n47;
                                        n51 = n46;
                                    }
                                    if (n50 < n48) {
                                        var n58: Int = n48;
                                        n48 = n50;
                                        n50 = n58;
                                        var n59: Int = n49;
                                        n49 = n51;
                                        n51 = n59;
                                    }
                                    var n60: Int = n50 - n48;
                                    var n61: Int = n51 - n49;
                                    var n62: Int = (n61 < 0 ? -n61 : n61);
                                    var n63: Int = Math.floor(n62);
                                    var n64: Int = Math.floor(n60 / 2.0);
                                    var n65: Int = n49;
                                    var n66: Int = (n49 < n51 ? 1 : -1);
                                    var flag28: Bool = true;
                                    if (flag27) {
                                        for (i5 in n48...(n50 + 1)) {
                                            var levelMap21: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                            var list3: Array<Int>;
                                            var flag29: Bool;
                                            if (!(n65 >= 0 && n65 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) || (n65 >= 0 && n65 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei ? levelMap21.collisions[n65 + i5 * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[n65 + i5 * levelMap21.wid] & 4 == 0) {
                                                if (rtFlag1) {
                                                    var levelMap22: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                                    if (n65 >= 0 && n65 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                                        var collision3: Int = levelMap22.collisions[n65 + i5 * levelMap22.wid];
                                                        if (collision3 & 8 != 0) {
                                                            if (levelMap22.hasColl(n65, i5 + 1)) {
                                                                var rtIndex = i5 - 1;
                                                                flag29 = n65 >= 0 && n65 < levelMap22.wid && rtIndex >= 0 && rtIndex < levelMap22.hei && levelMap22.collisions[n65 + (rtIndex) * levelMap22.wid] & 512 != 0;
                                                            } else {
                                                                flag29 = true;
                                                            }
                                                        } else {
                                                            flag29 = false;
                                                        }
                                                    } else {
                                                        flag29 = false;
                                                    }
                                                } else {
                                                    flag29 = false;
                                                }
                                            } else {
                                                flag29 = true;
                                            }
                                            var flag30: Bool;
                                            if (!flag29) {
                                                var levelMap23: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                                var rtLimit7: Int = cast(rtLimit1, Int);
                                                var n67: Int = n65 + i5 * levelMap23.wid;
                                                if (n67 >= levelMap23.fastSpots.length) {
                                                    flag30 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    var fastSpot7: SpotFlags = levelMap23.fastSpots[n67];
                                                    if (fastSpot7 != null && (rtLimit7 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << rtLimit7 != 0) { flag30 = true; } else { flag30 = false; }
                                                }
                                            } else {
                                                flag30 = true;
                                            }
                                            if (!flag30) {
                                                flag28 = false;
                                                break;
                                            }
                                            n64 -= n63;
                                            if (n64 < 0) {
                                                n65 += n66;
                                                n64 += n60;
                                            }
                                        }
                                    } else {
                                        for (i6 in n48...(n50 + 1)) {
                                            var levelMap24: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                            var list4: Array<Int>;
                                            var flag31: Bool;
                                            if (!(i6 >= 0 && i6 < levelMap24.wid && n65 >= 0 && n65 < levelMap24.hei) || (i6 >= 0 && i6 < levelMap24.wid && n65 >= 0 && n65 < levelMap24.hei ? levelMap24.collisions[i6 + n65 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i6 + n65 * levelMap24.wid] & 4 == 0) {
                                                if (rtFlag1) {
                                                    var levelMap25: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                                    if (i6 >= 0 && i6 < levelMap25.wid && n65 >= 0 && n65 < levelMap25.hei) {
                                                        var collision4: Int = levelMap25.collisions[i6 + n65 * levelMap25.wid];
                                                        if (collision4 & 8 != 0) {
                                                            if (levelMap25.hasColl(i6, n65 + 1)) {
                                                                var rtIndex = n65 - 1;
                                                                flag31 = i6 >= 0 && i6 < levelMap25.wid && rtIndex >= 0 && rtIndex < levelMap25.hei && levelMap25.collisions[i6 + (rtIndex) * levelMap25.wid] & 512 != 0;
                                                            } else {
                                                                flag31 = true;
                                                            }
                                                        } else {
                                                            flag31 = false;
                                                        }
                                                    } else {
                                                        flag31 = false;
                                                    }
                                                } else {
                                                    flag31 = false;
                                                }
                                            } else {
                                                flag31 = true;
                                            }
                                            var flag32: Bool;
                                            if (!flag31) {
                                                var levelMap26: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                                var rtLimit8: Int = cast(rtLimit1, Int);
                                                var n68: Int = i6 + n65 * levelMap26.wid;
                                                if (n68 >= levelMap26.fastSpots.length) {
                                                    flag32 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    var fastSpot8: SpotFlags = levelMap26.fastSpots[n68];
                                                    if (fastSpot8 != null && (rtLimit8 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << rtLimit8 != 0) { flag32 = true; } else { flag32 = false; }
                                                }
                                            } else {
                                                flag32 = true;
                                            }
                                            if (!flag32) {
                                                flag28 = false;
                                                break;
                                            }
                                            n64 -= n63;
                                            if (n64 < 0) {
                                                n65 += n66;
                                                n64 += n60;
                                            }
                                        }
                                    }
                                    flag21 = flag28;
                                }
                            } else {
                                var n69: Int = n44;
                                var n70: Int = n45;
                                var n71: Int = n46;
                                var n72: Int = n47;
                                var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (rtFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(isPositionEmptyWithoutOneWay2(n44, n45) && isPositionEmptyWithoutOneWay2(n46, n47))) {
                                    flag21 = false;
                                } else {
                                    var n73: Int = n47 - n45;
                                    var n74: Int = n46 - n44;
                                    var n75: Int = (n73 < 0 ? -n73 : n73);
                                    var n76: Int = (n74 < 0 ? -n74 : n74);
                                    var flag33: Bool = n75 > n76;
                                    if (flag33) {
                                        n69 = n45;
                                        n70 = n44;
                                        n71 = n47;
                                        n72 = n46;
                                    }
                                    if (n71 < n69) {
                                        var n77: Int = n69;
                                        n69 = n71;
                                        n71 = n77;
                                        var n78: Int = n70;
                                        n70 = n72;
                                        n72 = n78;
                                    }
                                    var n79: Int = n71 - n69;
                                    var n80: Int = n72 - n70;
                                    var n81: Int = (n80 < 0 ? -n80 : n80);
                                    var n82: Int = Math.floor(n81);
                                    var n83: Int = Math.floor(n79 / 2.0);
                                    var n84: Int = n70;
                                    var n85: Int = (n70 < n72 ? 1 : -1);
                                    var flag34: Bool = true;
                                    if (flag33) {
                                        for (i7 in n69...(n71 + 1)) {
                                            var flag35: Bool = isPositionEmptyWithoutOneWay2(n84, i7);
                                            if (!flag35) {
                                                flag34 = false;
                                                break;
                                            }
                                            n83 -= n82;
                                            if (n83 < 0) {
                                                n84 += n85;
                                                n83 += n79;
                                            }
                                        }
                                    } else {
                                        for (i8 in n69...(n71 + 1)) {
                                            var flag36: Bool = isPositionEmptyWithoutOneWay2(i8, n84);
                                            if (!flag36) {
                                                flag34 = false;
                                                break;
                                            }
                                            n83 -= n82;
                                            if (n83 < 0) {
                                                n84 += n85;
                                                n83 += n79;
                                            }
                                        }
                                    }
                                    flag21 = flag34;
                                }
                            }
                        }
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
