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
        var var15: Bool;
        if (!this.infection.isLessThanTenPrctMobsLeft && !this.infection.get_isInGracePeriod()) {
            var zzShiftGen0: Null<Int> = null;
            var zzShiftLoot0: Null<Int> = null;
            var zzShiftGameplay0: Null<Int> = null;
            var zzShiftMeta0: Null<Int> = 0;
            var zzShiftVisual0: Null<Int> = null;
            var infosFlagsProps = super.get_game().curLevel.map.infos.flagsProps;
            var15 = zzShiftGen0 != null ? infosFlagsProps.genFlags & 1 << cast(zzShiftGen0, Int) != 0 : zzShiftLoot0 != null ? infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot0, Int) != 0 : zzShiftGameplay0 != null ? infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay0, Int) != 0 : zzShiftMeta0 != null ? infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta0, Int) != 0 : zzShiftVisual0 == null || infosFlagsProps.visualFlags & 1 << cast(zzShiftVisual0, Int) != 0;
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
        var var60: Bool;
        if (heroMap != null && heroRoom != null) {
            if (heroRoom.rType != "Combat" && heroRoom.rType != "Corridor") {
                if (heroRoom.hasMarker("BossSpot", null) && super.get_game().curLevel.boss != null) {
                    var curLevelBoss: en.mob.Boss = super.get_game().curLevel.boss;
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
                var spot: Marker = heroRoom.getMarker("CustomSpot", "mobSpawnSpot", false);
                if (spot == null) {
                    return null;
                }
                return new tool.CPoint(heroRoom.x + spot.cx, heroRoom.y + spot.cy);
            }
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(hero.cx, hero.cy, 20) : Array<h2d.col.IPoint>));
            dh.keepOnly(function(element1) {
                var var86: LevelMap = (hero._level == null ? null : hero._level.map);
                var var90: Int = element1.x + element1.y * var86.wid;
                var var32: Bool;
                if (var90 >= var86.fastSpots.length) {
                    var32 = false;
                } else {
                    var var33: SpotFlags = var86.fastSpots[var90];
                    var spotK: Int = 11;
                    if (var33 != null && (spotK > 31 ? var33.high : var33.low) & 1 << spotK != 0) { var32 = true; } else { var32 = false; }
                }
                return var32;
            });
            dh.keepOnly(function(element2) {
                var var128: LevelMap = (hero._level == null ? null : hero._level.map);
                var var135: Int = element2.x + element2.y * var128.wid;
                var var138: Bool;
                if (var135 >= var128.fastSpots.length) {
                    var138 = false;
                } else {
                    var var141: SpotFlags = var128.fastSpots[var135];
                    var spotK2: Int = 26;
                    if (var141 != null && (spotK2 > 31 ? var141.high : var141.low) & 1 << spotK2 != 0) { var138 = true; } else { var138 = false; }
                }
                return (!var138);
            });
            dh.keepOnly(function(element3) {
                var var177: LevelMap = (hero._level == null ? null : hero._level.map);
                var var184: Int = element3.x + element3.y * var177.wid;
                var var187: Bool;
                if (var184 >= var177.fastSpots.length) {
                    var187 = false;
                } else {
                    var var190: SpotFlags = var177.fastSpots[var184];
                    var spotK3: Int = 17;
                    if (var190 != null && (spotK3 > 31 ? var190.high : var190.low) & 1 << spotK3 != 0) { var187 = true; } else { var187 = false; }
                }
                return (!var187);
            });
            dh.keepOnly(function(element4) {
                var viewport2: Viewport = hero._level.viewport;
                var var229: Float = element4.x * 24 - viewport2.x;
                var var246: Bool;
                if ((var229 < 0.0 ? -var229 : var229) <= (viewport2.wid >> 1 : Float)) {
                    var var240: Float = element4.y * 24 - viewport2.y;
                    var246 = (var240 < 0.0 ? -var240 : var240) <= (viewport2.hei >> 1 : Float);
                } else {
                    var246 = false;
                }
                return var246;
            });
            dh.keepOnly(function(element5) {
                var roomAt: Room = ((hero._level == null ? null : hero._level.map)).getRoomAt(element5.x, element5.y);
                return roomAt != null && (roomAt.rType == "Combat" || roomAt.rType == "Corridor");
            });
            dh.score(function(element6) {
                var var308: Float = hero.cx + hero.xr;
                var var316: Float = hero.cy + hero.yr - 0.020833333333333332 * hero.hei;
                var var320: Float = element6.x + 0.5;
                var var323: Float = element6.y + 0.5;
                return Math.sqrt((var308 - var320) * (var308 - var320) + (var316 - var323) * (var316 - var323));
            });
            dh.score(function(element7) {
                var var370: Bool;
                if (hero.dx != 0.0) {
                    var heroDx: Float = hero.dx;
                    var var363: Float = element7.x - hero.cx;
                    var370 = (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) == (var363 > 0.0 ? 1 : (var363 < 0.0 ? -1 : 0));
                } else {
                    var370 = false;
                }
                var var384: Bool;
                if (!var370) {
                    if (hero.dy != 0.0) {
                        var heroDy: Float = hero.dy;
                        var var377: Float = element7.y - hero.cy;
                        var384 = (heroDy > 0.0 ? 1 : (heroDy < 0.0 ? -1 : 0)) == (var377 > 0.0 ? 1 : (var377 < 0.0 ? -1 : 0));
                    } else {
                        var384 = false;
                    }
                } else {
                    var384 = true;
                }
                var var412: Float;
                if (var384) {
                    var var388: Float = hero.cx + hero.xr;
                    var var396: Float = hero.cy + hero.yr - 0.020833333333333332 * hero.hei;
                    var var400: Float = element7.x + 0.5;
                    var var404: Float = element7.y + 0.5;
                    var412 = Math.sqrt((var388 - var400) * (var388 - var400) + (var396 - var404) * (var396 - var404));
                } else {
                    var412 = 0.0;
                }
                return var412;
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
            mobCd._setF(505413632, 1.5 * mob.cd.baseFps, false);
            var mobCd2: tool.Cooldown = mob.cd;
            mobCd2._setF(262144000, mob.cd.baseFps, false);
            var mobCd3: tool.Cooldown = mob.cd;
            mobCd3._setF(322961408, 99999.0 * mob.cd.baseFps, false);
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
                        var get5: tool.Cooldown.ToolCdInst;
                        get5 = mob.cd.fastCheck.get(226492416);
                        var var176: Float = (get5 == null ? 0.0 : get5.frames);
                        var var188: Float;
                        mobCd4._setF(226492416, var176 / mob.cd.baseFps * 0.7 * mobCd5.baseFps, false);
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
