// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class Spiker extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spiker {
        var e: en.mob.Spiker = new en.mob.Spiker(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [43653, 32068, 38538];
    public var left: Int;
    public var right: Int;
    public var tcy: Int;
    public var skewTimer: Float;
    public var spikes: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var squash: Float;
    public var spikePt: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Spiker", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 19.200000000000003;
        super.setAffectResist(8, 1.0);
        super.setAffectResist(9, 1.0);
        this.skewTimer = 0.0;
        this.squash = 0.0;
        this.onScreenPadding = 550;
        this.spikePt = new tool.CPoint(0, 0);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Spiker);

    public override function initGfx(): Void {
        super.initGfx();
        this.skewTimer = 0.0;
        this.squash = 0.0;
        this.spikes = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        var get2: SpriteLib = Assets.lib.get("atlas/mushroom.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/mushroom_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, null);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.createLight(cast(this._infos.glowInnerColor, Int), cast 2, cast 8, null);
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.spikes) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.spikes = null;
    }

    public override function contactAttack(e: Entity): Void {
    }

    public override function behaviourAi(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        return true;
    }

    public function willSpikeAtPoint(pt: tool.CPoint): Bool {
        var oldSkill: OldSkill = super.getOldSkill("spikes");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "spikes";
        }
        return Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF > 0.0 && pt.cy == this.tcy && pt.cx >= this.left && pt.cy <= this.right;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var ccDist: Int = 7;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spikes");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUseOn = (this_) -> {
        var var10: Float;
        var var77: Float;
        var var41: Bool;
        var var282: Int;
        var var48: Bool;
        var var393: Int;
        var var55: Int;
        var var63: Bool;
        var var522: Int;
        var var645: Int;
        var var64: ((Int, Int) -> Bool);
        if (this._level.game.hasCinematic()) {
            return false;
        }
        var diffLayer2: Int = this.diffLayer;
        var var707: Bool;
        if (diffLayer2 >= 1) {
            if (this_ == null) {
                var10 = 99999.0;
            } else {
                var var68: Float;
                if (this_ == null) {
                    var68 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var77 = this.cx + this.xr - (this_.cx + this_.xr);
                    var var93: Float = this.cy + this.yr - rpHalf * this.hei - (this_.cy + this_.yr - rpHalf * this_.hei);
                    var68 = var77 * var77 + var93 * var93;
                }
                var10 = Math.sqrt(var68);
            }
            if (!(ccDist < var10)) {
                            var var23: Bool;
                var var134: Bool;
                var tr0_var9: level.LevelMap;
                var tr0_var129: level.LevelMap;
                var tr0_var16: level.LevelMap;
                var tr0_var215: level.LevelMap;
                var tr0_var41: level.LevelTypes.SpotFlags;
                var tr0_var231: level.LevelMap;
                var tr0_var35: level.LevelMap;
                var tr0_var322: level.LevelMap;
                var tr0_var332: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var tr0_var364: level.LevelMap;
                var tr0_var397: level.LevelMap;
                var tr0_var451: level.LevelMap;
                var tr0_var461: level.LevelTypes.SpotFlags;
                var tr0_var480: level.LevelMap;
                var tr0_var516: level.LevelMap;
                var tr0_var573: level.LevelMap;
                var tr0_var584: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var tr0_var13: Bool;
                if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = this_.cx;
                    var tr0_eCy: Int = this_.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    var134 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            var134 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            var134 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var134 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            var134 = tr0_var626;
                        }
                    }
                }
                var707 = !var134;
            } else {
                var707 = true;
            }
        } else {
            var707 = false;
        }
        if (var707) {
            return false;
        }
        if (this_.distToGroundCase() > 3.0) {
            return false;
        }
        var var716: LevelMap;
        if (this._level == null) {
            var716 = null;
        } else {
            var716 = this._level.map;
        }
        var this_Cx2: Int = this_.cx;
        var var722: LevelMap;
        if (this._level == null) {
            var722 = null;
        } else {
            var722 = this._level.map;
        }
        var groundY: Int = var722.getGroundY(this_.cx, this_.cy);
        var pf: Platform = var716.platformGrid[this_Cx2 + groundY * var716.wid];
        if (pf == null) {
            return false;
        }
        return pf.wid >= 3;
    };
        atk.dynNeedFacing = () -> false;
        atk.dynOnChargeStart = () -> {
        var var8: LevelMap;
        var var55: LevelMap;
        var var78: LevelMap;
        this.skewTimer = 0.0;
        var baseX = this.diffLayer == 0 ? this.aTarget.cx : this.cx;
            var baseY = this.diffLayer == 0 ? this.aTarget.cy : this.cy;
            this.tcy = (this._level == null ? null : this._level.map).getGroundY(baseX, baseY);
        this.left = baseX;
        while (true) {
            var var51: Float = this.left - baseX;
            var var13: Float = (var51 < 0.0 ? -var51 : var51);
            var propsDistance: Float = cast(inf.props.distance, Float);
            var var19: Bool;
            if (propsDistance >= var13) {
                if (this._level == null) {
                    var55 = null;
                } else {
                    var55 = this._level.map;
                }
                var var60: Int = this.left - 1;
                var var63: Int = this.tcy + 1;
                var19 = var55.hasColl(var60, var63);
            } else {
                var19 = false;
            }
            var var103: Bool;
            if (var19) {
                if (this._level == null) {
                    var78 = null;
                } else {
                    var78 = this._level.map;
                }
                var var84: Int = this.left - 1;
                var tcy2: Int = this.tcy;
                var103 = !(var78.hasColl(var84, tcy2));
            } else {
                var103 = false;
            }
            if (!var103) {
                break;
            }
            var var104: en.mob.Spiker = this;
            var104.left--;
        }
        this.right = baseX;
        while (true) {
            var var112: Float = this.right - baseX;
            var var114: Float = (var112 < 0.0 ? -var112 : var112);
            var propsDistance2: Float = cast(inf.props.distance, Float);
            var var148: Bool;
            if (propsDistance2 >= var114) {
                var var121: LevelMap;
                if (this._level == null) {
                    var121 = null;
                } else {
                    var121 = this._level.map;
                }
                var var127: Int = this.right + 1;
                var var131: Int = this.tcy + 1;
                var148 = var121.hasColl(var127, var131);
            } else {
                var148 = false;
            }
            var var177: Bool;
            if (var148) {
                var var151: LevelMap;
                if (this._level == null) {
                    var151 = null;
                } else {
                    var151 = this._level.map;
                }
                var var157: Int = this.right + 1;
                var tcy3: Int = this.tcy;
                var177 = !(var151.hasColl(var157, tcy3));
            } else {
                var177 = false;
            }
            if (!var177) {
                break;
            }
            var var178: en.mob.Spiker = this;
            var178.right++;
        }
        atk.playChargeSfx(null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.left * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.right + 1) * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var var10: Bool;
        var arg0Cd: tool.Cooldown = this.cd;
        var var28: Float = 0.06 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(473956352)) {
            var10 = true;
        } else {
            var var31: Float = Math.ffloor(var28 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(473956352);
            if (get2 == null || !(var31 < get2.frames) || !false) {
                if (var31 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var31;
                    } else {
                        var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(473956352, var31);
                        arg0Cd.fastCheck.set(473956352, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var var48: Int = this.right + 1;
            for (tcx in this.left...var48) {
                var var20: LevelMap;
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                var var50: Int = this.tcy + 1;
                if (var20.hasColl(tcx, var50)) {
                    this._level.fx.mushroomAnnounce((tcx + 0.5) * 24.0, (this.tcy + 1) * 24, r);
                }
            }
        }
    };
        atk.dynOnChargeComplete = () -> {
        var var8: LevelMap;
        var var77: en.mob.Spiker;
        var tcy2: Int;
        var var78: Int;
        var get2: LibGroup;
        var var41: Null<Int>;
        var tcy3: Int;
        this.skewTimer = 0.0;
        this.squash = 1.0;

        for (tcx in this.left...this.right + 1) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var77 = this;
            tcy2 = var77.tcy;

            if (var8.hasColl(tcx, tcy2 + 1)) {
                var n: Int = 3 + Std.random(2);
                for (i in 0...n) {
                    var eName: String = "mushroomSpike";
                    var e: HSprite = null;
                    var assetsGameElements: SpriteLib = Assets.gameElements;
                    var rpRandom:Int->Int = null;
                        var rpFrame = 0;
                        if (eName == null || rpFrame < 0 || !assetsGameElements.groups.exists(eName) || (assetsGameElements.groups.get(eName) : LibGroup).frames.length <= rpFrame) {
                        throw "Unknown group " + eName;
                    }
                    var var99: LibGroup;
                    if (eName == null) {
                        var99 = assetsGameElements.currentGroup;
                    } else {
                        var99 = assetsGameElements.groups.get(eName);
                    }
                    var eFrame: Int = (rpRandom == null ? Std.random : rpRandom)(var99.frames.length);
                    var var111: Bool;
                    if (Main.ME == null || Main.ME.options.noBlood != false) {
                            var lib = Assets.gameElements;
                            var id = eName + "_noblood";
                            if (id == null || eFrame < 0 || !lib.groups.exists(id)) {
                                var111 = false;
                            } else {
                                get2 = lib.groups.get(id);
                                var111 = get2.frames.length > eFrame && get2.frames[eFrame] != null;
                            }
                        } else {
                            var111 = false;
                        }
                        if (var111) {
                        var var41:Null<Int> = eFrame;
                        var rpSmooth:Null<Bool> = null;
                            var rpParent:h2d.Object<Dynamic> = null;
                            if (var41 == null) {
                            var41 = 0;
                        }
                        e = new HSprite(Assets.gameElements, eName + "_noblood", var41);
                        if (rpParent != null) {
                                rpParent.addChild(e);
                        }
                        var ePivot: SpritePivot = e.pivot;
                        ePivot.centerFactorX = 0.0;
                        ePivot.centerFactorY = 0.0;
                        ePivot.usingFactor = true;
                        ePivot.isUndefined = false;
                        if (rpSmooth != null) {
                                e.smooth = rpSmooth;
                        }
                    } else {
                        var var125: Null<Int> = eFrame;
                        var rpSmooth:Null<Bool> = null;
                            var rpParent:h2d.Object<Dynamic> = null;
                            if (var125 == null) {
                            var125 = 0;
                        }
                        e = new HSprite(Assets.gameElements, eName, var125);
                        if (rpParent != null) {
                                rpParent.addChild(e);
                        }
                        var ePivot2: SpritePivot = e.pivot;
                        ePivot2.centerFactorX = 0.0;
                        ePivot2.centerFactorY = 0.0;
                        ePivot2.usingFactor = true;
                        ePivot2.isUndefined = false;
                        if (rpSmooth != null) {
                                e.smooth = rpSmooth;
                        }
                    }
                    var ePivot3: SpritePivot = e.pivot;
                    ePivot3.centerFactorX = 0.05;
                    ePivot3.centerFactorY = 0.5;
                    ePivot3.usingFactor = true;
                    ePivot3.isUndefined = false;
                    var var143: en.mob.Spiker = this;
                    var var144: pr.Level = var143._level;
                    var144.scroller.addChildAt(e, Const.DP_ROOM_FRONT);
                    e.posChanged = true;
                    e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
                    var var155: en.mob.Spiker = this;
                    tcy3 = var155.tcy;
                    var var160: Float = (tcy3 + 1) * 24;
                    e.posChanged = true;
                    e.y = var160;
                    var rpRot = -1.57 + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    e.posChanged = true;
                    e.rotation = rpRot;
                    var s: Float = 0.5 + Math.random() * 0.5;
                    var var181: Float = s * 1.5;
                    e.posChanged = true;
                    e.scaleX = var181;
                    e.posChanged = true;
                    e.scaleY = var181;
                    this.spikes.push({ e: e, s: s, t: -0.2 + Math.random() * 0.2 });
                }
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(7);
        a.addTag(9);
        var e1: tool.Team.TeamIterator;
        if (this._team == null) {
            e1 = null;
        } else {
            var var198: tool.Team = this._team;
            e1 = var198.opponentsIterator.reset(var198);
        }
        while (e1.hasNext()) {
            var e2: Entity = e1.next();
            if (e2.cx >= this.left && e2.cx <= this.right && (e2.cy == this.tcy || e2.cy == this.tcy - 1 && e2.yr >= 0.33)) {
                tool.atk.AttackUtils.hit(a, e2);
            }
        }
        atk.playReleaseSfx(null, null);
        return;
    };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        for (e in this.spikes) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                var eE: HSprite;
                eE = e.e;
                eE.posChanged = true;
                var scaleX2: Float;
                scaleX2 = eE.scaleX;
                var var38: Float;
                var38 = (e.s - e.e.scaleX) * 0.15;
                eE.scaleX = scaleX2 + var38;
                var eE2: HSprite;
                eE2 = e.e;
                eE2.posChanged = true;
                var scaleY2: Float;
                scaleY2 = eE2.scaleY;
                var var48: Float;
                var48 = (e.s - e.e.scaleY) * 0.15;
                eE2.scaleY = scaleY2 + var48;
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite;
                    eE3 = e.e;
                    eE3.posChanged = true;
                    var scaleX3: Float;
                    scaleX3 = eE3.scaleX;
                    var var62: Float;
                    var62 = e.s * 1.5 - e.e.scaleX;
                    eE3.scaleX = scaleX3 + var62 * 0.1;
                    var eE4: HSprite;
                    eE4 = e.e;
                    eE4.posChanged = true;
                    var scaleY3: Float;
                    scaleY3 = eE4.scaleY;
                    var var74: Float;
                    var74 = e.s * 1.5 - e.e.scaleY;
                    eE4.scaleY = scaleY3 + var74 * 0.1;
                } else {
                    var eE5: HSprite;
                    eE5 = e.e;
                    eE5.posChanged = true;
                    var scaleX4: Float;
                    scaleX4 = eE5.scaleX;
                    var var86: Float;
                    var86 = (0.0 - e.e.scaleX) * 0.25;
                    eE5.scaleX = scaleX4 + var86;
                    var eE6: HSprite;
                    eE6 = e.e;
                    eE6.posChanged = true;
                    var scaleY4: Float;
                    scaleY4 = eE6.scaleY;
                    var var96: Float;
                    var96 = (0.0 - e.e.scaleY) * 0.25;
                    eE6.scaleY = scaleY4 + var96;
                    if (e.e.scaleY <= 0.05) {
                        var eE7: HSprite;
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.spikes.remove(e);
                    }
                }
            }
        }
        if (super.hasSkillCharging()) {
            var chargingOldSkill: OldSkill = super.getChargingOldSkill();
            var r: Float;
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var var112: Float;
                var112 = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (var112 < 0.0 ? 0.0 : (var112 > 1.0 ? 1.0 : var112));
            }
            this.skewTimer += super.get_tmod() * (0.1 + 0.3 * r);
            var spr2: HSprite = this.spr;
            var var133: Float = 1.0 + (0.1 - 0.05 * r) * Math.sin(this.skewTimer);
            spr2.posChanged = true;
            spr2.scaleX = var133;
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.scaleY = 1.0 / this.spr.scaleX;
        }
        if (this.squash > 0.0) {
            this.skewTimer += super.get_tmod() * 0.5;
            var spr4: HSprite = this.spr;
            var var156: Float = 1.0 + this.squash * 0.5 * Math.sin(this.skewTimer);
            spr4.posChanged = true;
            spr4.scaleX = var156;
            var spr5: HSprite = this.spr;
            spr5.posChanged = true;
            spr5.scaleY = 1.0 / this.spr.scaleX;
            this.squash *= Math.pow(0.96, super.get_tmod());
            if (this.squash <= 0.03) {
                this.squash = 0.0;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spiker.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Spiker.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var left2: Int = this.left;
        if (left2 >= 0 && left2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = left2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), left2);
            @:privateAccess out4.pos += 4;
        }
        var right2: Int = this.right;
        if (right2 >= 0 && right2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = right2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), right2);
            @:privateAccess out7.pos += 4;
        }
        var tcy2: Int = this.tcy;
        if (tcy2 >= 0 && tcy2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = tcy2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), tcy2);
            @:privateAccess out10.pos += 4;
        }
        __ctx.addKnownRef(this.spikePt);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("left");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("right");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tcy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("spikePt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Spiker.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var14: Int = __ctx.input.get(__ctx.inPos++);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.left = var14;
        var var25: Int = __ctx.input.get(__ctx.inPos++);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.right = var25;
        var var36: Int = __ctx.input.get(__ctx.inPos++);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var36;
        this.spikePt = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
    }
}
