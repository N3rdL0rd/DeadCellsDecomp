// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.hud.HeartCounter;

class Heart extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, big: Bool = false): en.loot.Heart {
        var e: en.loot.Heart = new en.loot.Heart(lvl, x, y, big);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [35536, 35645, 38538];

    public var big: Bool;
    public var forbiddenFx: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, big: Bool = false) {
        this.big = false;
        super(lvl, x, y);
        this.big = big;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(371195904);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(371195904, 0.2 * this.cd.baseFps, false);
        this.pickDist = 1.3;
        this.tailColor = 16749082;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        this.radius = 6.0;
        this.hei = 6.0;
        this.dy = -0.1;
        this.gravity = 0.02;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.Heart);

    public override function initGfx(): Void {
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "RichterHeart", null, null, null, null, null, null);
        var var11: Float = (this.big ? 1.25 : 0.75);
        this.sprScaleY = var11;
        this.sprScaleX = var11;
        super.setDepth(Const.DP_FOREGROUND);
        var spr2: h2d.Object<Dynamic> = this.spr;
        var hSprite: HSprite = new HSprite(Assets.fx, "forbidden", 0, null);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.forbiddenFx = hSprite;
        var forbiddenFxPivot: SpritePivot = this.forbiddenFx.pivot;
        forbiddenFxPivot.centerFactorX = 0.5;
        forbiddenFxPivot.centerFactorY = 0.5;
        forbiddenFxPivot.usingFactor = true;
        forbiddenFxPivot.isUndefined = false;
        var forbiddenFx2: HSprite = this.forbiddenFx;
        forbiddenFx2.posChanged = true;
        forbiddenFx2.scaleX = 0.8;
        forbiddenFx2.posChanged = true;
        forbiddenFx2.scaleY = 0.8;
        this.forbiddenFx.alpha = 0.8;
        this.forbiddenFx.set_visible(false);
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        this.pickUpFeedBack();
        h.onPickupLoot(this);
    }

    public override function pickUpFeedBack(isHero: Bool = true): Void {
        if (this.big) {
            var audioRecv1 = this._level.lAudio;
            var loader1: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv1.playEvent((cast loader1.loadCache("sfx/inter/purpleDLC_RichterMode_Heart_Big01.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        } else {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/inter/purpleDLC_RichterMode_Heart.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public override function pickUpdate(): Void {
        for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            var spr2: HSprite;
            spr2 = this.spr;
            var sprX: Float;
            sprX = this.spr.x;
            var radius2: Float;
            radius2 = this.radius;
            var var85: Float;
            var85 = sprX + this.radius;
            var var6: Int = h.cx;
            var var86: Float;
            var86 = var6;
            var hXr: Float;
            hXr = h.xr;
            var var87: Float;
            var87 = var86 + h.xr;
            var hRadius: Float;
            hRadius = h.radius;
            var collideWithHero: Bool;
            collideWithHero = var85 >= var87 * 24.0 - h.radius && (h.cx + h.xr) * 24.0 + h.radius >= this.spr.x - this.radius && this.spr.y + this.radius >= (h.cy + h.yr) * 24.0 - h.hei * 0.5 - h.hei * 0.5 && this.spr.y - this.radius < (h.cy + h.yr) * 24.0 - h.hei * 0.5 + h.hei * 0.5;
            var hActiveSkillsManager: tool.hero.HeroActiveSkillsManager;
            hActiveSkillsManager = h.activeSkillsManager;
            var rSkillManager: tool.hero.activeSkills.RichterActiveSkillsManager;
            rSkillManager = (cast h.activeSkillsManager : tool.hero.activeSkills.RichterActiveSkillsManager);
            var var159: Bool;
            if (collideWithHero) {
                var var27: Bool;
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
                if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = h.cx;
                    var tr0_eCy: Int = h.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    var159 = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if ((this : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (this : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (this : Entity)._level.map;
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
                            if ((this : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (this : Entity)._level.map;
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
                            if ((this : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (this : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (this : Entity)._level.map;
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
                                if ((this : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (this : Entity)._level.map;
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
                            var159 = false;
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
                            var159 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var159 = false;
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
                            var159 = tr0_var626;
                        }
                    }
                }
            } else {
                var159 = false;
            }
            if (var159 && super.canBePickedUpBy(h)) {
                if (rSkillManager != null && rSkillManager.hearts < tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS) {
                    this.pickUp(h);
                    super.destroy();
                } else {
                    var forbiddenFx2: HSprite;
                    forbiddenFx2 = this.forbiddenFx;
                    this.forbiddenFx.set_visible(true);
                    var var769: Bool;
                    if (HUD.ME.heartCounter != null) {
                        var cd2 = HUD.ME.cd;
                        var var734 = 2.0 * HUD.ME.cd.baseFps;
                        var var737: Bool;
                        if (cd2.fastCheck.exists(121634816)) {
                            var737 = true;
                        } else {
                            var trCb: Void -> Void = null;
                            cd2._setCd(121634816, var734, false, trCb);
                            var737 = false;
                        }
                        var769 = !var737;
                    } else {
                        var769 = false;
                    }
                    if (var769) {
                        HUD.ME.heartCounter.highlight(16711680, 0.5);
                    }
                }
                break;
            }
            this.forbiddenFx.set_visible(false);
        }
    }

    public override function startMagnet(e: Entity): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.Heart.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.Heart.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.big = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
