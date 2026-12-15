// This file has been completely decompiled.
package en.mob.boss.collector;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class CollectorBomb extends en.Grenade {
    public static var __eclids: Array<Int> = [17578, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.collector.CollectorBomb);

    public var glow: HSprite;
    public var collector: en.mob.boss.Collector;
    public var distGround: Float;
    public var explosionRadius: Float;

    public function new(c: en.mob.boss.Collector, x: Int, y: Int) {
        var var13: LevelMap;
        super(c, null);
        this.collector = c;
        this.color = 16733440;
        super.set_team(c._team);
        this.triggerOnGround = true;
        this.triggerOnTouchOpponent = false;
        super.setPosCase(x, y, null, null);
        if (this._level == null) {
            var13 = null;
        } else {
            var13 = this._level.map;
        }
        this.distGround = (var13.getGroundY(this.cx, this.cy) + 1) * 24 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.disableFakePhysics();
    }

    public override function throwUsingFakePhysics(cx: Float, cy: Float): Void {
        super.throwUsingFakePhysics(cx, cy);
        this.curvePow = 2.0;
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function init(): Void {
        super.init();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.collector.getOldSkillInfos("bigStomp");
        this.explosionRadius = cast(inf.props.distance, Float) * 24.0;
        this.onTrigger = () -> {
        var o: tool.Team.TeamIterator;
        var var116: Float;
        var var31: Bool;
        var var30: LevelMap;
        var o1Cx3: Int;
        var o1Cy3: Int;
        var wid2: Int;
        var var180: en.mob.boss.collector.CollectorBomb;
        var o1Cx4: Int;
        var var183: Int;
        var o1Cy4: Int;
        var sightCheckCase2: Bool;
        var var186: en.mob.boss.collector.CollectorBomb;
        var o1Cx5: Int;
        var var189: Int;
        var o1Cy5: Int;
        var var194: Bool;
        var var195: Bool;
        var var196: en.mob.boss.collector.CollectorBomb;
        var cx4: Int;
        var cx5: Float;
        var var199: en.mob.boss.collector.CollectorBomb;
        var xr3: Float;
        var var206: Int;
        var var207: en.mob.boss.collector.CollectorBomb;
        var cy4: Int;
        var cy5: Float;
        var var210: en.mob.boss.collector.CollectorBomb;
        var yr3: Float;
        var var214: Float;
        var var215: en.mob.boss.collector.CollectorBomb;
        var hei5: Float;
        var var222: Int;
        var o1Cx6: Int;
        var o1Cx7: Float;
        var o1Xr2: Float;
        var var231: Int;
        var o1Cy6: Int;
        var o1Cy7: Float;
        var o1Yr2: Float;
        var var237: Float;
        var o1Hei2: Float;
        var var244: Int;
        var var245: Int;
        var var40: Int;
        var var41: Int;
        var var42: Int;
        var var247: LevelMap;
        var wid3: Int;
        var var266: Bool;
        var wid5: Int;
        var var34: LevelMap;
        var var48: Bool;
        var var333: LevelMap;
        var var335: Int;
        var wid6: Int;
        var var338: Int;
        var var51: Bool;
        var fastSpots2: Array<Dynamic>;
        var var52: SpotFlags;
        var var343: Int;
        var var349: LevelMap;
        var wid7: Int;
        var var371: Bool;
        var wid8: Int;
        var var46: LevelMap;
        var var55: Bool;
        var var440: LevelMap;
        var var442: Int;
        var wid9: Int;
        var var445: Int;
        var var56: Bool;
        var fastSpots3: Array<Dynamic>;
        var var450: SpotFlags;
        var var454: Int;
        var var459: Bool;
        var var462: Int;
        var var463: Int;
        var var465: Int;
        var var467: Int;
        var var468: Bool;
        var var469: Int;
        var var470: Int;
        var var471: Int;
        var var472: Int;
        var var474: Int;
        var var478: Int;
        var var60: Int;
        var var61: Int;
        var var479: Bool;
        var var63: Int;
        var var482: LevelMap;
        var wid4: Int;
        var var501: Bool;
        var wid10: Int;
        var var515: LevelMap;
        var var69: Bool;
        var var569: LevelMap;
        var var571: Int;
        var wid11: Int;
        var var574: Int;
        var var71: Bool;
        var fastSpots4: Array<Dynamic>;
        var var579: SpotFlags;
        var var583: Int;
        var var589: Int;
        var var595: Int;
        var var598: LevelMap;
        var wid12: Int;
        var var620: Bool;
        var wid13: Int;
        var var634: LevelMap;
        var var689: Bool;
        var var691: LevelMap;
        var var693: Int;
        var wid14: Int;
        var var696: Int;
        var var699: Bool;
        var fastSpots5: Array<Dynamic>;
        var var702: SpotFlags;
        var var706: Int;
        var var712: Int;
        var var716: Int;
        var var717: Int;
        var var718: Int;
        var var719: Int;
        var var72: ((Int, Int) -> Bool);
        var var725: Int;
        var var726: Int;
        var var728: Int;
        var var730: Int;
        var var731: Bool;
        var var732: Int;
        var var733: Int;
        var var734: Int;
        var var735: Int;
        var var739: Int;
        var var743: Int;
        var var744: Int;
        var var745: Int;
        var var746: Bool;
        var var749: Int;
        var var753: Int;
        var var759: Int;
        var var763: Int;
        var collector3: en.mob.boss.Collector;
        var var75: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var a: tool.atk.AttackData;
        var var786: Float;
        var var89: String;
        var var85: Array<Float>;
        var var805: Float;
        var var814: Float;
        var var819: Float;
        var var832: Float;
        var var845: Float;
        var var863: Float;
        var var879: Float;
        var var887: Float;
        var var925: Float;
        var var927: Float;
        var var929: en.mob.boss.collector.CollectorBomb;
        var cx6: Int;
        var cx7: Float;
        var var932: en.mob.boss.collector.CollectorBomb;
        var xr4: Float;
        var var934: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var939: Float;
        var var940: en.mob.boss.collector.CollectorBomb;
        var cy6: Int;
        var cy7: Float;
        var var943: en.mob.boss.collector.CollectorBomb;
        var yr4: Float;
        var var945: Float;
        var var946: en.mob.boss.collector.CollectorBomb;
        var hei2: Float;
        var var948: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var952: Float;
        var hei3: Float;
        var var954: Float;
        var intensityFromDist: Float;
        var var962: Float;
        var var964: Bool;
        var var967: en.mob.boss.collector.CollectorBomb;
        var parent2: Entity;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.explosionRadius, 16729927, 4717055);
        var collector2: en.mob.boss.Collector = this.collector;
        if (collector2._team == null) {
            o = null;
        } else {
            var var112: tool.Team = collector2._team;
            o = var112.opponentsIterator.reset(var112);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            if (o1 == null) {
                var116 = 99999.0;
            } else {
                var var117: en.mob.boss.collector.CollectorBomb = this;
                var cx2: Int = var117.cx;
                var cx3: Float = var117.cx;
                var var120: en.mob.boss.collector.CollectorBomb = this;
                var xr2: Float = var120.xr;
                var var124: Float = (cx3 + var120.xr) * 24.0;
                var var125: en.mob.boss.collector.CollectorBomb = this;
                var cy2: Int = var125.cy;
                var cy3: Float = var125.cy;
                var var128: en.mob.boss.collector.CollectorBomb = this;
                var yr2: Float = var128.yr;
                var var132: Float = (cy3 + var128.yr) * 24.0;
                var var133: en.mob.boss.collector.CollectorBomb = this;
                var hei4: Float = var133.hei;
                var var136: Float = var132 - var133.hei * 0.5;
                var o1Cx: Int = o1.cx;
                var o1Cx2: Float = o1.cx;
                var o1Xr: Float = o1.xr;
                var var142: Float = (o1Cx2 + o1.xr) * 24.0;
                var o1Cy: Int = o1.cy;
                var o1Cy2: Float = o1.cy;
                var o1Yr: Float = o1.yr;
                var var147: Float = (o1Cy2 + o1.yr) * 24.0;
                var o1Hei: Float = o1.hei;
                var var149: Float = o1.hei * 0.5;
                var116 = Math.sqrt((var124 - var142) * (var124 - var142) + (var136 - (var147 - var149)) * (var136 - (var147 - var149)));
            }
            if (this.explosionRadius >= var116) {
                var var20: Entity = this;
                if (!Std.is(o1, en.inter.Door) && !Std.is(o1, en.active.EtheralDoorSocle)) {
                    var31 = false;
                } else {
                    if (this._level == null) {
                        var30 = null;
                    } else {
                        var30 = this._level.map;
                    }
                    o1Cx3 = o1.cx;
                    o1Cy3 = o1.cy;
                    if (o1Cx3 >= 0 && o1Cx3 < var30.wid && o1Cy3 >= 0 && o1Cy3 < var30.hei) {
                        wid2 = var30.wid;
                        var31 = var30.collisions[o1Cx3 + o1Cy3 * var30.wid] & 1 != 0;
                    } else {
                        var31 = true;
                    }
                }
                if (var31) {
                    var180 = this;
                    o1Cx4 = o1.cx;
                    var183 = o1.cx - 1;
                    o1Cy4 = o1.cy;
                    sightCheckCase2 = var180.sightCheckCase(var183, o1.cy, false, null);
                    if (!sightCheckCase2) {
                        var186 = this;
                        o1Cx5 = o1.cx;
                        var189 = o1.cx + 1;
                        o1Cy5 = o1.cy;
                        var194 = var186.sightCheckCase(var189, o1.cy, false, null);
                    } else {
                        var194 = true;
                    }
                    var195 = var194;
                } else {
                    var196 = this;
                    cx4 = var196.cx;
                    cx5 = var196.cx;
                    var199 = this;
                    xr3 = var199.xr;
                    var206 = Std.int((cx5 + var199.xr) * 24.0 / 24.0);
                    var207 = this;
                    cy4 = var207.cy;
                    cy5 = var207.cy;
                    var210 = this;
                    yr3 = var210.yr;
                    var214 = (cy5 + var210.yr) * 24.0;
                    var215 = this;
                    hei5 = var215.hei;
                    var222 = Std.int((var214 - var215.hei * 0.5) / 24.0);
                    o1Cx6 = o1.cx;
                    o1Cx7 = o1.cx;
                    o1Xr2 = o1.xr;
                    var231 = Std.int((o1Cx7 + o1.xr) * 24.0 / 24.0);
                    o1Cy6 = o1.cy;
                    o1Cy7 = o1.cy;
                    o1Yr2 = o1.yr;
                    var237 = (o1Cy7 + o1.yr) * 24.0;
                    o1Hei2 = o1.hei;
                    var244 = Std.int((var237 - o1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var245 = var206;
                        var40 = var222;
                        var41 = var231;
                        var42 = var244;
                        if (var20._level == null) {
                            var247 = null;
                        } else {
                            var247 = var20._level.map;
                        }
                        if (var206 >= 0 && var206 < var247.wid && var222 >= 0 && var222 < var247.hei) {
                            if (var206 >= 0 && var206 < var247.wid && var222 >= 0 && var222 < var247.hei) {
                                wid3 = var247.wid;
                                var266 = var247.collisions[var206 + var222 * var247.wid] & 1 != 0;
                            } else {
                                var266 = true;
                            }
                            if (var266) {
                                wid5 = var247.wid;
                                if (var247.collisions[var206 + var222 * var247.wid] & 4 == 0) {
                                    if (false) {
                                        if (var20._level == null) {
                                            var34 = null;
                                        } else {
                                            var34 = var20._level.map;
                                        }
                                        if (var206 >= 0 && var206 < var34.wid && var222 >= 0 && var222 < var34.hei) {
                                            if (var34.collisions[var206 + var222 * var34.wid] & 8 != 0) {
                                                if (var206 < 0 || var206 >= var34.wid || var222 + 1 < 0 || var222 + 1 >= var34.hei || var34.collisions[var206 + (var222 + 1) * var34.wid] & 1 != 0) {
                                                    var48 = var206 >= 0 && var206 < var34.wid && var222 - 1 >= 0 && var222 - 1 < var34.hei && var34.collisions[var206 + (var222 - 1) * var34.wid] & 512 != 0;
                                                } else {
                                                    var48 = true;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = true;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (var20._level == null) {
                                    var34 = null;
                                } else {
                                    var34 = var20._level.map;
                                }
                                if (var206 >= 0 && var206 < var34.wid && var222 >= 0 && var222 < var34.hei) {
                                    if (var34.collisions[var206 + var222 * var34.wid] & 8 != 0) {
                                        if (var206 < 0 || var206 >= var34.wid || var222 + 1 < 0 || var222 + 1 >= var34.hei || var34.collisions[var206 + (var222 + 1) * var34.wid] & 1 != 0) {
                                            var48 = var206 >= 0 && var206 < var34.wid && var222 - 1 >= 0 && var222 - 1 < var34.hei && var34.collisions[var206 + (var222 - 1) * var34.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        if (!var48) {
                            if (var20._level == null) {
                                var333 = null;
                            } else {
                                var333 = var20._level.map;
                            }
                            var335 = cast(null, Int);
                            wid6 = var333.wid;
                            var338 = var206 + var222 * var333.wid;
                            if (var338 >= var333.fastSpots.length) {
                                var51 = false;
                            } else {
                                fastSpots2 = var333.fastSpots;
                                var52 = var333.fastSpots[var338];
                                if (var52 != null) {
                                    if (var335 > 31) {
                                        var343 = var52.high;
                                    } else {
                                        var343 = var52.low;
                                    }
                                    var51 = var343 & 1 << var335 != 0;
                                } else {
                                    var51 = false;
                                }
                            }
                        } else {
                            var51 = true;
                        }
                        if (var51) {
                            if (var20._level == null) {
                                var349 = null;
                            } else {
                                var349 = var20._level.map;
                            }
                            if (var231 >= 0 && var231 < var349.wid && var244 >= 0 && var244 < var349.hei) {
                                if (var231 >= 0 && var231 < var349.wid && var244 >= 0 && var244 < var349.hei) {
                                    wid7 = var349.wid;
                                    var371 = var349.collisions[var231 + var244 * var349.wid] & 1 != 0;
                                } else {
                                    var371 = true;
                                }
                                if (var371) {
                                    wid8 = var349.wid;
                                    if (var349.collisions[var231 + var244 * var349.wid] & 4 == 0) {
                                        if (false) {
                                            if (var20._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = var20._level.map;
                                            }
                                            if (var231 >= 0 && var231 < var46.wid && var244 >= 0 && var244 < var46.hei) {
                                                if (var46.collisions[var231 + var244 * var46.wid] & 8 != 0) {
                                                    if (var231 < 0 || var231 >= var46.wid || var244 + 1 < 0 || var244 + 1 >= var46.hei || var46.collisions[var231 + (var244 + 1) * var46.wid] & 1 != 0) {
                                                        var55 = var231 >= 0 && var231 < var46.wid && var244 - 1 >= 0 && var244 - 1 < var46.hei && var46.collisions[var231 + (var244 - 1) * var46.wid] & 512 != 0;
                                                    } else {
                                                        var55 = true;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                if (false) {
                                    if (var20._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = var20._level.map;
                                    }
                                    if (var231 >= 0 && var231 < var46.wid && var244 >= 0 && var244 < var46.hei) {
                                        if (var46.collisions[var231 + var244 * var46.wid] & 8 != 0) {
                                            if (var231 < 0 || var231 >= var46.wid || var244 + 1 < 0 || var244 + 1 >= var46.hei || var46.collisions[var231 + (var244 + 1) * var46.wid] & 1 != 0) {
                                                var55 = var231 >= 0 && var231 < var46.wid && var244 - 1 >= 0 && var244 - 1 < var46.hei && var46.collisions[var231 + (var244 - 1) * var46.wid] & 512 != 0;
                                            } else {
                                                var55 = true;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = false;
                                }
                            }
                            if (!var55) {
                                if (var20._level == null) {
                                    var440 = null;
                                } else {
                                    var440 = var20._level.map;
                                }
                                var442 = cast(null, Int);
                                wid9 = var440.wid;
                                var445 = var231 + var244 * var440.wid;
                                if (var445 >= var440.fastSpots.length) {
                                    var56 = false;
                                } else {
                                    fastSpots3 = var440.fastSpots;
                                    var450 = var440.fastSpots[var445];
                                    if (var450 != null) {
                                        if (var442 > 31) {
                                            var454 = var450.high;
                                        } else {
                                            var454 = var450.low;
                                        }
                                        var56 = var454 & 1 << var442 != 0;
                                    } else {
                                        var56 = false;
                                    }
                                }
                            } else {
                                var56 = true;
                            }
                            var459 = !var56;
                        } else {
                            var459 = true;
                        }
                        if (var459) {
                            var195 = false;
                        } else {
                            var462 = var244 - var222;
                            var463 = var231 - var206;
                            var465 = (var462 < 0 ? -var462 : var462);
                            var467 = (var463 < 0 ? -var463 : var463);
                            var468 = var465 > var467;
                            if (var465 > var467) {
                                var245 = var222;
                                var40 = var206;
                                var41 = var244;
                                var42 = var231;
                            }
                            if (var41 < var245) {
                                var469 = var245;
                                var245 = var41;
                                var41 = var469;
                                var470 = var40;
                                var40 = var42;
                                var42 = var470;
                            }
                            var471 = var41 - var245;
                            var472 = var42 - var40;
                            var474 = Math.floor((var42 - var40 < 0 ? -var472 : var472));
                            var478 = Math.floor(var471 / 2.0);
                            var60 = var40;
                            var61 = (var40 < var42 ? 1 : -1);
                            var479 = true;
                            if (var468) {
                                var63 = var41 + 1;
                                for (var480 in var245...var63) {
                                    if (var20._level == null) {
                                        var482 = null;
                                    } else {
                                        var482 = var20._level.map;
                                    }
                                    if (var60 >= 0 && var60 < var482.wid && var480 >= 0 && var480 < var482.hei) {
                                        if (var60 >= 0 && var60 < var482.wid && var480 >= 0 && var480 < var482.hei) {
                                            wid4 = var482.wid;
                                            var501 = var482.collisions[var60 + var480 * var482.wid] & 1 != 0;
                                        } else {
                                            var501 = true;
                                        }
                                        if (var501) {
                                            wid10 = var482.wid;
                                            if (var482.collisions[var60 + var480 * var482.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var20._level == null) {
                                                        var515 = null;
                                                    } else {
                                                        var515 = var20._level.map;
                                                    }
                                                    if (var60 >= 0 && var60 < var515.wid && var480 >= 0 && var480 < var515.hei) {
                                                        if (var515.collisions[var60 + var480 * var515.wid] & 8 != 0) {
                                                            if (var60 < 0 || var60 >= var515.wid || var480 + 1 < 0 || var480 + 1 >= var515.hei || var515.collisions[var60 + (var480 + 1) * var515.wid] & 1 != 0) {
                                                                var69 = var60 >= 0 && var60 < var515.wid && var480 - 1 >= 0 && var480 - 1 < var515.hei && var515.collisions[var60 + (var480 - 1) * var515.wid] & 512 != 0;
                                                            } else {
                                                                var69 = true;
                                                            }
                                                        } else {
                                                            var69 = false;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = true;
                                            }
                                        } else {
                                            var69 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var20._level == null) {
                                                var515 = null;
                                            } else {
                                                var515 = var20._level.map;
                                            }
                                            if (var60 >= 0 && var60 < var515.wid && var480 >= 0 && var480 < var515.hei) {
                                                if (var515.collisions[var60 + var480 * var515.wid] & 8 != 0) {
                                                    if (var60 < 0 || var60 >= var515.wid || var480 + 1 < 0 || var480 + 1 >= var515.hei || var515.collisions[var60 + (var480 + 1) * var515.wid] & 1 != 0) {
                                                        var69 = var60 >= 0 && var60 < var515.wid && var480 - 1 >= 0 && var480 - 1 < var515.hei && var515.collisions[var60 + (var480 - 1) * var515.wid] & 512 != 0;
                                                    } else {
                                                        var69 = true;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    }
                                    if (!var69) {
                                        if (var20._level == null) {
                                            var569 = null;
                                        } else {
                                            var569 = var20._level.map;
                                        }
                                        var571 = cast(null, Int);
                                        wid11 = var569.wid;
                                        var574 = var60 + var480 * var569.wid;
                                        if (var574 >= var569.fastSpots.length) {
                                            var71 = false;
                                        } else {
                                            fastSpots4 = var569.fastSpots;
                                            var579 = var569.fastSpots[var574];
                                            if (var579 != null) {
                                                if (var571 > 31) {
                                                    var583 = var579.high;
                                                } else {
                                                    var583 = var579.low;
                                                }
                                                var71 = var583 & 1 << var571 != 0;
                                            } else {
                                                var71 = false;
                                            }
                                        }
                                    } else {
                                        var71 = true;
                                    }
                                    if (!var71) {
                                        var479 = false;
                                        break;
                                    }
                                    var589 = var478 - var474;
                                    var478 = var589;
                                    if (var589 < 0) {
                                        var60 += var61;
                                        var478 += var471;
                                    }
                                }
                            } else {
                                var595 = var41 + 1;
                                for (var596 in var245...var595) {
                                    if (var20._level == null) {
                                        var598 = null;
                                    } else {
                                        var598 = var20._level.map;
                                    }
                                    if (var596 >= 0 && var596 < var598.wid && var60 >= 0 && var60 < var598.hei) {
                                        if (var596 >= 0 && var596 < var598.wid && var60 >= 0 && var60 < var598.hei) {
                                            wid12 = var598.wid;
                                            var620 = var598.collisions[var596 + var60 * var598.wid] & 1 != 0;
                                        } else {
                                            var620 = true;
                                        }
                                        if (var620) {
                                            wid13 = var598.wid;
                                            if (var598.collisions[var596 + var60 * var598.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var20._level == null) {
                                                        var634 = null;
                                                    } else {
                                                        var634 = var20._level.map;
                                                    }
                                                    if (var596 >= 0 && var596 < var634.wid && var60 >= 0 && var60 < var634.hei) {
                                                        if (var634.collisions[var596 + var60 * var634.wid] & 8 != 0) {
                                                            if (var596 < 0 || var596 >= var634.wid || var60 + 1 < 0 || var60 + 1 >= var634.hei || var634.collisions[var596 + (var60 + 1) * var634.wid] & 1 != 0) {
                                                                var689 = var596 >= 0 && var596 < var634.wid && var60 - 1 >= 0 && var60 - 1 < var634.hei && var634.collisions[var596 + (var60 - 1) * var634.wid] & 512 != 0;
                                                            } else {
                                                                var689 = true;
                                                            }
                                                        } else {
                                                            var689 = false;
                                                        }
                                                    } else {
                                                        var689 = false;
                                                    }
                                                } else {
                                                    var689 = false;
                                                }
                                            } else {
                                                var689 = true;
                                            }
                                        } else {
                                            var689 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var20._level == null) {
                                                var634 = null;
                                            } else {
                                                var634 = var20._level.map;
                                            }
                                            if (var596 >= 0 && var596 < var634.wid && var60 >= 0 && var60 < var634.hei) {
                                                if (var634.collisions[var596 + var60 * var634.wid] & 8 != 0) {
                                                    if (var596 < 0 || var596 >= var634.wid || var60 + 1 < 0 || var60 + 1 >= var634.hei || var634.collisions[var596 + (var60 + 1) * var634.wid] & 1 != 0) {
                                                        var689 = var596 >= 0 && var596 < var634.wid && var60 - 1 >= 0 && var60 - 1 < var634.hei && var634.collisions[var596 + (var60 - 1) * var634.wid] & 512 != 0;
                                                    } else {
                                                        var689 = true;
                                                    }
                                                } else {
                                                    var689 = false;
                                                }
                                            } else {
                                                var689 = false;
                                            }
                                        } else {
                                            var689 = false;
                                        }
                                    }
                                    if (!var689) {
                                        if (var20._level == null) {
                                            var691 = null;
                                        } else {
                                            var691 = var20._level.map;
                                        }
                                        var693 = cast(null, Int);
                                        wid14 = var691.wid;
                                        var696 = var596 + var60 * var691.wid;
                                        if (var696 >= var691.fastSpots.length) {
                                            var699 = false;
                                        } else {
                                            fastSpots5 = var691.fastSpots;
                                            var702 = var691.fastSpots[var696];
                                            if (var702 != null) {
                                                if (var693 > 31) {
                                                    var706 = var702.high;
                                                } else {
                                                    var706 = var702.low;
                                                }
                                                var699 = var706 & 1 << var693 != 0;
                                            } else {
                                                var699 = false;
                                            }
                                        }
                                    } else {
                                        var699 = true;
                                    }
                                    if (!var699) {
                                        var479 = false;
                                        break;
                                    }
                                    var712 = var478 - var474;
                                    var478 = var712;
                                    if (var712 < 0) {
                                        var60 += var61;
                                        var478 += var471;
                                    }
                                }
                            }
                            var195 = var479;
                        }
                    } else {
                        var716 = var206;
                        var717 = var222;
                        var718 = var231;
                        var719 = var244;
                        if (false) {
                            var72 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var72 = this.isPositionEmpty;
                        }
                        if (var72(var206, var222) && var72(var231, var244)) {
                            var725 = var244 - var222;
                            var726 = var231 - var206;
                            var728 = (var725 < 0 ? -var725 : var725);
                            var730 = (var726 < 0 ? -var726 : var726);
                            var731 = var728 > var730;
                            if (var728 > var730) {
                                var716 = var222;
                                var717 = var206;
                                var718 = var244;
                                var719 = var231;
                            }
                            if (var718 < var716) {
                                var732 = var716;
                                var716 = var718;
                                var718 = var732;
                                var733 = var717;
                                var717 = var719;
                                var719 = var733;
                            }
                            var734 = var718 - var716;
                            var735 = var719 - var717;
                            var739 = Math.floor((var719 - var717 < 0 ? -var735 : var735));
                            var743 = Math.floor(var734 / 2.0);
                            var744 = var717;
                            var745 = (var717 < var719 ? 1 : -1);
                            var746 = true;
                            if (var731) {
                                var749 = var718 + 1;
                                for (var750 in var716...var749) {
                                    if (!var72(var744, var750)) {
                                        var746 = false;
                                        break;
                                    }
                                    var753 = var743 - var739;
                                    var743 = var753;
                                    if (var753 < 0) {
                                        var744 += var745;
                                        var743 += var734;
                                    }
                                }
                            } else {
                                var759 = var718 + 1;
                                for (var760 in var716...var759) {
                                    if (!var72(var760, var744)) {
                                        var746 = false;
                                        break;
                                    }
                                    var763 = var743 - var739;
                                    var743 = var763;
                                    if (var763 < 0) {
                                        var744 += var745;
                                        var743 += var734;
                                    }
                                }
                            }
                            var195 = var746;
                        } else {
                            var195 = false;
                        }
                    }
                }
            } else {
                var195 = false;
            }
            if (var195) {
                if (o1.canBeHitBy(this)) {
                    collector3 = this.collector;
                    var75 = inf;
                    props2 = var75.props;
                    a = tool.atk.AttackUtils.createFromCollector(collector3, var75.props.power2, null);
                    a.addTag(9);
                    a.carrier = this;
                    tool.atk.AttackUtils.hit(a, o1);
                    if (a.isSuccess()) {
                        o1.bumpAwayFrom(this, null, null);
                    }
                }
            }
        }
        var propsDistance: Float = cast(inf.props.distance, Float);
        var propsPower2: Dynamic = inf.props.power2;
        if (propsPower2 == null) {
            var786 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower2);
            switch (typeof2) {
                case TInt, TFloat:
                    var786 = cast(propsPower2, Float);
                case TBool:
                    var786 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(var82):
                    if (var82 != hl.types.ArrayBase) {
                        if (var82 != String) {
                            var786 = 0.0;
                        } else {
                            if (propsPower2 == null) {
                                var89 = null;
                            } else {
                                var89 = Std.string(propsPower2);
                            }
                            var786 = cast(Std.parseInt("0x" + var89.substr(1, 999)), Int);
                        }
                    } else {
                        var85 = propsPower2;
                        if (var85.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var805 = var85[0];
                                if (null == null) {
                                    var814 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var819 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var819;
                                    var814 = 0.9 + ((Std.int(var819) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var832 = var805 * var814;
                                if (Type.typeof(var85[0]) == Type.ValueType.TInt) {
                                    var845 = Std.int((var832 > 0.0 ? var832 + 0.5 : (var832 < 0.0 ? var832 - 0.5 : 0.0)));
                                } else {
                                    var845 = var832;
                                }
                                var786 = var845;
                            } else {
                                var786 = var85[0];
                            }
                        } else {
                            if (false) {
                                var786 = (var85[0] + var85[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var863 = var85[0];
                                    var786 = var863 + Math.random() * (var85[1] - var863);
                                } else {
                                    var879 = var85[0];
                                    var887 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var887;
                                    var786 = var879 + ((Std.int(var887) & 1073741823) : Int) % 10007 / 10007.0 * (var85[1] - var879);
                                }
                            }
                        }
                    }
                default:
                    var786 = 0.0;
            }
        }
        if (!(0.0 >= var786) && this._level != null) {
            for (var19 in this._level.listCurrentQuadElements) {
                if (var19 == null) {
                    var925 = 99999.0;
                } else {
                    if (var19 == null) {
                        var927 = 99999.0;
                    } else {
                        var929 = this;
                        cx6 = var929.cx;
                        cx7 = var929.cx;
                        var932 = this;
                        xr4 = var932.xr;
                        var934 = cx7 + var932.xr;
                        cx8 = var19.cx;
                        cx9 = var19.cx;
                        xr5 = var19.xr;
                        var939 = var934 - (cx9 + var19.xr);
                        var940 = this;
                        cy6 = var940.cy;
                        cy7 = var940.cy;
                        var943 = this;
                        yr4 = var943.yr;
                        var945 = cy7 + var943.yr;
                        var946 = this;
                        hei2 = var946.hei;
                        var948 = var945 - 0.020833333333333332 * var946.hei;
                        cy8 = var19.cy;
                        cy9 = var19.cy;
                        yr5 = var19.yr;
                        var952 = cy9 + var19.yr;
                        hei3 = var19.hei;
                        var954 = var952 - 0.020833333333333332 * var19.hei;
                        var927 = var939 * var939 + (var948 - var954) * (var948 - var954);
                    }
                    var925 = Math.sqrt(var927);
                }
                if (var925 < propsDistance) {
                    intensityFromDist = this.getIntensityFromDist(var19, propsDistance);
                    var962 = var786 * intensityFromDist;
                    if (var786 * intensityFromDist <= 0.0) {
                        continue;
                    }
                    var964 = true;
                    if (this.parent != null) {
                        var967 = this;
                        parent2 = var967.parent;
                        var964 = Std.is(var967.parent, en.Hero);
                    }
                    if (var964) {
                        tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var962, null, var19);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(this.parent, var962, null, var19);
                    }
                }
            }
        }
        return;
    };
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var17: LibGroup;
        var var59: LibGroup;
        var var22: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "ennemyGrenadeBoss") {
            spr2.groupName = "ennemyGrenadeBoss";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var17 = lib3.currentGroup;
            } else {
                var17 = lib3.groups.get(groupName2);
            }
            spr2.group = var17;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var59 = lib2.currentGroup;
            } else {
                var59 = lib2.groups.get(groupName3);
            }
            if (var59 == null) {
                var22 = null;
            } else {
                var22 = var59.frames[0];
            }
            spr2.frameData = var22;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "ennemyGrenadeGlowBoss", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_MAIN_FX);
        var glowPivot: SpritePivot = this.glow.pivot;
        glowPivot.centerFactorX = 0.5;
        glowPivot.centerFactorY = 0.5;
        glowPivot.usingFactor = true;
        glowPivot.isUndefined = false;
        this.glow.blendMode = h2d.BlendMode.Add;
        super.set_easeSpritePos(true);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.glow != null) {
            this.glow.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var glow2: HSprite = this.glow;
        if (glow2 != null && glow2.parent != null) {
            glow2.parent.removeChild(glow2);
        }
        this.glow = null;
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var31: Float;
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var fx2: Fx;
        var var68: Float;
        var var22: LevelMap;
        super.postUpdate();
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        glow2.x = var4;
        glow2.posChanged = true;
        if (this.spr != null) {
            var31 = this.spr.y;
        } else {
            var31 = (this.cy + this.yr) * 24.0;
        }
        glow2.y = var31;
        var var40: Float = 0.7 + Math.random() * 0.30000000000000004;
        this.glow.alpha = var40;
        var cd2: tool.Cooldown = this.cd;
        var var44: Float = 0.2 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1619001344)) {
            var12 = true;
        } else {
            var var49: Float = Math.ffloor(var44 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1619001344);
            if (get2 == null || !(var49 < get2.frames) || !false) {
                if (var49 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var49;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1619001344, var49);
                        cd2.fastCheck.set(1619001344, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            if (this.target == null) {
                fx2 = this._level.fx;
                var68 = this.cx + this.xr;
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                fx2.showGrenadeTarget(this, var68 * 24.0, (var22.getGroundY(this.cx, this.cy) + 1) * 24, this.explosionRadius);
            } else {
                this._level.fx.showGrenadeTarget(this, this.target.x, this.target.y, this.explosionRadius);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.collector.CollectorBomb.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.boss.collector.CollectorBomb.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.collector);
        var distGround2: Float = this.distGround;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), distGround2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, distGround2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var explosionRadius2: Float = this.explosionRadius;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), explosionRadius2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, explosionRadius2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("collector");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.Collector"));
        schema.fieldsNames.push("distGround");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("explosionRadius");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.collector.CollectorBomb.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.collector = (cast __ctx.getRef(en.mob.boss.Collector, en.mob.boss.Collector.__clid) : en.mob.boss.Collector);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.distGround = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.explosionRadius = float2;
    }
}
