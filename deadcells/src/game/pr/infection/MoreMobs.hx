// This file has been completely decompiled.
package pr.infection;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.data.GetText;
import libs.misc.Bresenham;

class MoreMobs extends pr.InfectionRule {
    public function new(infection: pr.Infection, ruleId: String) {
        super(infection, ruleId);
    }

    public override function checkData(): Void {
        if (this.infos.props.minMobSpawningCD == null || this.infos.props.maxMobSpawningCD == null) {
            throw "Cannot init MoreMobs without the two props \"minMobSpawningCD\" and \"maxMobSpawningCD\" set.";
        }
    }

    public override function init(): Void {
        super.init();
    }

    public override function onActivate(): Void {
        var cd2: Cooldown = this.cd;
        var var24: Float = Math.ffloor(this.generateCDforMoreMobsRule() * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = cd2._getCdObject(734003200);
        if (var8 != null && var24 < var8.frames && false) {
        } else {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    cd2.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    cd2.fastCheck.remove(var8.k);
                }
            } else {
                cd2.fastCheck.set(734003200, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    cd2.cdList.push(new CdInst(734003200, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var40: CdInst;
                    var40 = cd2._getCdObject(734003200);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${734003200}): cooldown ${734003200} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }

    public override function onDeactivate(): Void {
    }

    public override function onActiveUpdate(): Void {
        var var15: Bool;
        if (!this.infection.isLessThanTenPrctMobsLeft && !this.infection.get_isInGracePeriod()) {
            var var8: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = super.get_game().curLevel.map.infos.flagsProps;
            if (null != null) {
                var15 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var15 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var15 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var8 != null) {
                            var15 = infosFlagsProps.metaFlags & 1 << cast(var8, Int) != 0;
                        } else {
                            var15 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var15 = true;
        }
        if (var15 || super.get_game().curLevel.map.infos.group == 1 || super.get_game().hasCinematic() || super.get_game().paused || this.cd.fastCheck.exists(734003200)) {
            return;
        }
        var hero: en.Hero = super.get_game().hero;
        if (hero != null) {
            var mobSpawningPoint: tool.CPoint = this.findMobSpawningSpot(hero);
            if (mobSpawningPoint != null) {
                this.spawnMobAtPos(mobSpawningPoint);
                var cd2: Cooldown;
                cd2 = this.cd;
                var var84: Float;
                var84 = Math.ffloor(this.generateCDforMoreMobsRule() * this.cd.baseFps * 1000.0) / 1000.0;
                var var28: CdInst;
                var28 = cd2._getCdObject(734003200);
                if (var28 != null && var84 < var28.frames && false) {
                } else {
                    if (var84 <= 0.0) {
                        if (var28 != null) {
                            cd2.cdList.remove(var28);
                            var28.frames = 0.0;
                            var28.cb = null;
                            cd2.fastCheck.remove(var28.k);
                        }
                    } else {
                        cd2.fastCheck.set(734003200, true);
                        if (var28 != null) {
                            var28.frames = var84;
                        } else {
                            cd2.cdList.push(new CdInst(734003200, var84));
                        }
                    }
                    if (null != null) {
                        if (var84 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var103: CdInst;
                            var103 = cd2._getCdObject(734003200);
                            if (var103 == null) {
                                throw 'cannot bind onComplete(${734003200}): cooldown ${734003200} isn\'t running';
                            }
                            var103.cb = null;
                        }
                    }
                }
            }
        }
    }

    public function findMobSpawningSpot(hero: en.Hero): tool.CPoint {
        var lMap: LevelMap;
        if (hero._level == null) {
            lMap = null;
        } else {
            lMap = hero._level.map;
        }
        var heroRoom: Room;
        if (hero._level == null) {
            heroRoom = null;
        } else {
            var var6: LevelMap;
            if (hero._level == null) {
                var6 = null;
            } else {
                var6 = hero._level.map;
            }
            heroRoom = var6.getRoomAt(hero.cx, hero.cy);
        }
        var var60: Bool;
        if (lMap != null && heroRoom != null) {
            if (heroRoom.rType != "Combat" && heroRoom.rType != "Corridor") {
                if (heroRoom.hasMarker("BossSpot", null) && super.get_game().curLevel.boss != null) {
                    var curLevelBoss: en.mob.Boss;
                    curLevelBoss = super.get_game().curLevel.boss;
                    var60 = curLevelBoss.life > 0 && !curLevelBoss.destroyed;
                } else {
                    var60 = false;
                }
            } else {
                var60 = true;
            }
        } else {
            var60 = false;
        }
        if (var60) {
            if (heroRoom.hasMarker("BossSpot", null)) {
                var spot: Marker;
                spot = heroRoom.getMarker("CustomSpot", "mobSpawnSpot", false);
                if (spot == null) {
                    return null;
                }
                var cp: tool.CPoint;
                cp = new tool.CPoint(heroRoom.x + spot.cx, heroRoom.y + spot.cy);
                return cp;
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(hero.cx, hero.cy, 20) : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var77 in 0...dhElementsCount) {
                var var103: Bool;
                if (!dh.all[var77].out) {
                    var item2: h2d.col.IPoint;
                    item2 = dh.all[var77].item;
                    var var86: LevelMap;
                    if (hero._level == null) {
                        var86 = null;
                    } else {
                        var86 = hero._level.map;
                    }
                    var var90: Int;
                    var90 = item2.x + item2.y * var86.wid;
                    var var32: Bool;
                    if (var90 >= var86.fastSpots.length) {
                        var32 = false;
                    } else {
                        var var33: SpotFlags;
                        var33 = var86.fastSpots[var90];
                        if (var33 != null) {
                            var var98: Int;
                            if (31 < 11) {
                                var98 = var33.high;
                            } else {
                                var98 = var33.low;
                            }
                            var32 = var98 & 1 << 11 != 0;
                        } else {
                            var32 = false;
                        }
                    }
                    var103 = !var32;
                } else {
                    var103 = false;
                }
                if (var103) {
                    dh.all[var77].out = true;
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var113 in 0...dhElementsCount2) {
                var var152: Bool;
                if (!dh.all[var113].out) {
                    var item3: h2d.col.IPoint;
                    item3 = dh.all[var113].item;
                    var var128: LevelMap;
                    if (hero._level == null) {
                        var128 = null;
                    } else {
                        var128 = hero._level.map;
                    }
                    var var135: Int;
                    var135 = item3.x + item3.y * var128.wid;
                    var var138: Bool;
                    if (var135 >= var128.fastSpots.length) {
                        var138 = false;
                    } else {
                        var var141: SpotFlags;
                        var141 = var128.fastSpots[var135];
                        if (var141 != null) {
                            var var145: Int;
                            if (31 < 26) {
                                var145 = var141.high;
                            } else {
                                var145 = var141.low;
                            }
                            var138 = var145 & 1 << 26 != 0;
                        } else {
                            var138 = false;
                        }
                    }
                    var var150: Bool;
                    var150 = !var138;
                    var152 = !var150;
                } else {
                    var152 = false;
                }
                if (var152) {
                    dh.all[var113].out = true;
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var162 in 0...dhElementsCount3) {
                var var201: Bool;
                if (!dh.all[var162].out) {
                    var item4: h2d.col.IPoint;
                    item4 = dh.all[var162].item;
                    var var177: LevelMap;
                    if (hero._level == null) {
                        var177 = null;
                    } else {
                        var177 = hero._level.map;
                    }
                    var var184: Int;
                    var184 = item4.x + item4.y * var177.wid;
                    var var187: Bool;
                    if (var184 >= var177.fastSpots.length) {
                        var187 = false;
                    } else {
                        var var190: SpotFlags;
                        var190 = var177.fastSpots[var184];
                        if (var190 != null) {
                            var var194: Int;
                            if (31 < 17) {
                                var194 = var190.high;
                            } else {
                                var194 = var190.low;
                            }
                            var187 = var194 & 1 << 17 != 0;
                        } else {
                            var187 = false;
                        }
                    }
                    var var199: Bool;
                    var199 = !var187;
                    var201 = !var199;
                } else {
                    var201 = false;
                }
                if (var201) {
                    dh.all[var162].out = true;
                }
            }
            var dhElementsCount4: Int = dh.elementsCount;
            for (var211 in 0...dhElementsCount4) {
                var var248: Bool;
                if (!dh.all[var211].out) {
                    var item5: h2d.col.IPoint;
                    item5 = dh.all[var211].item;
                    var viewport2: Viewport;
                    viewport2 = hero._level.viewport;
                    var var229: Float;
                    var229 = item5.x * 24 - viewport2.x;
                    var var246: Bool;
                    if ((viewport2.wid >> 1 : Float) >= (var229 < 0.0 ? -var229 : var229)) {
                        var var240: Float;
                        var240 = item5.y * 24 - viewport2.y;
                        var246 = (var240 < 0.0 ? -var240 : var240) <= (viewport2.hei >> 1 : Float);
                    } else {
                        var246 = false;
                    }
                    var248 = !var246;
                } else {
                    var248 = false;
                }
                if (var248) {
                    dh.all[var211].out = true;
                }
            }
            var dhElementsCount5: Int = dh.elementsCount;
            for (var258 in 0...dhElementsCount5) {
                var var282: Bool;
                if (!dh.all[var258].out) {
                    var item6: h2d.col.IPoint;
                    item6 = dh.all[var258].item;
                    var var273: LevelMap;
                    if (hero._level == null) {
                        var273 = null;
                    } else {
                        var273 = hero._level.map;
                    }
                    var roomAt: Room;
                    roomAt = var273.getRoomAt(item6.x, item6.y);
                    var282 = !(roomAt != null && (roomAt.rType == "Combat" || roomAt.rType == "Corridor"));
                } else {
                    var282 = false;
                }
                if (var282) {
                    dh.all[var258].out = true;
                }
            }
            var dhElementsCount6: Int = dh.elementsCount;
            for (var291 in 0...dhElementsCount6) {
                if (!dh.all[var291].out) {
                    var item7: h2d.col.IPoint;
                    item7 = dh.all[var291].item;
                    var var308: Float;
                    var308 = hero.cx + hero.xr;
                    var var316: Float;
                    var316 = hero.cy + hero.yr - 0.020833333333333332 * hero.hei;
                    var var320: Float;
                    var320 = item7.x + 0.5;
                    var var323: Float;
                    var323 = item7.y + 0.5;
                    var var326: tool.DecisionHelper.DecisionElement;
                    var326 = dh.all[var291];
                    var326.score += Math.sqrt((var308 - var320) * (var308 - var320) + (var316 - var323) * (var316 - var323));
                }
            }
            var dhElementsCount7: Int = dh.elementsCount;
            for (var338 in 0...dhElementsCount7) {
                if (!dh.all[var338].out) {
                    var var347: tool.DecisionHelper.DecisionElement;
                    var347 = dh.all[var338];
                    var score2: Float;
                    score2 = var347.score;
                    var item8: h2d.col.IPoint;
                    item8 = dh.all[var338].item;
                    var var370: Bool;
                    if (hero.dx != 0.0) {
                        var heroDx: Float;
                        heroDx = hero.dx;
                        var var363: Float;
                        var363 = item8.x - hero.cx;
                        var370 = (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) == (var363 > 0.0 ? 1 : (var363 < 0.0 ? -1 : 0));
                    } else {
                        var370 = false;
                    }
                    var var384: Bool;
                    if (!var370) {
                        if (hero.dy != 0.0) {
                            var heroDy: Float;
                            heroDy = hero.dy;
                            var var377: Float;
                            var377 = item8.y - hero.cy;
                            var384 = (heroDy > 0.0 ? 1 : (heroDy < 0.0 ? -1 : 0)) == (var377 > 0.0 ? 1 : (var377 < 0.0 ? -1 : 0));
                        } else {
                            var384 = false;
                        }
                    } else {
                        var384 = true;
                    }
                    var var412: Float;
                    if (var384) {
                        var var388: Float;
                        var388 = hero.cx + hero.xr;
                        var var396: Float;
                        var396 = hero.cy + hero.yr - 0.020833333333333332 * hero.hei;
                        var var400: Float;
                        var400 = item8.x + 0.5;
                        var var404: Float;
                        var404 = item8.y + 0.5;
                        var412 = Math.sqrt((var388 - var400) * (var388 - var400) + (var396 - var404) * (var396 - var404));
                    } else {
                        var412 = 0.0;
                    }
                    var347.score = score2 + var412;
                }
            }
            var dhElementsCount8: Int = dh.elementsCount;
            for (var417 in 0...dhElementsCount8) {
                if (!dh.all[var417].out) {
                    dh.all[var417].item;
                    var var433: tool.DecisionHelper.DecisionElement;
                    var433 = dh.all[var417];
                    var433.score += Math.random() * 3.0;
                }
            }
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt != null) {
                return new tool.CPoint(pt.x, pt.y);
            }
        }
        return null;
    }

    public function spawnMobAtPos(pos: tool.CPoint): Void {
        var var52: Bool;
        if (super.get_game().hero != null) {
            var hero2: en.Hero = super.get_game().hero;
            var52 = !(hero2.life > 0 && !hero2.destroyed);
        } else {
            var52 = true;
        }
        if (!var52 && super.get_game().curLevel != null) {
            var mobKind: String = this.infection.mobDeck.pop();
            if (mobKind == null) {
                return;
            }
            var dmgTier: Int = super.get_game().curLevel.map.mobDmgTier;
            var lifeTier: Int = super.get_game().curLevel.map.mobLifeTier;
            var mob: en.Mob = en.Mob.create(mobKind, super.get_game().curLevel, pos.cx, pos.cy, dmgTier, lifeTier);
            var mobCd: tool.Cooldown = mob.cd;
            var var65: Float = Math.ffloor(1.5 * mob.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = mobCd.fastCheck.get(505413632);
            if (get2 != null && var65 < get2.frames && false) {
            } else {
                if (var65 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        mobCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        mobCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var65;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(505413632, var65);
                        mobCd.fastCheck.set(505413632, cdInst);
                        mobCd.cdList.push(cdInst);
                    }
                }
            }
            var mobCd2: tool.Cooldown = mob.cd;
            var var88: Float = Math.ffloor(mob.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = mobCd2.fastCheck.get(262144000);
            if (get3 != null && var88 < get3.frames && false) {
            } else {
                if (var88 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        mobCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        mobCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var88;
                    } else {
                        var cdInst3: tool.Cooldown.CdInst;
                        cdInst3 = new tool.Cooldown.CdInst(262144000, var88);
                        mobCd2.fastCheck.set(262144000, cdInst3);
                        mobCd2.cdList.push(cdInst3);
                    }
                }
            }
            var mobCd3: tool.Cooldown = mob.cd;
            var var117: Float = Math.ffloor(99999.0 * mob.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = mobCd3.fastCheck.get(322961408);
            if (get4 != null && var117 < get4.frames && false) {
            } else {
                if (var117 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        mobCd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        mobCd3.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var117;
                    } else {
                        var cdInst4: tool.Cooldown.CdInst;
                        cdInst4 = new tool.Cooldown.CdInst(322961408, var117);
                        mobCd3.fastCheck.set(322961408, cdInst4);
                        mobCd3.cdList.push(cdInst4);
                    }
                }
            }
            var game: pr.Game = super.get_game();
            mob.setAttackTarget(game.hero);
            var audioTmp1 = mob._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/gpfeedback/malaise_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            super.get_game().curLevel.fx.risingMob((mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0, 0.5, 14305573, 1501552);
            mob.setAffectS(8, 0.5);
            mob.lockAiS(2.0);
            if (Math.random() < 0.5) {
                var var165: String;
                var165 = GetText.inlineL113(Lang.t, "Coucou toi!", null);
                if (mob.life > 0 && !mob.destroyed) {
                    mob.say(var165, null, null, null);
                    if (mob.lastSay != null) {
                        var mobCd4: tool.Cooldown;
                        mobCd4 = mob.cd;
                        var mobCd5: tool.Cooldown;
                        mobCd5 = mob.cd;
                        var get5: tool.Cooldown.CdInst;
                        get5 = mob.cd.fastCheck.get(226492416);
                        var var176: Float;
                        if (get5 == null) {
                            var176 = 0.0;
                        } else {
                            var176 = get5.frames;
                        }
                        var var188: Float;
                        var188 = Math.ffloor(var176 / mob.cd.baseFps * 0.7 * mobCd5.baseFps * 1000.0) / 1000.0;
                        var get6: tool.Cooldown.CdInst;
                        get6 = mobCd4.fastCheck.get(226492416);
                        if (get6 != null && var188 < get6.frames && false) {
                        } else {
                            if (var188 <= 0.0 && get6 != null) {
                                if (get6 != null) {
                                    mobCd4.cdList.remove(get6);
                                    get6.frames = 0.0;
                                    mobCd4.fastCheck.remove(get6.k);
                                }
                            } else {
                                if (get6 != null) {
                                    get6.frames = var188;
                                } else {
                                    var cdInst2: tool.Cooldown.CdInst;
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var188);
                                    mobCd4.fastCheck.set(226492416, cdInst2);
                                    mobCd4.cdList.push(cdInst2);
                                }
                            }
                        }
                        mob.lastSay.hideBg();
                        mob.lastSay.tf.set_textColor(16777215);
                    }
                }
            }
            return;
        }
    }

    public function generateCDforMoreMobsRule(): Float {
        var propsMinMobSpawningCD: Float = cast(this.infos.props.minMobSpawningCD, Float);
        var propsMaxMobSpawningCD: Float = cast(this.infos.props.maxMobSpawningCD, Float);
        return propsMinMobSpawningCD + Math.random() * (propsMaxMobSpawningCD - propsMinMobSpawningCD);
    }
}
