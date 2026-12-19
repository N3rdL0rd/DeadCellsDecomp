// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import tool.DecisionHelper.__ClosureCtx_13641;
import tool.DecisionHelper.__ClosureCtx_13649;
class Pitcher extends en.Mob {
    public static var __eclids: Array<Int> = [33887, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Pitcher);

    public var ang: Float;
    public var dis: Float;
    public var tHardy: en.mob.ThrowableMushroom;
    public var throwRockAtk: tool.skill.OldMobSkill;
    public var throwHardyAtk: tool.skill.OldMobSkill;
    public var grabHardyAtk: tool.skill.OldMobSkill;
    public var lastThrownDir: Int;
    public var px: Float;
    public var py: Float;
    public var hardyShield: HSprite;
    public var rockSprite: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.lastThrownDir = 0;
        this.tHardy = null;
        this.dis = 0.0;
        this.ang = 0.0;
        super(lvl, x, y, "Pitcher", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 24.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Pitcher {
        var e: en.mob.Pitcher = new en.mob.Pitcher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 R Finger2");
        }
        return null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/Laurel_tracks.json", hxd.res.Resource));
        var get2: SpriteLib = Assets.lib.get("atlas/Laurel.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Laurel0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        get2 = null;
                    } else {
                        get2 = this._level.map;
                    }
                    groundYr = get2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        get2 = null;
                    } else {
                        get2 = this._level.map;
                    }
                    groundYr = get2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walkToSon", 2, 1.25, function(): Bool {
        if (this.isWalking()) {
            if (this.life > 0 && this.aTarget != null && this.aTarget.life > 0 && this.aTarget.get_pf() == this.get_pf() && this.oldSkills != null && this.getOldSkill("throw") != null && !(0.0 < this.getOldSkill("throw").coolDownF)) {
                return true;
            }
            return this.grabHardyAtk != null && this.grabHardyAtk.chargeF > 0.0;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public function getSpikedSatyrNearby(pt: tool.CPoint): en.mob.SpikedSatyr {
        var satyrs: Array<en.mob.SpikedSatyr> = ([] : Array<en.mob.SpikedSatyr>);
        for (var12 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8361) : Array<en.mob.SpikedSatyr>)) {
            var var18: Bool;
            if (var12.life > 0) {
                var var28: Float;
                var28 = var12.cx + var12.xr;
                var var34: Float;
                var34 = var12.cy + var12.yr - 0.020833333333333332 * var12.hei;
                var var38: Float;
                var38 = pt.cx + 0.5;
                var var41: Float;
                var41 = pt.cy + 0.5;
                var18 = Math.sqrt((var28 - var38) * (var28 - var38) + (var34 - var41) * (var34 - var41)) <= 2.0;
            } else {
                var18 = false;
            }
            if (var18) {
                satyrs.push(var12);
            }
        }
        if (satyrs.length == 0) {
            return null;
        }
        return satyrs[0];
    }

    public function chooseThrowingSpot(): tool.CPoint {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("throw");
        var hasSpikes: ((tool.CPoint) -> Bool) = function(pt: tool.CPoint): Bool {
        var var4: LevelMap;
        var var20: LevelMap;
        var var22: Int;
        var var13: Bool;
        var var14: SpotFlags;
        var var27: Int;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.map;
        }
        var groundY: Int = var4.getGroundY(pt.cx, pt.cy);
        for (underY in pt.cy...groundY) {
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            var22 = pt.cx + underY * var20.wid;
            if (var22 >= var20.fastSpots.length) {
                var13 = false;
            } else {
                var14 = var20.fastSpots[var22];
                if (var14 != null) {
                    if (31 < 17) {
                        var27 = var14.high;
                    } else {
                        var27 = var14.low;
                    }
                    var13 = var27 & 1 << 17 != 0;
                } else {
                    var13 = false;
                }
            }
            if (var13) {
                return true;
            }
        }
        return false;
    };
        var hasPlant: ((tool.CPoint) -> Bool) = function(pt: tool.CPoint): Bool {
        var cy2: Int;
        var var13: LevelMap;
        var plants: Array<en.ltrap.CarnivorousPlant> = ([] : Array<en.ltrap.CarnivorousPlant>);
        for (var12 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4550) : Array<en.ltrap.CarnivorousPlant>)) {
            if (var12.cx == pt.cx && var12.cy >= pt.cy) {
                cy2 = var12.cy;
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                if (var13.getGroundY(pt.cx, pt.cy) + 1 >= cy2) {
                    plants.push(var12);
                }
            }
        }
        return plants.length > 0;
    };
        var propsHeight: Int;
        var var34: LevelMap;
        var countEnnemiesNearby: ((tool.CPoint) -> Int) = (this_) -> {
        var o: tool.Team.TeamIterator;
        var var43: Float;
        var propsDistance: Float;
        var count: Int = 0;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2._team == null) {
            o = null;
        } else {
            var propsHeight: tool.Team = aTarget2._team;
            o = propsHeight.opponentsIterator.reset(propsHeight);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var var24: Float = o1.cx + o1.xr;
            var var30: Float = o1.cy + o1.yr - 0.020833333333333332 * o1.hei;
            var var34: Float = this_.cx + 0.5;
            var var37: Float = this_.cy + 0.5;
            var43 = Math.sqrt((var24 - var34) * (var24 - var34) + (var30 - var37) * (var30 - var37));
            propsDistance = cast(inf.props.distance, Float);
            if (propsDistance >= var43) {
                count++;
            }
        }
        return count;
    };
        var hasSpikerZone: ((tool.CPoint) -> Bool) = function(pt: tool.CPoint): Bool {
        var var5: LevelMap;
        var ptCx: Int = pt.cx;
        if (this._level == null) {
            var5 = null;
        } else {
            var5 = this._level.map;
        }
        var cPoint: tool.CPoint = new tool.CPoint(ptCx, var5.getGroundY(pt.cx, pt.cy));
        for (spiker in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43653) : Array<en.mob.Spiker>)) {
            if (spiker.willSpikeAtPoint(cPoint)) {
                return true;
            }
        }
        return false;
    };
        var tiles: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var var54: Int = cast(inf.props.range, Int) + 1;
        for (x in -cast(inf.props.range, Int)...var54) {
            propsHeight = Std.int(cast(inf.props.height, Float));
            for (y in 1...propsHeight) {
                tiles.push(new tool.CPoint(this.cx + x, this.cy - y));
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast tiles : Array<Dynamic>));
        for (var61 in 0...(dh.elementsCount)) {
            var var36: Bool;
            if (!dh.all[var61].out) {
                var item2: tool.CPoint;
                item2 = dh.all[var61].item;
                var var73: Int;
                var73 = item2.cx - this.cx;
                if (!(cast(inf.props.distance, Float) >= (var73 < 0 ? -var73 : var73))) {
                    if (this._level == null) {
                        var34 = null;
                    } else {
                        var34 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = item2.cx;
                    var cy3: Int;
                    cy3 = item2.cy;
                    var36 = cx2 < 0 || cx2 >= var34.wid || cy3 < 0 || cy3 >= var34.hei || var34.collisions[cx2 + cy3 * var34.wid] & 1 != 0;
                } else {
                    var36 = true;
                }
            } else {
                var36 = false;
            }
            if (var36) {
                dh.all[var61].out = true;
            }
        }
        for (var102 in 0...(dh.elementsCount)) {
            if (!dh.all[var102].out && (function(pt: tool.CPoint): Bool {
        var var11: LevelMap;
        var pt2X: Int;
        var pt2Y: Int;
        var line: Array<Dynamic> = Bresenham.getFatLine(this.cx, this.cy, pt.cx, pt.cy, null);
        for (pt2 in line) {
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            pt2X = pt2.x;
            pt2Y = pt2.y;
            if (pt2X < 0 || pt2X >= var11.wid || pt2Y < 0 || pt2Y >= var11.hei || var11.collisions[pt2X + pt2Y * var11.wid] & 1 != 0) {
                return true;
            }
        }
        return false;
    })(dh.all[var102].item)) {
                dh.all[var102].out = true;
            }
        }
        for (var125 in 0...(dh.elementsCount)) {
            var var164: Bool;
            if (!dh.all[var125].out) {
                var item3: tool.CPoint;
                item3 = dh.all[var125].item;
                if (!hasSpikes(item3) && !hasPlant(item3) && !hasSpikerZone(item3) && this.getSpikedSatyrNearby(item3) == null) {
                    var var143: LevelMap;
                    if (this._level == null) {
                        var143 = null;
                    } else {
                        var143 = this._level.map;
                    }
                    var var150: Int;
                    var150 = item3.cx + item3.cy * var143.wid;
                    var var153: Bool;
                    if (var150 >= var143.fastSpots.length) {
                        var153 = false;
                    } else {
                        var var41: SpotFlags;
                        var41 = var143.fastSpots[var150];
                        if (var41 != null) {
                            var var159: Int;
                            if (31 < 11) {
                                var159 = var41.high;
                            } else {
                                var159 = var41.low;
                            }
                            var153 = var159 & 1 << 11 != 0;
                        } else {
                            var153 = false;
                        }
                    }
                    var164 = !var153;
                } else {
                    var164 = false;
                }
            } else {
                var164 = false;
            }
            if (var164) {
                dh.all[var125].out = true;
            }
        }
        for (var175 in 0...(dh.elementsCount)) {
            var var215: Bool;
            if (!dh.all[var175].out) {
                var item4: tool.CPoint;
                item4 = dh.all[var175].item;
                var var192: Float;
                var192 = this.cx + this.xr;
                var var198: Float;
                var198 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var202: Float;
                var202 = item4.cx + 0.5;
                var var205: Float;
                var205 = item4.cy + 0.5;
                var215 = Math.sqrt((var192 - var202) * (var192 - var202) + (var198 - var205) * (var198 - var205)) < cast(inf.props.triggerDistance, Float);
            } else {
                var215 = false;
            }
            if (var215) {
                dh.all[var175].out = true;
            }
        }
        for (var224 in 0...(dh.elementsCount)) {
            var var247: Bool;
            if (!dh.all[var224].out) {
                var item5: tool.CPoint;
                item5 = dh.all[var224].item;
                var247 = !(this.cx < item5.cx && this.dir == 1 || item5.cx < this.cx && this.dir == -1);
            } else {
                var247 = false;
            }
            if (var247) {
                dh.all[var224].out = true;
            }
        }
        for (var256 in 0...(dh.elementsCount)) {
            if (!dh.all[var256].out) {
                var var265: tool.DecisionHelper.DecisionElement;
                var265 = dh.all[var256];
                var265.score += (hasPlant(dh.all[var256].item) ? 5.0 : 0.0);
            }
        }
        for (var280 in 0...(dh.elementsCount)) {
            if (!dh.all[var280].out) {
                var var289: tool.DecisionHelper.DecisionElement;
                var289 = dh.all[var280];
                var289.score += (hasSpikerZone(dh.all[var280].item) ? 4.0 : 0.0);
            }
        }
        for (var305 in 0...(dh.elementsCount)) {
            if (!dh.all[var305].out) {
                var var314: tool.DecisionHelper.DecisionElement;
                var314 = dh.all[var305];
                var314.score += (this.getSpikedSatyrNearby(dh.all[var305].item) != null ? 3.0 : 0.0);
            }
        }
        for (var330 in 0...(dh.elementsCount)) {
            if (!dh.all[var330].out) {
                var var339: tool.DecisionHelper.DecisionElement;
                var339 = dh.all[var330];
                var339.score += (hasSpikes(dh.all[var330].item) ? 2.0 : 0.0);
            }
        }
        for (var355 in 0...(dh.elementsCount)) {
            if (!dh.all[var355].out) {
                dh.all[var355].item;
                var var371: tool.DecisionHelper.DecisionElement;
                var371 = dh.all[var355];
                var371.score += Math.random() * 3.0;
            }
        }
        for (var381 in 0...(dh.elementsCount)) {
            if (!dh.all[var381].out) {
                var item6: tool.CPoint;
                item6 = dh.all[var381].item;
                var var398: Float;
                var398 = this.cx + this.xr;
                var var406: Float;
                var406 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var410: Float;
                var410 = item6.cx + 0.5;
                var var414: Float;
                var414 = item6.cy + 0.5;
                var var417: tool.DecisionHelper.DecisionElement;
                var417 = dh.all[var381];
                var417.score += Math.sqrt((var398 - var410) * (var398 - var410) + (var406 - var414) * (var406 - var414)) * 0.1;
            }
        }
        return dh.getBest();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("throw");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var var4: Int;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var4 = this.dir;
        } else {
            var var44: Float = this.cx + this.xr;
            var4 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var44 * 24.0 ? -1 : 1);
        }
        var var52: Int = (var4 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var52) {
            this.onDirChange(var52);
        }
        this.dir = var52;
        var throwingSpot: tool.CPoint = this.chooseThrowingSpot();
        if (throwingSpot == null) {
            throwingSpot = new tool.CPoint(this.cx + this.dir * 4, this.cy - 2);
        }
        var satyr: en.mob.SpikedSatyr = this.getSpikedSatyrNearby(throwingSpot);
        if (satyr != null) {
            satyr.turnBackAt(this);
        }
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play2.play("loadAtk", 99999, true);
        var x: Float = (throwingSpot.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0;
        var y: Float = (throwingSpot.cy + 1) * 24 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.ang = Math.atan2(y, x);
        var var126: Float = this.cx + this.xr;
        var var136: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
        var var140: Float = throwingSpot.cx + 0.5;
        var var143: Float = throwingSpot.cy + 0.5;
        var var149: Float = Math.sqrt((var126 - var140) * (var126 - var140) + (var136 - var143) * (var136 - var143));
        this.dis = var149 * 24.0;
        this._level.fx.linePreview((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * 24.0, this.ang, this.dis, inf.charge, 16711680, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this._level.fx.playEnmAnim("fxLaurelAtk/fxLaurelAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, cast(inf.execAnimSpd, Float) * atk.getCastSpeed(), null);
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play2.play("atkIdle", 1, true);
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        var var27: Int;
        var var34: Int;
        var cy2: Int;
        var var41: Float;
        var propsStunTime: Float;
        var bumpX: Float;
        var bumpY: Float;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        if (a.isSuccess() && this_.life > 0 && !this_.destroyed) {
            var dis2: Float = this.dis;
            if (dis2 > 0.0) {
                var27 = (this.dir >= 0 ? 1 : -1);
                if (this_.onDirChange != null && this_.dir != var27) {
                    this_.onDirChange(var27);
                }
                this_.dir = var27;
                this_.cancelVelocities();
                var34 = this.cx + this.dir;
                cy2 = this.cy;
                var41 = 0.5 + 0.25 * this.dir;
                this_.setPosCase(var34, cy2, var41, 1.0);
                propsStunTime = cast(inf.props.stunTime, Float);
                this_.setAffectS(8, propsStunTime);
                this_.disableRepellingForS(cast(inf.props.stunTime, Float), null);
                this.lastThrownDir = this.dir;
                bumpX = Math.log(this.dis) * cast(inf.props.bump, Float) * Math.cos(this.ang);
                bumpY = Math.log(this.dis) * cast(inf.props.bump, Float) * Math.sin(this.ang);
                this_.bump(bumpX, bumpY, null);
            }
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grabHardy");
        this.grabHardyAtk = super.createOldMobSkill(inf1);
        this.grabHardyAtk.addSurroundingCircle(inf1.radius);
        this.grabHardyAtk.canUse = function(): Bool {
        var var30: Float;
        var var31: Float;
        var var37: Float;
        var var50: Float;
        var var15: Bool;
        if (this.aTarget != null && this.aTarget.get_pf() == this.get_pf() && !(0.0 < this.getOldSkill("throw").coolDownF)) {
            var arg0ATarget: Entity = this.aTarget;
            if (arg0ATarget == null) {
                var30 = 99999.0;
            } else {
                if (arg0ATarget == null) {
                    var31 = 99999.0;
                } else {
                    var37 = this.cx + this.xr - (arg0ATarget.cx + arg0ATarget.xr);
                    var50 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0ATarget.cy + arg0ATarget.yr - 0.020833333333333332 * arg0ATarget.hei);
                    var31 = var37 * var37 + var50 * var50;
                }
                var30 = Math.sqrt(var31);
            }
            var15 = var30 <= cast(this.getOldSkillInfos("throw").props.distance, Float);
        } else {
            var15 = false;
        }
        if (var15) {
            return false;
        }
        for (hardy in (cast pr.Level.inlineL41(this._level.entitiesByClass, 55332) : Array<en.mob.ThrowableMushroom>)) {
            if (hardy.get_pf() == this.get_pf()) {
                return true;
            }
        }
        return false;
    };
        this.grabHardyAtk.dynOnChargeStart = function() {
        var item2: en.mob.ThrowableMushroom;
        var var53: Bool;
        var var116: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item3: en.mob.ThrowableMushroom;
        var var23: Float;
        var var129: Float;
        var var137: Float;
        var var143: Float;
        var var151: Float;
        var var172: tool.DecisionHelper.DecisionElement;
        var var206: tool.DecisionHelper.DecisionElement;
        var var216: Int;
        var dHardy: tool.DecisionHelper = new tool.DecisionHelper((cast pr.Level.inlineL41(this._level.entitiesByClass, 55332) : Array<Dynamic>));
        var dHardyElementsCount: Int = dHardy.elementsCount;
        for (var10 in 0...dHardyElementsCount) {
            if (!dHardy.all[var10].out) {
                item2 = dHardy.all[var10].item;
                var53 = !(item2.life > 0 && !item2.destroyed);
            } else {
                var53 = false;
            }
            if (var53) {
                dHardy.all[var10].out = true;
            }
        }
        var dHardyElementsCount2: Int = dHardy.elementsCount;
        for (var62 in 0...dHardyElementsCount2) {
            if (!dHardy.all[var62].out && (dHardy.all[var62].item : en.mob.ThrowableMushroom).get_pf() != this.get_pf()) {
                dHardy.all[var62].out = true;
            }
        }
        var dHardyElementsCount3: Int = dHardy.elementsCount;
        for (var84 in 0...dHardyElementsCount3) {
            if (!dHardy.all[var84].out && (function(hardy: en.mob.ThrowableMushroom): Bool {
        for (otherLaurel in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33887) : Array<en.mob.Pitcher>)) {
            if (otherLaurel != this && otherLaurel.tHardy == hardy) {
                return true;
            }
        }
        return false;
        })(dHardy.all[var84].item)) {
                dHardy.all[var84].out = true;
            }
        }
        var dHardyElementsCount4: Int = dHardy.elementsCount;
        for (var107 in 0...dHardyElementsCount4) {
            if (!dHardy.all[var107].out) {
                var116 = dHardy.all[var107];
                score2 = var116.score;
                item3 = dHardy.all[var107].item;
                if (item3 == null) {
                    var23 = 99999.0;
                } else {
                    var129 = (this.cx + this.xr) * 24.0;
                    var137 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var143 = (item3.cx + item3.xr) * 24.0;
                    var151 = (item3.cy + item3.yr) * 24.0 - item3.hei * 0.5;
                    var23 = Math.sqrt((var129 - var143) * (var129 - var143) + (var137 - var151) * (var137 - var151));
                }
                var116.score = score2 + -var23;
            }
        }
        var dHardyElementsCount5: Int = dHardy.elementsCount;
        for (var163 in 0...dHardyElementsCount5) {
            if (!dHardy.all[var163].out) {
                var172 = dHardy.all[var163];
                var172.score += ((dHardy.all[var163].item : en.mob.ThrowableMushroom).cd.fastCheck.exists(2061500416) ? -10.0 : 0.0);
            }
        }
        var dHardyElementsCount6: Int = dHardy.elementsCount;
        for (var190 in 0...dHardyElementsCount6) {
            if (!dHardy.all[var190].out) {
                dHardy.all[var190].item;
                var206 = dHardy.all[var190];
                var206.score += Math.random();
            }
        }
        this.tHardy = dHardy.getBest();
        if (this.tHardy != null) {
            this.grabHardyAtk.playChargeSfx(null, null, false, 0.0, null);
            var arg0THardy: en.mob.ThrowableMushroom = this.tHardy;
            if (arg0THardy == null) {
                var216 = this.dir;
            } else {
                var216 = ((arg0THardy.cx + arg0THardy.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var230: Int = (var216 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var230) {
                this.onDirChange(var230);
            }
            this.dir = var230;
            this.tHardy.laurelCalled(this);
            this._level.fx.wakeUp(this);
            this.move.goto(this.tHardy.cx, this.tHardy.cy);
        }
    };
        this.grabHardyAtk.dynOnCharging = function(_arg: Float) {
        var var16: Bool;
        if (this.tHardy != null) {
            var arg0THardy: en.mob.ThrowableMushroom = this.tHardy;
            var16 = !(arg0THardy.life > 0 && !arg0THardy.destroyed);
        } else {
            var16 = true;
        }
        if (!var16 && this.tHardy.get_pf() == this.get_pf() && this.tHardy.laurelCalling == this) {
            if (this.tHardy.affects[8].length <= 0) {
                if (this.tHardy.affects[23].length <= 0) {
                    if (this.tHardy.affects[15].length > 0) {
                        this.grabHardyAtk.interrupt();
                    }
                } else {
                    this.grabHardyAtk.interrupt();
                }
            } else {
                this.grabHardyAtk.interrupt();
            }
        } else {
            this.grabHardyAtk.interrupt();
        }
    };
        this.grabHardyAtk.dynOnChargeComplete = function(): Void { this.tHardy = null; };
        this.grabHardyAtk.dynOnInterrupt = function(_arg: Float) {
        var a: Bool = false;
        if (a) {
            this.tHardy = null;
        }
    };
        var var18: Array<Int> = ([] : Array<Int>);
        var var21: Array<Int> = ([] : Array<Int>);
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var21[0] = -1;
        var18[0] = -1;
        var tLocked: Array<Bool> = [false];
        inf1 = super.getOldSkillInfos("throwHardy");
        this.throwHardyAtk = super.createOldMobSkill(inf1);
        this.throwHardyAtk.addSurroundingCircle(inf1.radius);
        this.throwHardyAtk.interruptIfCannotUseAnymore = true;
        this.throwHardyAtk.canUse = function(): Bool {
        var var2: LevelMap;
        var var25: LevelMap;
        var arg0Cx: Int;
        var var27: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var50: LevelMap;
        var var52: Int;
        var var53: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var25 = null;
                } else {
                    var25 = this._level.map;
                }
                arg0Cx = this.cx;
                var27 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[arg0Cx + var27 * var25.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var50 = null;
                            } else {
                                var50 = this._level.map;
                            }
                            var52 = this.cx;
                            var53 = this.cy;
                            var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var50 = null;
                        } else {
                            var50 = this._level.map;
                        }
                        var52 = this.cx;
                        var53 = this.cy;
                        var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18 && this.aTarget != null) {
            return !this.aTarget.inSanctuaryRoom(this);
        }
        return false;
    };
        this.throwHardyAtk.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        var var37: Array<Dynamic> = tLocked;
        var37[0] = false;
        var aTargetCy: Int = this.aTarget.cy;
        var var22: Array<Int> = var21;
        var22[0] = this.aTarget.cx;
        var var50: Array<Int> = var18;
        var50[0] = aTargetCy;
        this.throwHardyAtk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        this.throwHardyAtk.dynOnCharging = function(__lam0: Float): Void { __anon_28420(__ClosureCtx_13641.Ctx(this, tLocked, var21, var18), __lam0); };
        this.throwHardyAtk.dynOnAnnounce = () -> {
        var var1: Array<Dynamic> = tLocked;
        var1[0] = true;
        var var31: Int = (((var21[0] + 0.5) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var31) {
            this.onDirChange(var31);
        }
        this.dir = var31;
        return;
    };
        this.throwHardyAtk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play2.play("throwIdle", 1, true);
        this.throwHardyAtk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        this.throwHardyAtk.dynOnChargeComplete = () -> {
        var g: en.gr.EnemyGrenadeHardy = new en.gr.EnemyGrenadeHardy(this, this.tHardy, this.aTarget, inf1);
        g.init();
        g.throwUsingFakePhysics(var21[0], var18[0]);
        g.traceFakePhysicsTrajectory(16712021);
        this.tHardy.startLaunch();
        this.tHardy = null;
        return;
    };
        this.throwHardyAtk.dynOnInterrupt = function(_arg: Float) {
        this.tHardy.finishedLaunchAt(this.cx, this.cy, false, this.aTarget);
        this.tHardy.setAffectS(8, 1.0);
        this.tHardy = null;
    };
        this.throwHardyAtk.dynNeedFacing = function(): Bool {
        var var16: Float;
        var var4: Float = this.aTarget.cy - this.cy;
        if ((var4 < 0.0 ? -var4 : var4) >= 2.0) {
            var var15: Float = this.cx - this.aTarget.cx;
            var16 = (var15 < 0.0 ? -var15 : var15);
        } else {
            return false;
        }
        return var16 >= 2.0;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("throwRock");
        this.throwRockAtk = super.createOldMobSkill(inf2);
        this.throwRockAtk.addFrontRect(inf2.radius, 3.0, inf2.props.triggerDistance, null, null);
        this.throwRockAtk.canUse = function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return var18 && this.aTarget != null;
    };
        this.throwRockAtk.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        play2.play("loadAtkC", 99999, true);
        this.throwRockAtk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        this.throwRockAtk.dynOnAnnounce = () -> {
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
        this._level.fx.linePreview((this.cx + this.xr) * 24.0 + this.dir * 24 * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5, ang, 24.0 * cast(inf2.props.distance, Float), 0.6, 12947475, null);
        return;
    };
        this.throwRockAtk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        play2.play("atkCLoadIdle", 1, true);
        this.throwRockAtk.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.playEnmAnim("fxLaurelAtkC/fxLaurelAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, cast(inf2.execAnimSpd, Float) * this.throwRockAtk.getCastSpeed(), null);
        this._level.fx.groundStones((this.cx + this.xr) * 24.0 - this.dir * 24, (this.cy + this.yr) * 24.0, null, 0.5);
        return;
    };
        this.throwRockAtk.dynOnChargeComplete = () -> {
        var ang: Float;
        var pivot2: SpritePivot;
        var var108: LibGroup;
        var var111: LibGroup;
        var var114: FrameData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
        var dir2: Int = this.dir;
        if (dir2 == 1) {
            ang = -cast(inf2.props.ang, Float);
        } else {
            ang = 3.14 + cast(inf2.props.ang, Float);
        }
        var b: en.bu.ThrownRock = new en.bu.ThrownRock(this, atk, ang, cast(inf2.props.speed, Float));
        b.init();
        b.setPosPixel((this.cx + this.xr) * 24.0 + this.dir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var bSpr: HSprite = b.spr;
        var groupId: String = this.rockSprite.group.id;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (groupId == null) {
                bSpr.groupName = null;
                bSpr.group = null;
                bSpr.frameData = null;
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (groupId != null && groupId != bSpr.groupName) {
            bSpr.groupName = groupId;
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var108 = lib3.currentGroup;
            } else {
                var108 = lib3.groups.get(groupName2);
            }
            bSpr.group = var108;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var111 = lib2.currentGroup;
            } else {
                var111 = lib2.groups.get(groupName3);
            }
            if (var111 == null) {
                var114 = null;
            } else {
                var114 = var111.frames[0];
            }
            bSpr.frameData = var114;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        var var150: Null<Float> = 2.0;
        if (var150 == null) {
            var150 = 1.0;
        }
        b.removeAllLights(true);
        var var157: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(16758801, 1.2 * cast(var150, Float), 5.0 * var157, 0.35);
        b.enableDefaultGravity(null);
        b.maxDist = cast(inf2.props.distance, Float) * 24.0;
        b.tail = en.BulletTail.Line(16758801, 0.4, null);
        b.isHeavy = true;
        b.onBulletHit = (__lam0: Entity, __lam1: tool.atk.AttackData) -> __anon_28431(__ClosureCtx_13649.Ctx(this, inf2, b), __lam0, __lam1);
        return;
    };
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 23) {
            if (isActive) {
                super.interruptSkills();
                this.tHardy = null;
            } else {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function onDie(): Void {
        if (this.tHardy != null) {
            this.tHardy.finishedLaunchAt(this.tHardy.cx, this.tHardy.cy, false, null);
        }
        super.onDie();
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.hardyShield != null) {
            var hardyShield2: HSprite = this.hardyShield;
            if (hardyShield2 != null && hardyShield2.parent != null) {
                hardyShield2.parent.removeChild(hardyShield2);
            }
        }
        this.hardyShield = null;
    }

    public function updateHardyLaunch(forced: Bool = false): Void {
        if (this.hardyShield == null) {
            var var6: Null<Float> = 0.5;
            var var7: Null<Float> = 0.5;
            if (var7 == null) {
                var7 = 0.0;
            }
            if (var6 == null) {
                var6 = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "hardyShield", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var6, Float);
            pivot2.centerFactorY = cast(var7, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.hardyShield = hSprite;
            this.hardyShield.set_visible(false);
            this._level.scroller.addChildAt(this.hardyShield, this.curLayer);
        }
        this.hardyShield.set_visible(this.tHardy != null && this.tHardy.inHand);
        if (this.hardyShield.visible) {
            this.updateHandSprite(this.hardyShield);
        }
    }

    public function updateRockLaunch(forced: Bool = false): Void {
        if (this.rockSprite == null) {
            var var6: Null<Float> = 0.5;
            var var7: Null<Float> = 0.5;
            if (var7 == null) {
                var7 = 0.0;
            }
            if (var6 == null) {
                var6 = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "groundPart0", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var6, Float);
            pivot2.centerFactorY = cast(var7, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.rockSprite = hSprite;
            this.rockSprite.set_visible(false);
            this._level.scroller.addChildAt(this.rockSprite, this.curLayer);
        }
        if (!(0.0 < this.throwRockAtk.chargeF) && !forced) {
            this.rockSprite.set_visible(false);
            return;
        }
        this.updateHandSprite(this.rockSprite);
    }

    public function updateHandSprite(handSprite: HSprite): Void {
        if (this.get_handTracks() != null) {
            this.px = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
            this.py = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
            var var38: Float = this.px + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
            var var45: Float = this.py + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
            handSprite.posChanged = true;
            handSprite.x = var38;
            handSprite.posChanged = true;
            handSprite.y = var45;
        }
    }

    public override function get_shootX(): Float {
        if (this.get_handTracks() == null) {
            return super.get_shootX();
        }
        var px: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return px + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public override function get_shootY(): Float {
        if (this.get_handTracks() == null) {
            return super.get_shootY();
        }
        var py: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return py + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function inDetectArea(e: Entity): Bool {
        var oldSkill: OldSkill;
        if (!super.inDetectArea(e)) {
            oldSkill = super.getOldSkill("grabHardy");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "grabHardy";
            }
        } else {
            return true;
        }
        var var9: Room;
        if (Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(e) != null) {
            if (e._level == null) {
                var9 = null;
            } else {
                var var11: LevelMap;
                if (e._level == null) {
                    var11 = null;
                } else {
                    var11 = e._level.map;
                }
                var9 = var11.getRoomAt(e.cx, e.cy);
            }
        } else {
            return false;
        }
        var var23: Room;
        if (var9 != null) {
            if (e._level == null) {
                var23 = null;
            } else {
                var var25: LevelMap;
                if (e._level == null) {
                    var25 = null;
                } else {
                    var25 = e._level.map;
                }
                var23 = var25.getRoomAt(e.cx, e.cy);
            }
        } else {
            return false;
        }
        var var14: Room;
        if (this._level == null) {
            var14 = null;
        } else {
            var var31: LevelMap;
            if (this._level == null) {
                var31 = null;
            } else {
                var31 = this._level.map;
            }
            var14 = var31.getRoomAt(this.cx, this.cy);
        }
        var var36: Room;
        if (var23 != var14) {
            if (e._level == null) {
                var36 = null;
            } else {
                var var38: LevelMap;
                if (e._level == null) {
                    var38 = null;
                } else {
                    var38 = e._level.map;
                }
                var36 = var38.getRoomAt(e.cx, e.cy);
            }
        } else {
            return true;
        }
        var var43: Room;
        if (this._level == null) {
            var43 = null;
        } else {
            var var45: LevelMap;
            if (this._level == null) {
                var45 = null;
            } else {
                var45 = this._level.map;
            }
            var43 = var45.getRoomAt(this.cx, this.cy);
        }
        return var36.isConnected(var43);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.grabHardyAtk.chargeF > 0.0 && e == this.tHardy) {
            this.grabHardyAtk.interrupt();
            this.tHardy.prepareForLaunch();
            this.throwHardyAtk.prepare(null);
        }
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var2: Null<Float>;
        if ((this.life > 0 && this.aTarget != null && this.aTarget.life > 0 && this.aTarget.get_pf() == super.get_pf() && this.oldSkills != null && super.getOldSkill("throw") != null && !(0.0 < super.getOldSkill("throw").coolDownF) || this.grabHardyAtk != null && this.grabHardyAtk.chargeF > 0.0) && this.oldSkills != null) {
            var2 = super.getOldSkillInfos("throw").props.speed;
        } else {
            var2 = 1.0;
        }
        return moveSpeedMul * cast(var2, Float);
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
            this.move.goto(this.nemesisTarget.cx, this.cy);
            return;
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var var21: Bool;
            if (this._level != null) {
                var var8: LevelMap;
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    var var39: LevelMap;
                    if (this._level == null) {
                        var39 = null;
                    } else {
                        var39 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var43: Int;
                    var43 = this.cy + 1;
                    var var66: LevelMap;
                    var var68: Int;
                    var var69: Int;
                    if (cx2 < 0 || cx2 >= var39.wid || var43 < 0 || var43 >= var39.hei || var39.collisions[cx2 + var43 * var39.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var11: LevelMap;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var66 = null;
                                } else {
                                    var66 = this._level.map;
                                }
                                var68 = this.cx;
                                var69 = this.cy;
                                var21 = var68 >= 0 && var68 < var66.wid && var69 >= 0 && var69 < var66.hei && var66.collisions[var68 + var69 * var66.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var66 = null;
                            } else {
                                var66 = this._level.map;
                            }
                            var68 = this.cx;
                            var69 = this.cy;
                            var21 = var68 >= 0 && var68 < var66.wid && var69 >= 0 && var69 < var66.hei && var66.collisions[var68 + var69 * var66.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
            var var28: Bool;
            if (!var21 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                var28 = false;
            } else {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                if (aTarget2._level != null) {
                    var var89: LevelMap;
                    if (aTarget2._level == null) {
                        var89 = null;
                    } else {
                        var89 = aTarget2._level.map;
                    }
                    if (var89 != null) {
                        var var92: LevelMap;
                        if (aTarget2._level == null) {
                            var92 = null;
                        } else {
                            var92 = aTarget2._level.map;
                        }
                        var cx3: Int;
                        cx3 = aTarget2.cx;
                        var var97: Int;
                        var97 = aTarget2.cy + 1;
                        var var129: LevelMap;
                        var var131: Int;
                        var var132: Int;
                        if (cx3 < 0 || cx3 >= var92.wid || var97 < 0 || var97 >= var92.hei || var92.collisions[cx3 + var97 * var92.wid] & 1 != 0) {
                            var yr3: Float;
                            yr3 = aTarget2.yr;
                            var var117: LevelMap;
                            if (aTarget2._level == null) {
                                var117 = null;
                            } else {
                                var117 = aTarget2._level.map;
                            }
                            var groundYr2: Float;
                            groundYr2 = var117.getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr);
                            if (yr3 >= groundYr2 && aTarget2.dy == 0.0) {
                                var28 = true;
                            } else {
                                if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                    if (aTarget2._level == null) {
                                        var129 = null;
                                    } else {
                                        var129 = aTarget2._level.map;
                                    }
                                    var131 = aTarget2.cx;
                                    var132 = aTarget2.cy;
                                    var28 = var131 >= 0 && var131 < var129.wid && var132 >= 0 && var132 < var129.hei && var129.collisions[var131 + var132 * var129.wid] & 512 != 0;
                                } else {
                                    var28 = false;
                                }
                            }
                        } else {
                            if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                if (aTarget2._level == null) {
                                    var129 = null;
                                } else {
                                    var129 = aTarget2._level.map;
                                }
                                var131 = aTarget2.cx;
                                var132 = aTarget2.cy;
                                var28 = var131 >= 0 && var131 < var129.wid && var132 >= 0 && var132 < var129.hei && var129.collisions[var131 + var132 * var129.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        var28 = false;
                    }
                } else {
                    var28 = false;
                }
            }
            if (var28 && (!this.move.hasTarget() || super.canUpdateMove()) && !(0.0 < super.getOldSkill("throw").coolDownF) && !this.move.goto(this.aTarget.cx, this.aTarget.cy)) {
                super.behaviour_platformPatrol();
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.updateHardyLaunch();
        this.updateRockLaunch();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Pitcher.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Pitcher.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.ang = 0.0;
        this.dis = 0.0;
        this.tHardy = null;
        this.lastThrownDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public static function __anon_28420(arg0: __ClosureCtx_13641, tLocked: Float): Void {
        var var6: Bool = (switch (arg0) { case __ClosureCtx_13641.Ctx(_, __param, _, _): __param; })[0];
        if (!var6 && (switch (arg0) { case __ClosureCtx_13641.Ctx(__param, _, _, _): __param; }).throwHardyAtk.getTouchingAreaFor((switch (arg0) { case __ClosureCtx_13641.Ctx(__param, _, _, _): __param; }).aTarget) != null) {
            var aTargetCy: Int = (switch (arg0) { case __ClosureCtx_13641.Ctx(__param, _, _, _): __param; }).aTarget.cy;
            var var13: Array<Int> = (switch (arg0) { case __ClosureCtx_13641.Ctx(_, _, __param, _): __param; });
            var13[0] = (switch (arg0) { case __ClosureCtx_13641.Ctx(__param, _, _, _): __param; }).aTarget.cx;
            var var26: Array<Int> = (switch (arg0) { case __ClosureCtx_13641.Ctx(_, _, _, __param): __param; });
            var26[0] = aTargetCy;
        }
    }

    public static function __anon_28431(arg0: __ClosureCtx_13649, inf: Entity, b: tool.atk.AttackData): Void {
        (switch (arg0) { case __ClosureCtx_13649.Ctx(__param, _, _): __param; })._level.fx.dirtExplosion(((switch (arg0) { case __ClosureCtx_13649.Ctx(_, _, __param): __param; }).cx + (switch (arg0) { case __ClosureCtx_13649.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_13649.Ctx(_, _, __param): __param; }).cy + (switch (arg0) { case __ClosureCtx_13649.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_13649.Ctx(_, _, __param): __param; }).hei * 0.5, 24.0, 6507316, 6451334);
        if (b.isSuccess()) {
            inf.bump((switch (arg0) { case __ClosureCtx_13649.Ctx(__param, _, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_13649.Ctx(_, __param, _): __param; }).props.bump, Float), 0.0, null);
            inf.setAffectS(8, cast((switch (arg0) { case __ClosureCtx_13649.Ctx(_, __param, _): __param; }).props.duration, Float));
        }
    }
}
