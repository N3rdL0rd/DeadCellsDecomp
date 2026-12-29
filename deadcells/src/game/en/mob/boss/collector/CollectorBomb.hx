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
        super(c, null);
        this.collector = c;
        this.color = 16733440;
        super.set_team(c._team);
        this.triggerOnGround = true;
        this.triggerOnTouchOpponent = false;
        super.setPosCase(x, y, null, null);
        var var13: LevelMap = (this._level == null ? null : this._level.map);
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
        var var195: Bool;
        var var266: Bool;
        var var34: LevelMap;
        var var48: Bool;
        var var51: Bool;
        var var343: Int;
        var var371: Bool;
        var var46: LevelMap;
        var var55: Bool;
        var var56: Bool;
        var var454: Int;
        var var459: Bool;
        var var501: Bool;
        var var515: LevelMap;
        var var69: Bool;
        var var71: Bool;
        var var583: Int;
        var var620: Bool;
        var var634: LevelMap;
        var var689: Bool;
        var var699: Bool;
        var var706: Int;
        var var75: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var786: Float;
        var var814: Float;
        var var925: Float;
        var var927: Float;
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
                var var124: Float = ((this.cx : Float) + this.xr) * 24.0;
                var var136: Float = (((this.cy : Float) + this.yr) * 24.0 : Float) - this.hei * 0.5;
                var var142: Float = ((o1.cx : Float) + o1.xr) * 24.0;
                var var147: Float = ((o1.cy : Float) + o1.yr) * 24.0;
                var var149: Float = o1.hei * 0.5;
                var bodyY_var116: Float = var147 - var149;
                var116 = Math.sqrt((var124 - var142) * (var124 - var142) + (var136 - bodyY_var116) * (var136 - bodyY_var116));
            }
            if (this.explosionRadius >= var116) {
                var pickFlag0: Bool = false;
                    var pickLimit: Null<Int> = null;
                    var var20: Entity = this;
                    if ((Std.is(o1, en.inter.Door) || Std.is(o1, en.active.EtheralDoorSocle)) && ((this._level == null ? null : this._level.map)).hasColl(o1.cx, o1.cy)) {
                        var195 = (!(this.sightCheckCase((o1.cx - 1), o1.cy, (null : Null<Int>))) ? this.sightCheckCase((o1.cx + 1), o1.cy, (null : Null<Int>)) : true);
                    } else {
                        var var168: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var var184: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var var193: Int = Std.int((o1.cx + o1.xr) * 24.0 / 24.0);
                        var var206: Int = Std.int(((o1.cy + o1.yr) * 24.0 - o1.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var var207: Int;
                            var207 = var168;
                            var var45: Int;
                            var45 = var184;
                            var var46: Int;
                            var46 = var193;
                            var var47: Int;
                            var47 = var206;
                            var var209: LevelMap = (var20._level == null ? null : var20._level.map);
                            var var53: Bool = var168 >= 0 && var168 < var209.wid && var184 >= 0 && var184 < var209.hei && (!(var209.hasColl(var168, var184)) || var209.collisions[var168 + var184 * var209.wid] & 4 != 0) || pickFlag0 && ({ var var39: LevelMap = (var20._level == null ? null : var20._level.map); var168 >= 0 && var168 < var39.wid && var184 >= 0 && var184 < var39.hei && (var39.collisions[var168 + var184 * var39.wid] & 8 != 0 && (!(var39.hasColl(var168, var184 + 1)) || ({ var probeY: Int = var184 - 1; var168 >= 0 && var168 < var39.wid && probeY >= 0 && probeY < var39.hei && var39.collisions[var168 + probeY * var39.wid] & 512 != 0; }))); });
                            var var56: Bool;
                            if (!var53) {
                                var var295: LevelMap = (var20._level == null ? null : var20._level.map);
                                var var297: Int;
                                var297 = cast(pickLimit, Int);
                                var wid6: Int;
                                var var300: Int;
                                var300 = var168 + var184 * var295.wid;
                                if (var300 >= var295.fastSpots.length) {
                                    var56 = false;
                                } else {
                                    var fastSpots2: Array<Dynamic>;
                                    var var57: SpotFlags;
                                    var57 = var295.fastSpots[var300];
                                    if (var57 != null && (var297 > 31 ? var57.high : var57.low) & 1 << var297 != 0) { var56 = true; } else { var56 = false; }
                                }
                            } else {
                                var56 = true;
                            }
                            var var421: Bool;
                            if (var56) {
                                var var311: LevelMap = (var20._level == null ? null : var20._level.map);
                                var var60: Bool = var193 >= 0 && var193 < var311.wid && var206 >= 0 && var206 < var311.hei && (!(var311.hasColl(var193, var206)) || var311.collisions[var193 + var206 * var311.wid] & 4 != 0) || pickFlag0 && ({ var var51: LevelMap = (var20._level == null ? null : var20._level.map); var193 >= 0 && var193 < var51.wid && var206 >= 0 && var206 < var51.hei && (var51.collisions[var193 + var206 * var51.wid] & 8 != 0 && (!(var51.hasColl(var193, var206 + 1)) || ({ var probeY: Int = var206 - 1; var193 >= 0 && var193 < var51.wid && probeY >= 0 && probeY < var51.hei && var51.collisions[var193 + probeY * var51.wid] & 512 != 0; }))); });
                                var var61: Bool;
                                if (!var60) {
                                    var var402: LevelMap = (var20._level == null ? null : var20._level.map);
                                    var var404: Int;
                                    var404 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    var var407: Int;
                                    var407 = var193 + var206 * var402.wid;
                                    if (var407 >= var402.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var fastSpots3: Array<Dynamic>;
                                        var var412: SpotFlags;
                                        var412 = var402.fastSpots[var407];
                                        if (var412 != null && (var404 > 31 ? var412.high : var412.low) & 1 << var404 != 0) { var61 = true; } else { var61 = false; }
                                    }
                                } else {
                                    var61 = true;
                                }
                                var421 = !var61;
                            } else {
                                var421 = true;
                            }
                            if (var421) {
                                var195 = false;
                            } else {
                                var var424: Int;
                                var424 = var206 - var184;
                                var var425: Int;
                                var425 = var193 - var168;
                                var var427: Int;
                                var427 = (var424 < 0 ? -var424 : var424);
                                var var429: Int;
                                var429 = (var425 < 0 ? -var425 : var425);
                                var var430: Bool;
                                var430 = var427 > var429;
                                if (var430) {
                                    var207 = var184;
                                    var45 = var168;
                                    var46 = var206;
                                    var47 = var193;
                                }
                                if (var46 < var207) {
                                    var swapA: Int = var207;
                                    var207 = var46;
                                    var46 = swapA;
                                    var swapB: Int = var45;
                                    var45 = var47;
                                    var47 = swapB;
                                }
                                var var433: Int;
                                var433 = var46 - var207;
                                var var434: Int;
                                var434 = var47 - var45;
                                var var436: Int;
                                var436 = Math.floor((((var434 < 0 ? -var434 : var434) : Int)));
                                var var440: Int;
                                var440 = Math.floor(var433 / 2.0);
                                var var65: Int;
                                var65 = var45;
                                var var66: Int;
                                var66 = (var45 < var47 ? 1 : -1);
                                var var441: Bool;
                                var441 = true;
                                if (var430) {
                                    for (var442 in var207...(var46 + 1)) {
                                        var var444: LevelMap = (var20._level == null ? null : var20._level.map);
                                        var var74: Bool = var65 >= 0 && var65 < var444.wid && var442 >= 0 && var442 < var444.hei && (!(var444.hasColl(var65, var442)) || var444.collisions[var65 + var442 * var444.wid] & 4 != 0) || pickFlag0 && ({ var var477: LevelMap = (var20._level == null ? null : var20._level.map); var65 >= 0 && var65 < var477.wid && var442 >= 0 && var442 < var477.hei && (var477.collisions[var65 + var442 * var477.wid] & 8 != 0 && (!(var477.hasColl(var65, var442 + 1)) || ({ var probeY: Int = var442 - 1; var65 >= 0 && var65 < var477.wid && probeY >= 0 && probeY < var477.hei && var477.collisions[var65 + probeY * var477.wid] & 512 != 0; }))); });
                                        var var76: Bool;
                                        if (!var74) {
                                            var var531: LevelMap = (var20._level == null ? null : var20._level.map);
                                            var var533: Int;
                                            var533 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            var var536: Int;
                                            var536 = var65 + var442 * var531.wid;
                                            if (var536 >= var531.fastSpots.length) {
                                                var76 = false;
                                            } else {
                                                var fastSpots4: Array<Dynamic>;
                                                var var541: SpotFlags;
                                                var541 = var531.fastSpots[var536];
                                                if (var541 != null && (var533 > 31 ? var541.high : var541.low) & 1 << var533 != 0) { var76 = true; } else { var76 = false; }
                                            }
                                        } else {
                                            var76 = true;
                                        }
                                        if (!var76) {
                                            var441 = false;
                                            break;
                                        }
                                        var var551: Int;
                                        var551 = var440 - var436;
                                        var440 = var551;
                                        if (var551 < 0) {
                                            var65 += var66;
                                            var440 += var433;
                                        }
                                    }
                                } else {
                                    for (var558 in var207...(var46 + 1)) {
                                        var var560: LevelMap = (var20._level == null ? null : var20._level.map);
                                        var var651: Bool = var558 >= 0 && var558 < var560.wid && var65 >= 0 && var65 < var560.hei && (!(var560.hasColl(var558, var65)) || var560.collisions[var558 + var65 * var560.wid] & 4 != 0) || pickFlag0 && ({ var var596: LevelMap = (var20._level == null ? null : var20._level.map); var558 >= 0 && var558 < var596.wid && var65 >= 0 && var65 < var596.hei && (var596.collisions[var558 + var65 * var596.wid] & 8 != 0 && (!(var596.hasColl(var558, var65 + 1)) || ({ var probeY: Int = var65 - 1; var558 >= 0 && var558 < var596.wid && probeY >= 0 && probeY < var596.hei && var596.collisions[var558 + probeY * var596.wid] & 512 != 0; }))); });
                                        var var661: Bool;
                                        if (!var651) {
                                            var var653: LevelMap = (var20._level == null ? null : var20._level.map);
                                            var var655: Int;
                                            var655 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            var var658: Int;
                                            var658 = var558 + var65 * var653.wid;
                                            if (var658 >= var653.fastSpots.length) {
                                                var661 = false;
                                            } else {
                                                var fastSpots5: Array<Dynamic>;
                                                var var664: SpotFlags;
                                                var664 = var653.fastSpots[var658];
                                                if (var664 != null && (var655 > 31 ? var664.high : var664.low) & 1 << var655 != 0) { var661 = true; } else { var661 = false; }
                                            }
                                        } else {
                                            var661 = true;
                                        }
                                        if (!var661) {
                                            var441 = false;
                                            break;
                                        }
                                        var var674: Int;
                                        var674 = var440 - var436;
                                        var440 = var674;
                                        if (var674 < 0) {
                                            var65 += var66;
                                            var440 += var433;
                                        }
                                    }
                                }
                                var195 = var441;
                            }
                        } else {
                            var var678: Int;
                            var678 = var168;
                            var var679: Int;
                            var679 = var184;
                            var var680: Int;
                            var680 = var193;
                            var var681: Int;
                            var681 = var206;
                            var var77: ((Int, Int) -> Bool) = (pickFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(var77(var168, var184) && var77(var193, var206))) {
                                var195 = false;
                            } else {
                                var var687: Int;
                                var687 = var206 - var184;
                                var var688: Int;
                                var688 = var193 - var168;
                                var var690: Int;
                                var690 = (var687 < 0 ? -var687 : var687);
                                var var692: Int;
                                var692 = (var688 < 0 ? -var688 : var688);
                                var var693: Bool;
                                var693 = var690 > var692;
                                if (var693) {
                                    var678 = var184;
                                    var679 = var168;
                                    var680 = var206;
                                    var681 = var193;
                                }
                                if (var680 < var678) {
                                    var swapA: Int = var678;
                                    var678 = var680;
                                    var680 = swapA;
                                    var swapB: Int = var679;
                                    var679 = var681;
                                    var681 = swapB;
                                }
                                var var696: Int;
                                var696 = var680 - var678;
                                var var697: Int;
                                var697 = var681 - var679;
                                var var701: Int;
                                var701 = Math.floor((((var697 < 0 ? -var697 : var697) : Int)));
                                var var705: Int;
                                var705 = Math.floor(var696 / 2.0);
                                var var706: Int;
                                var706 = var679;
                                var var707: Int;
                                var707 = (var679 < var681 ? 1 : -1);
                                var var708: Bool;
                                var708 = true;
                                if (var693) {
                                    for (var712 in var678...(var680 + 1)) {
                                        if (!var77(var706, var712)) {
                                            var708 = false;
                                            break;
                                        }
                                        var var715: Int;
                                        var715 = var705 - var701;
                                        var705 = var715;
                                        if (var715 < 0) {
                                            var706 += var707;
                                            var705 += var696;
                                        }
                                    }
                                } else {
                                    for (var722 in var678...(var680 + 1)) {
                                        if (!var77(var722, var706)) {
                                            var708 = false;
                                            break;
                                        }
                                        var var725: Int;
                                        var725 = var705 - var701;
                                        var705 = var725;
                                        if (var725 < 0) {
                                            var706 += var707;
                                            var705 += var696;
                                        }
                                    }
                                }
                                var195 = var708;
                            }
                        }
                    }
            } else {
                var195 = false;
            }
            if (var195) {
                if (o1.canBeHitBy(this)) {
                                        var75 = inf;
                    props2 = var75.props;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this.collector, var75.props.power2, null);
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
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (propsPower2 == null) {
            var786 = 0.0;
        } else {
            switch (Type.typeof(propsPower2)) {
                case TInt, TFloat:
                    var786 = cast(propsPower2, Float);
                case TBool:
                    var786 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var var85: Array<Float> = propsPower2;
                        if (var85.length == 1) {
                            if (rangeDeterministic || Cdb.NO_RANDOM) {
                                var786 = var85[0];
                            } else {
                                var var805: Float = var85[0];
                                if (rangeRng == null) {
                                    var814 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var819: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var819;
                                    var814 = 0.9 + ((Std.int(var819) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var832: Float = var805 * var814;
                                var786 = ((Type.typeof(var85[0]) == Type.ValueType.TInt ? Std.int((var832 > 0.0 ? var832 + 0.5 : (var832 < 0.0 ? var832 - 0.5 : 0.0))) : var832) : Float);
                            }
                        } else {
                            if (rangeDeterministic) {
                                var786 = (var85[0] + var85[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var var863: Float = var85[0];
                                    var hi: Float = var85[1];
                                    var786 = var863 + Math.random() * (hi - var863);
                                } else {
                                    var var879: Float = var85[0];
                                    var var887: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var887;
                                    var786 = var879 + ((Std.int(var887) & 1073741823) : Int) % 10007 / 10007.0 * (var85[1] - var879);
                                }
                            }
                        }
                case TClass(String):
                            var786 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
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
                        var footK: Float = 0.020833333333333332;
                        var dxx: Float = this.cx + this.xr - (var19.cx + var19.xr);
                        var dyy: Float = this.cy + this.yr - footK * this.hei - (var19.cy + var19.yr - footK * var19.hei);
                        var927 = dxx * dxx + dyy * dyy;
                    }
                    var925 = Math.sqrt(var927);
                }
                if (var925 < propsDistance) {
                    var intensityFromDist: Float = this.getIntensityFromDist(var19, propsDistance);
                    var var962: Float = var786 * intensityFromDist;
                    if (var962 <= 0.0) {
                        continue;
                    }
                    var var964: Bool = true;
                    if (this.parent != null) {
                        var var967: en.mob.boss.collector.CollectorBomb = this;
                        var parent2: Entity = var967.parent;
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
        super.initGfx();
        var spr2: HSprite = this.spr;
                spr2.set(null, "ennemyGrenadeBoss");
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "ennemyGrenadeGlowBoss", 0);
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
        super.postUpdate();
        var glow: HSprite = this.glow;
        glow.posChanged = true;
        glow.x = this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0;
        glow.posChanged = true;
        glow.y = this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0;
        this.glow.alpha = 0.7 + Math.random() * 0.30000000000000004;
        if (!this.cd._hasSetF(1619001344, 0.2 * this.cd.baseFps, false)) {
            if (this.target == null) {
                this._level.fx.showGrenadeTarget(this, (this.cx + this.xr) * 24.0, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) * 24 + 24, this.explosionRadius);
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
