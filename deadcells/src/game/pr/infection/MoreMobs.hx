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
        var cd: Cooldown = this.cd;
        cd._setCd(734003200, this.generateCDforMoreMobsRule() * cd.baseFps, false, null);
}

    public override function onDeactivate(): Void {
    }

    public override function onActiveUpdate(): Void {
        var flag: Bool;
        if (!this.infection.isLessThanTenPrctMobsLeft && !this.infection.get_isInGracePeriod()) {
            var zzShiftGen: Null<Int> = null;
            var zzShiftLoot: Null<Int> = null;
            var zzShiftGameplay: Null<Int> = null;
            var zzShiftMeta: Null<Int> = 0;
            var zzShiftVisual: Null<Int> = null;
            var infosFlagsProps = super.get_game().curLevel.map.infos.flagsProps;
            flag = zzShiftGen != null ? infosFlagsProps.genFlags & 1 << cast(zzShiftGen, Int) != 0 : zzShiftLoot != null ? infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot, Int) != 0 : zzShiftGameplay != null ? infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay, Int) != 0 : zzShiftMeta != null ? infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta, Int) != 0 : zzShiftVisual == null || infosFlagsProps.visualFlags & 1 << cast(zzShiftVisual, Int) != 0;
        } else {
            flag = true;
        }
        if (flag || super.get_game().curLevel.map.infos.group == 1 || super.get_game().hasCinematic() || super.get_game().paused || this.cd.fastCheck.exists(734003200)) {
            return;
        }
        var hero: en.Hero = super.get_game().hero;
        if (hero != null) {
            var mobSpawningPoint: tool.CPoint = this.findMobSpawningSpot(hero);
            if (mobSpawningPoint != null) {
                this.spawnMobAtPos(mobSpawningPoint);
                var cd2: Cooldown;
                cd2 = this.cd;
                cd2._setCd(734003200, this.generateCDforMoreMobsRule() * cd2.baseFps, false, null);
            }
        }
    }

    public function findMobSpawningSpot(hero: en.Hero): tool.CPoint {
        var heroMap: LevelMap = (hero._level == null ? null : hero._level.map);
        var heroRoom: Room;
        if (hero._level == null) {
            heroRoom = null;
        } else {
            heroRoom = ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy);
        }
        var flag: Bool;
        if (heroMap != null && heroRoom != null) {
            if (heroRoom.rType != "Combat" && heroRoom.rType != "Corridor") {
                if (heroRoom.hasMarker("BossSpot", null) && super.get_game().curLevel.boss != null) {
                    var curLevelBoss: en.mob.Boss = super.get_game().curLevel.boss;
                    flag = curLevelBoss.life > 0 && !curLevelBoss.destroyed;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            if (heroRoom.hasMarker("BossSpot", null)) {
                var spot: Marker = heroRoom.getMarker("CustomSpot", "mobSpawnSpot", false);
                if (spot == null) {
                    return null;
                }
                return new tool.CPoint(heroRoom.x + spot.cx, heroRoom.y + spot.cy);
            }
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(hero.cx, hero.cy, 20) : Array<h2d.col.IPoint>));
            dh.keepOnly(function(element1) {
                var levelMap: LevelMap = (hero._level == null ? null : hero._level.map);
                var n: Int = element1.x + element1.y * levelMap.wid;
                var result: Bool;
                if (n >= levelMap.fastSpots.length) {
                    result = false;
                } else {
                    var fastSpot: SpotFlags = levelMap.fastSpots[n];
                    var spotK: Int = 11;
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { result = true; } else { result = false; }
                }
                return result;
            });
            dh.keepOnly(function(element2) {
                var levelMap2: LevelMap = (hero._level == null ? null : hero._level.map);
                var n2: Int = element2.x + element2.y * levelMap2.wid;
                var flag2: Bool;
                if (n2 >= levelMap2.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap2.fastSpots[n2];
                    var spotK2: Int = 26;
                    if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag2 = true; } else { flag2 = false; }
                }
                return (!flag2);
            });
            dh.keepOnly(function(element3) {
                var levelMap3: LevelMap = (hero._level == null ? null : hero._level.map);
                var n3: Int = element3.x + element3.y * levelMap3.wid;
                var flag3: Bool;
                if (n3 >= levelMap3.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot3: SpotFlags = levelMap3.fastSpots[n3];
                    var spotK3: Int = 17;
                    if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag3 = true; } else { flag3 = false; }
                }
                return (!flag3);
            });
            dh.keepOnly(function(element4) {
                var viewport: Viewport = hero._level.viewport;
                var value: Float = element4.x * 24 - viewport.x;
                var result2: Bool;
                if ((value < 0.0 ? -value : value) <= (viewport.wid >> 1 : Float)) {
                    var value2: Float = element4.y * 24 - viewport.y;
                    result2 = (value2 < 0.0 ? -value2 : value2) <= (viewport.hei >> 1 : Float);
                } else {
                    result2 = false;
                }
                return result2;
            });
            dh.keepOnly(function(element5) {
                var roomAt: Room = ((hero._level == null ? null : hero._level.map)).getRoomAt(element5.x, element5.y);
                return roomAt != null && (roomAt.rType == "Combat" || roomAt.rType == "Corridor");
            });
            dh.score(function(element6) {
                var value3: Float = hero.cx + hero.xr;
                var value4: Float = hero.cy + hero.yr - 0.020833333333333332 * hero.hei;
                var value5: Float = element6.x + 0.5;
                var value6: Float = element6.y + 0.5;
                return Math.sqrt((value3 - value5) * (value3 - value5) + (value4 - value6) * (value4 - value6));
            });
            dh.score(function(element7) {
                var flag4: Bool;
                if (hero.dx != 0.0) {
                    var heroDx: Float = hero.dx;
                    var value7: Float = element7.x - hero.cx;
                    flag4 = (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) == (value7 > 0.0 ? 1 : (value7 < 0.0 ? -1 : 0));
                } else {
                    flag4 = false;
                }
                var flag5: Bool;
                if (!flag4) {
                    if (hero.dy != 0.0) {
                        var heroDy: Float = hero.dy;
                        var value8: Float = element7.y - hero.cy;
                        flag5 = (heroDy > 0.0 ? 1 : (heroDy < 0.0 ? -1 : 0)) == (value8 > 0.0 ? 1 : (value8 < 0.0 ? -1 : 0));
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                var result3: Float;
                if (flag5) {
                    var value9: Float = hero.cx + hero.xr;
                    var value10: Float = hero.cy + hero.yr - 0.020833333333333332 * hero.hei;
                    var value11: Float = element7.x + 0.5;
                    var value12: Float = element7.y + 0.5;
                    result3 = Math.sqrt((value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12));
                } else {
                    result3 = 0.0;
                }
                return result3;
            });
            dh.score(function(element8) {
                element8;
                return Math.random() * 3.0;
            });
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt != null) {
                return new tool.CPoint(pt.x, pt.y);
            }
        }
        return null;
    }

    public function spawnMobAtPos(pos: tool.CPoint): Void {
        var flag: Bool;
        if (super.get_game().hero != null) {
            var hero: en.Hero = super.get_game().hero;
            flag = !(hero.life > 0 && !hero.destroyed);
        } else {
            flag = true;
        }
        if (!flag && super.get_game().curLevel != null) {
            var mobKind: String = this.infection.mobDeck.pop();
            if (mobKind == null) {
                return;
            }
            var dmgTier: Int = super.get_game().curLevel.map.mobDmgTier;
            var lifeTier: Int = super.get_game().curLevel.map.mobLifeTier;
            var mob: en.Mob = en.Mob.create(mobKind, super.get_game().curLevel, pos.cx, pos.cy, dmgTier, lifeTier);
            var mobCd: tool.Cooldown = mob.cd;
            mobCd._setF(505413632, 1.5 * mob.cd.baseFps, false);
            var mobCd2: tool.Cooldown = mob.cd;
            mobCd2._setF(262144000, mob.cd.baseFps, false);
            var mobCd3: tool.Cooldown = mob.cd;
            mobCd3._setF(322961408, 99999.0 * mob.cd.baseFps, false);
            var game: pr.Game = super.get_game();
            mob.setAttackTarget(game.hero);
            var audioTmp = mob._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/gpfeedback/malaise_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            super.get_game().curLevel.fx.risingMob((mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0, 0.5, 14305573, 1501552);
            mob.setAffectS(8, 0.5);
            mob.lockAiS(2.0);
            if (Math.random() < 0.5) {
                var inlineL113: String;
                inlineL113 = GetText.inlineL113(Lang.t, "Coucou toi!", null);
                if (mob.life > 0 && !mob.destroyed) {
                    mob.say(inlineL113, null, null, null);
                    if (mob.lastSay != null) {
                        var mobCd4: tool.Cooldown;
                        mobCd4 = mob.cd;
                        var mobCd5: tool.Cooldown;
                        mobCd5 = mob.cd;
                        var get5: tool.Cooldown.ToolCdInst;
                        get5 = mob.cd.fastCheck.get(226492416);
                        var frames: Float = (get5 == null ? 0.0 : get5.frames);
                        var value: Float;
                        mobCd4._setF(226492416, frames / mob.cd.baseFps * 0.7 * mobCd5.baseFps, false);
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
