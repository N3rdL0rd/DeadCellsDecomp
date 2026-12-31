// This file has been completely decompiled.
package en.loot;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class Heart extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, big: Bool = false): en.loot.Heart {
        var e: en.loot.Heart = new en.loot.Heart(lvl, x, y, big);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [35536, 35645, 38538];

    public var big: Bool = false;
    public var forbiddenFx: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, big: Bool = false) {
        super(lvl, x, y);
        this.big = big;
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("pickLock");
        var cd3: tool.Cooldown = this.cd;
        cd3.setF("pickLock", 0.2 * this.cd.baseFps, false);
        this.pickDist = 1.3;
        this.tailColor = 16749082;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        this.radius = 6.0;
        this.hei = 6.0;
        this.dy = -0.1;
        this.gravity = 0.02;
    }

    public override function initGfx(): Void {
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "RichterHeart", null, null, null, null, null, null);
        var sprScaleY: Float = (this.big ? 1.25 : 0.75);
        this.sprScaleY = sprScaleY;
        this.sprScaleX = sprScaleY;
        super.setDepth(Const.DP_FOREGROUND);
        var spr: h2d.Object = this.spr;
        var hSprite: HSprite = new HSprite(Assets.fx, "forbidden", 0, null);
        if (spr != null) {
            spr.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.forbiddenFx = hSprite;
        var forbiddenFxPivot: SpritePivot = this.forbiddenFx.pivot;
        forbiddenFxPivot.centerFactorX = 0.5;
        forbiddenFxPivot.centerFactorY = 0.5;
        forbiddenFxPivot.usingFactor = true;
        forbiddenFxPivot.isUndefined = false;
        var forbiddenFx: HSprite = this.forbiddenFx;
        forbiddenFx.scaleX = 0.8;
        forbiddenFx.scaleY = 0.8;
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
            this._level.lAudio.playEvent(hxd.Res.sfx.inter.purpleDLC_RichterMode_Heart_Big01, null, null, null);
        } else {
            this._level.lAudio.playEvent(hxd.Res.sfx.inter.purpleDLC_RichterMode_Heart, null, null, null);
        }
    }

    public override function pickUpdate(): Void {
        for (h in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
            var spr: HSprite;
            spr = this.spr;
            var sprX: Float;
            sprX = this.spr.x;
            var radius: Float;
            radius = this.radius;
            var value: Float;
            value = sprX + this.radius;
            var cx: Int = h.cx;
            var cx2: Float;
            cx2 = cx;
            var hXr: Float;
            hXr = h.xr;
            var value2: Float;
            value2 = cx2 + h.xr;
            var hRadius: Float;
            hRadius = h.radius;
            var collideWithHero: Bool;
            collideWithHero = value >= value2 * 24.0 - h.radius && (h.cx + h.xr) * 24.0 + h.radius >= this.spr.x - this.radius && this.spr.y + this.radius >= (h.cy + h.yr) * 24.0 - h.hei * 0.5 - h.hei * 0.5 && this.spr.y - this.radius < (h.cy + h.yr) * 24.0 - h.hei * 0.5 + h.hei * 0.5;
            var hActiveSkillsManager: tool.hero.HeroActiveSkillsManager;
            hActiveSkillsManager = h.activeSkillsManager;
            var rSkillManager: tool.hero.activeSkills.RichterActiveSkillsManager;
            rSkillManager = (cast h.activeSkillsManager : tool.hero.activeSkills.RichterActiveSkillsManager);
            var tr0_var361_2: Bool;
            if (collideWithHero) {
                var flag: Bool;
                var levelMap: level.LevelMap;
                var levelMap2: level.LevelMap;
                var levelMap3: level.LevelMap;
                var levelMap4: level.LevelMap;
                var fastSpot: level.LevelTypes.SpotFlags;
                var levelMap5: level.LevelMap;
                var levelMap6: level.LevelMap;
                var levelMap7: level.LevelMap;
                var fastSpot2: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var levelMap8: level.LevelMap;
                var levelMap9: level.LevelMap;
                var levelMap10: level.LevelMap;
                var fastSpot3: level.LevelTypes.SpotFlags;
                var levelMap11: level.LevelMap;
                var levelMap12: level.LevelMap;
                var levelMap13: level.LevelMap;
                var fastSpot4: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var hasColl: Bool;
                if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var tr0_eCx: Int = h.cx;
                    var tr0_eCy: Int = h.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr0_var361_2 = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var hCx: Int = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                    var hCenterCy: Int = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = cx;
                        var tr0_var29: Int = centerCy;
                        var tr0_var30: Int = hCx;
                        var tr0_var31: Int = hCenterCy;
                        if ((this : Entity)._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = (this : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = (this : Entity)._level.map;
                                }
                                if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                    if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(cx, centerCy + 1)) {
                                            var tr0_rtIndex = centerCy - 1;
                                            tr0_var37 = cx >= 0 && cx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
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
                                levelMap4 = null;
                            } else {
                                levelMap4 = (this : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = cx + centerCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((this : Entity)._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = (this : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(hCx >= 0 && hCx < levelMap5.wid && hCenterCy >= 0 && hCenterCy < levelMap5.hei) || levelMap5.hasColl(hCx, hCenterCy) && levelMap5.collisions[hCx + hCenterCy * levelMap5.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = (this : Entity)._level.map;
                                    }
                                    if (hCx >= 0 && hCx < levelMap6.wid && hCenterCy >= 0 && hCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[hCx + hCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(hCx, hCenterCy + 1)) {
                                                var tr0_rtIndex = hCenterCy - 1;
                                                tr0_var44 = hCx >= 0 && hCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[hCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (this : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = hCx + hCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                            var diff: Int = hCenterCy - centerCy;
                            var diff2: Int = hCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = centerCy;
                                tr0_var29 = cx;
                                tr0_var30 = hCenterCy;
                                tr0_var31 = hCx;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var diff3: Int = tr0_var30 - tr0_var127;
                            var diff4: Int = tr0_var31 - tr0_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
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
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                                if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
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
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = cx;
                        var tr0_var599: Int = centerCy;
                        var tr0_var600: Int = hCx;
                        var tr0_var601: Int = hCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(cx, centerCy) && tr0_var61(hCx, hCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = hCenterCy - centerCy;
                            var diff2: Int = hCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = centerCy;
                                tr0_var599 = cx;
                                tr0_var600 = hCenterCy;
                                tr0_var601 = hCx;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var diff3: Int = tr0_var600 - tr0_var598;
                            var diff4: Int = tr0_var601 - tr0_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, i)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(i, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2 && super.canBePickedUpBy(h)) {
                if (rSkillManager != null && rSkillManager.hearts < tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS) {
                    this.pickUp(h);
                    super.destroy();
                } else {
                    var forbiddenFx: HSprite;
                    forbiddenFx = this.forbiddenFx;
                    this.forbiddenFx.set_visible(true);
                    var flag2: Bool;
                    if (HUD.ME.heartCounter != null) {
                        var cd2 = HUD.ME.cd;
                        var value3 = 2.0 * HUD.ME.cd.baseFps;
                        var flag3: Bool;
                        if (cd2.has("heartHighlight")) {
                            flag3 = true;
                        } else {
                            var trCb: Void -> Void = null;
                            cd2.setF("heartHighlight", value3, true, trCb);
                            flag3 = false;
                        }
                        flag2 = !flag3;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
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
}
