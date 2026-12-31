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

    @:s public var left: Int;
    @:s public var right: Int;
    @:s public var tcy: Int;
    public var skewTimer: Float;
    public var spikes: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var squash: Float;
    @:s public var spikePt: tool.CPoint;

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
        var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, null);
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("spikes");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUseOn = (this_) -> {
        var value: Float;
        var this2: Float;
        var eFrame2: Bool;
        var n2: Int;
        var n3: Bool;
        var n4: Int;
        var n5: Int;
        var n6: Bool;
        var n7: Int;
        var n8: Int;
        var fn: ((Int, Int) -> Bool);
        if (this._level.game.hasCinematic()) {
            return false;
        }
        var diffLayer: Int = this.diffLayer;
        var flag: Bool;
        if (diffLayer >= 1) {
            if (this_ == null) {
                value = 99999.0;
            } else {
                var value3: Float;
                if (this_ == null) {
                    value3 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    this2 = this.cx + this.xr - (this_.cx + this_.xr);
                    var value4: Float = this.cy + this.yr - rpHalf * this.hei - (this_.cy + this_.yr - rpHalf * this_.hei);
                    value3 = this2 * this2 + value4 * value4;
                }
                value = Math.sqrt(value3);
            }
            if (!(ccDist < value)) {
                            var flag2: Bool;
                var tr0_var361_2: Bool;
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
                    tr0_var361_2 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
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
                            tr0_var361_2 = false;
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
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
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
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        if (this_.distToGroundCase() > 3.0) {
            return false;
        }
        var levelMap: LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var this_Cx: Int = this_.cx;
        var levelMap2: LevelMap;
        if (this._level == null) {
            levelMap2 = null;
        } else {
            levelMap2 = this._level.map;
        }
        var groundY: Int = levelMap2.getGroundY(this_.cx, this_.cy);
        var pf: Platform = levelMap.platformGrid[this_Cx + groundY * levelMap.wid];
        if (pf == null) {
            return false;
        }
        return pf.wid >= 3;
    };
        atk.dynNeedFacing = () -> false;
        atk.dynOnChargeStart = () -> {
        var levelMap3: LevelMap;
        var n5: LevelMap;
        var levelMap4: LevelMap;
        this.skewTimer = 0.0;
        var baseX = this.diffLayer == 0 ? this.aTarget.cx : this.cx;
            var baseY = this.diffLayer == 0 ? this.aTarget.cy : this.cy;
            this.tcy = (this._level == null ? null : this._level.map).getGroundY(baseX, baseY);
        this.left = baseX;
        while (true) {
            var value6: Float = this.left - baseX;
            var value5: Float = (value6 < 0.0 ? -value6 : value6);
            var propsDistance: Float = cast(inf.props.distance, Float);
            var hasColl: Bool;
            if (propsDistance >= value5) {
                if (this._level == null) {
                    n5 = null;
                } else {
                    n5 = this._level.map;
                }
                var n11: Int = this.left - 1;
                var n6: Int = this.tcy + 1;
                hasColl = n5.hasColl(n11, n6);
            } else {
                hasColl = false;
            }
            var flag3: Bool;
            if (hasColl) {
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                var n12: Int = this.left - 1;
                var tcy2: Int = this.tcy;
                flag3 = !(levelMap4.hasColl(n12, tcy2));
            } else {
                flag3 = false;
            }
            if (!flag3) {
                break;
            }
            var this3: en.mob.Spiker = this;
            this3.left--;
        }
        this.right = baseX;
        while (true) {
            var value7: Float = this.right - baseX;
            var value8: Float = (value7 < 0.0 ? -value7 : value7);
            var propsDistance2: Float = cast(inf.props.distance, Float);
            var hasColl2: Bool;
            if (propsDistance2 >= value8) {
                var levelMap5: LevelMap;
                if (this._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = this._level.map;
                }
                var n9: Int = this.right + 1;
                var n13: Int = this.tcy + 1;
                hasColl2 = levelMap5.hasColl(n9, n13);
            } else {
                hasColl2 = false;
            }
            var flag4: Bool;
            if (hasColl2) {
                var levelMap6: LevelMap;
                if (this._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = this._level.map;
                }
                var n14: Int = this.right + 1;
                var tcy3: Int = this.tcy;
                flag4 = !(levelMap6.hasColl(n14, tcy3));
            } else {
                flag4 = false;
            }
            if (!flag4) {
                break;
            }
            var this4: en.mob.Spiker = this;
            this4.right++;
        }
        atk.playChargeSfx(null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.left * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.right + 1) * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var value: Bool;
        var arg0Cd: tool.Cooldown = this.cd;
        var value2: Float = 0.06 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(473956352)) {
            value = true;
        } else {
            var frames: Float = Math.ffloor(value2 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(473956352);
            if (get2 == null || !(frames < get2.frames) || !false) {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(473956352, frames);
                        arg0Cd.fastCheck.set(473956352, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            value = false;
        }
        if (!value) {
            var n3: Int = this.right + 1;
            for (tcx in this.left...n3) {
                var levelMap7: LevelMap;
                if (this._level == null) {
                    levelMap7 = null;
                } else {
                    levelMap7 = this._level.map;
                }
                var n10: Int = this.tcy + 1;
                if (levelMap7.hasColl(tcx, n10)) {
                    this._level.fx.mushroomAnnounce((tcx + 0.5) * 24.0, (this.tcy + 1) * 24, r);
                }
            }
        }
    };
        atk.dynOnChargeComplete = () -> {
        var levelMap3: LevelMap;
        var this2: en.mob.Spiker;
        var tcy2: Int;
        var levelMap4: Int;
        var get2: LibGroup;
        var eFrame2: Null<Int>;
        var tcy3: Int;
        this.skewTimer = 0.0;
        this.squash = 1.0;

        for (tcx in this.left...this.right + 1) {
            if (this._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = this._level.map;
            }
            this2 = this;
            tcy2 = this2.tcy;

            if (levelMap3.hasColl(tcx, tcy2 + 1)) {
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
                    var currentGroup: LibGroup;
                    if (eName == null) {
                        currentGroup = assetsGameElements.currentGroup;
                    } else {
                        currentGroup = assetsGameElements.groups.get(eName);
                    }
                    var eFrame: Int = (rpRandom == null ? Std.random : rpRandom)(currentGroup.frames.length);
                    var flag5: Bool;
                    if (Main.ME == null || Main.ME.options.noBlood != false) {
                            var lib = Assets.gameElements;
                            var id = eName + "_noblood";
                            if (id == null || eFrame < 0 || !lib.groups.exists(id)) {
                                flag5 = false;
                            } else {
                                get2 = lib.groups.get(id);
                                flag5 = get2.frames.length > eFrame && get2.frames[eFrame] != null;
                            }
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                        var eFrame2:Null<Int> = eFrame;
                        var rpSmooth:Null<Bool> = null;
                            var rpParent:h2d.Object = null;
                            if (eFrame2 == null) {
                            eFrame2 = 0;
                        }
                        e = new HSprite(Assets.gameElements, eName + "_noblood", eFrame2);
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
                        var eFrame3: Null<Int> = eFrame;
                        var rpSmooth:Null<Bool> = null;
                            var rpParent:h2d.Object = null;
                            if (eFrame3 == null) {
                            eFrame3 = 0;
                        }
                        e = new HSprite(Assets.gameElements, eName, eFrame3);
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
                    var this5: en.mob.Spiker = this;
                    var level2: pr.Level = this5._level;
                    level2.scroller.addChildAt(e, Const.DP_ROOM_FRONT);
                    e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
                    var this6: en.mob.Spiker = this;
                    tcy3 = this6.tcy;
                    var y: Float = (tcy3 + 1) * 24;
                    e.y = y;
                    var rpRot = -1.57 + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    e.rotation = rpRot;
                    var s: Float = 0.5 + Math.random() * 0.5;
                    var scaleX: Float = s * 1.5;
                    e.scaleX = scaleX;
                    e.scaleY = scaleX;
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
            var team: tool.Team = this._team;
            e1 = team.opponentsIterator.reset(team);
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
        @:bypassAccessor this.dir = 1;
        for (e in this.spikes) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                var eE: HSprite;
                eE = e.e;
                eE.scaleX += ((e.s - e.e.scaleX) * 0.15);
                var eE2: HSprite;
                eE2 = e.e;
                eE2.scaleY += ((e.s - e.e.scaleY) * 0.15);
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite;
                    eE3 = e.e;
                    eE3.scaleX += (e.s * 1.5 - e.e.scaleX) * 0.1;
                    var eE4: HSprite;
                    eE4 = e.e;
                    eE4.scaleY += (e.s * 1.5 - e.e.scaleY) * 0.1;
                } else {
                    var eE5: HSprite;
                    eE5 = e.e;
                    eE5.scaleX += ((0.0 - e.e.scaleX) * 0.25);
                    var eE6: HSprite;
                    eE6 = e.e;
                    eE6.scaleY += ((0.0 - e.e.scaleY) * 0.25);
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
                var value: Float;
                value = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            }
            this.skewTimer += super.get_tmod() * (0.1 + 0.3 * r);
            var spr2: HSprite = this.spr;
            var scaleX: Float = 1.0 + (0.1 - 0.05 * r) * Math.sin(this.skewTimer);
            spr2.scaleX = scaleX;
            var spr3: HSprite = this.spr;
            spr3.scaleY = 1.0 / this.spr.scaleX;
        }
        if (this.squash > 0.0) {
            this.skewTimer += super.get_tmod() * 0.5;
            var spr4: HSprite = this.spr;
            var scaleX2: Float = 1.0 + this.squash * 0.5 * Math.sin(this.skewTimer);
            spr4.scaleX = scaleX2;
            var spr5: HSprite = this.spr;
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
}
