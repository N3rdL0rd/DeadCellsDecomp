// This file has been completely decompiled.
package en.inter;

import cine.Teleportation;
import level.GameplayMod;
import level.LevelDisp;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import ui.LightTip;
import cine.TeleportationRoR;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import ui.Tooltip;

class Teleport extends en.Interactive {
    public static var __eclids: Array<Int> = [1386, 47977, 38538];

    @:s public var opened: Bool;
    @:s public var revealed: Bool;
    @:s public var broken: Bool;
    public var pentagram: HSpriteBE;
    public var runes: Array<HSpriteBE>;
    public var tLight: tool.EntityLight;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        super(lvl, cx, cy);
        this.radius = 56.400000000000006;
        this.hei = 112.80000000000001;
        super.setAffectS(31, 99999.0);
        this.opened = false;
        this.broken = false;
        this.colLayer = 16;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var t: h2d.Tile = Assets.common.getTile("teleportAltar");
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(t.height);
        this._level.lDisp.groupGameplayProps.add(Std.int((this.cx + this.xr) * 24.0), Std.int((this.cy + this.yr) * 24.0), t);
        this._level.lDisp.groupGameplayProps.invalidate();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        this.tLight = super.createConfLight("TeleportClosed");
        this.tLight.l.visibilityGroup = 1;
        this.tLight.globalAlpha = 0.0;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var hasFlag: Bool;
        if (null != null) {
            hasFlag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                hasFlag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        hasFlag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var perma: Null<Bool> = true;
            if (perma == null) {
                perma = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx - 3, this.cy, cast 6, perma)).init();
        }
        if (this.opened && !this.broken) {
            this.initOpenedGfx(false);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.pentagram != null) {
            this.pentagram.visible = this.opened && !this.broken && !this.isOutOfGame && this.visible;
        }
        if (this.runes != null) {
            for (s in this.runes) {
                s.visible = !this.isOutOfGame && this.visible;
            }
        }
    }

    public function initOpenedGfx(animated: Bool): Void {
        var ldisp: LevelDisp = this._level.lDisp;
        var assetsFx: SpriteLib = Assets.fx;
        var ldispSbAddProps: HSpriteBatch = ldisp.sbAddProps;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        if (ldispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            ldispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(ldispSbAddProps, assetsFx, "teleportPentagram", n);
        var pivot: SpritePivot = hSpriteBE.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        hSpriteBE.updateTile();
        this.pentagram = hSpriteBE;
        this.pentagram.x = (this.cx + this.xr) * 24.0;
        this.pentagram.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.pentagram.visible = !animated;
        this.runes = ([] : Array<HSpriteBE>);
        if (!this.broken) {
            var p: Array<Int> = [0, -50, -51, 7, 51, 6, 0, 48, 37, -34, -37, -34];
            for (i in 0...6) {
                var t: String;
                t = "teleportRune" + String.fromCharCode(65 + i);
                var assetsFx2: SpriteLib;
                assetsFx2 = Assets.fx;
                var ldispSbAddProps2: HSpriteBatch;
                ldispSbAddProps2 = ldisp.sbAddProps;
                var n2: Null<Int>;
                n2 = 0;
                var centerFactorX2: Null<Float>;
                centerFactorX2 = 0.5;
                var centerFactorY2: Null<Float>;
                centerFactorY2 = 0.5;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                if (n2 == null) {
                    n2 = 0;
                }
                var tile: h2d.Tile;
                tile = ldispSbAddProps2.tile;
                if (ldispSbAddProps2.tile.isDisposed() && assetsFx2.pages.length == 1) {
                    ldispSbAddProps2.tile.setTexture(assetsFx2.pages[0].innerTex);
                }
                var r: HSpriteBE;
                r = new HSpriteBE(ldispSbAddProps2, assetsFx2, t, n2);
                var rPivot: SpritePivot;
                rPivot = r.pivot;
                rPivot.centerFactorX = cast(centerFactorX2, Float);
                rPivot.centerFactorY = cast(centerFactorY2, Float);
                rPivot.usingFactor = true;
                rPivot.isUndefined = false;
                r.updateTile();
                r.x = (this.cx + this.xr) * 24.0 + p[i << 1];
                r.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + p[(i << 1) + 1];
                this.runes.push(r);
            }
        }
        this.tLight.setConf("TeleportOpened");
        this.tLight.globalAlpha = 0.1;
    }

    public override function minimapTracking(): Void {
        var flag: Bool;
        var n: Int;
        super.minimapTracking();
        var levelMap: LevelMap = this._level.map;
        var cellIdx: Int = this.cx + this.cy * levelMap.wid;
        if (cellIdx >= levelMap.fastSpots.length) {
            flag = false;
        } else {
            var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
            var spotK: Int = 24;
            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
        }
        if (flag) {
            return;
        }
        if (this.opened) {
            HUD.ME.minimap.track(this, 2031612, "minimapTeleporter", null, null, null, null, null);
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.opened) {
            var level2: pr.Level = this._level;
            level2.nbTeleportOpened--;
        }
        if (this.pentagram != null) {
            this.pentagram.remove();
        }
        this.pentagram = null;
        if (this.runes != null) {
            for (r in this.runes) {
                r.remove();
            }
        }
        this.runes = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
		var flag: Bool;
		if (super.canBeActivated(by)) {
			if (by._level != null) {
				var levelMap: LevelMap;
				if (by._level == null) {
					levelMap = null;
				} else {
					levelMap = by._level.map;
				}
				if (levelMap != null) {
					var levelMap2: LevelMap;
					if (by._level == null) {
						levelMap2 = null;
					} else {
						levelMap2 = by._level.map;
					}
					var byCx: Int;
					byCx = by.cx;
					var belowByCy: Int;
					belowByCy = by.cy + 1;
					var levelMap3: LevelMap;
					var cx: Int;
					var cy: Int;
					if (levelMap2.hasColl(byCx, belowByCy) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
						flag = true;
					} else if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
						if (by._level == null) {
							levelMap3 = null;
						} else {
							levelMap3 = by._level.map;
						}
						cx = by.cx;
						cy = by.cy;
						flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
					} else {
						flag = false;
					}
				} else {
					flag = false;
				}
			} else {
				flag = false;
			}
		} else {
			flag = false;
		}
		if (flag) {
			return !by.cd.has("teleporting");
		}
		return false;
	}

    public override function onTouch(e: Entity): Void {
        if (!Std.is(e, en.Hero)) {
            return;
        }
        var flag: Bool;
        if (!this.opened) {
            var cellToRoom2: Int;
            if (this._level == null) {
                cellToRoom2 = -1;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                cellToRoom2 = cellToRoom;
            }
            var cellToRoom: Int;
            if (e._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap2.wid && eCy >= 0 && eCy < levelMap2.hei ? levelMap2.cellToRoom[eCx + eCy * levelMap2.wid] : -1);
                cellToRoom = cellToRoom2;
            }
            flag = cellToRoom2 == cellToRoom;
        } else {
            flag = false;
        }
        if (flag) {
            this.open();
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var targets: Array<Entity>;
        var teleports: Array<en.inter.Teleport>;
        if (this._level.nbTeleportOpened >= 2 && !this.broken) {
            targets = ([] : Array<Entity>);
            teleports = (cast this._level.entitiesByClass.get(1386));
        } else {
            this._level.fx.refusal(this.pentagram.x, this.pentagram.y, null);
            var e: Tooltip = super.createLargeTip(cast 20);
            e.title(Lang.t.get("Pas d'autre téléporteur disponible",null));
            e.text(Lang.t.get("Aucune destination disponible.",null), 16731983, null);
            return;
        }
        for (t in teleports) {
            if (t.opened && !t.broken && t != this) {
                targets.push(t);
            }
        }
        for (t in (cast this._level.entitiesByClass.get(20446) : Array<en.inter.exit.BgDoor>)) {
            if (t.shouldServeAsTp) {
                targets.push(t);
            }
        }
        HUD.ME.fullscreenMap(true, false);
        var bind: ((Entity) -> Void) = this.startTeleport.bind(by);
        HUD.ME.minimap.chooseTarget(this, targets, bind);
    }

    public function startTeleport(hero: en.Hero, to: Entity): Void {
        if (to != null) {
            if (hero.hasSkin(null, "RiskOfRain")) {
                new TeleportationRoR(hero, this, to);
            } else {
                new Teleportation(hero, this, to);
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.broken) {
            var e: Tooltip = super.createLargeTip(null);
            e.title(Lang.t.get("Téléporteur cassé",null));
        } else {
            if (this._level.nbTeleportOpened >= 2) {
                var e: LightTip;
                e = super.createLightTip(null);
                e.addActivate(Lang.t.get("Se téléporter",null), null, null);
            }
        }
    }

    public function open(): Void {
        if (this.opened || this.broken) {
            return;
        }
        var level2: pr.Level = this._level;
        level2.nbTeleportOpened++;
        this.opened = true;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("opening", 200.0 / (1000.0 / this.cd.baseFps), false);
        this.initOpenedGfx(true);
        this.minimapTracking();
        this._level.fx.teleporterOpen(this, 16749312);
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.portal_full, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.opened) {
            for (e in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var flag: Bool;
                if (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei) {
                    var wid2: Int;
                    flag = levelMap.collisions[eCx + eCy * levelMap.wid] & 1 != 0;
                } else {
                    flag = true;
                }
                var flag2: Bool;
                if (!flag) {
                    var dist: Float;
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var ratio: Float = 0.020833333333333332;
                            var dx: Float;
                            dx = (this.cx + this.xr) - (e.cx + e.xr);
                            var centerY: Float = (this.cy + this.yr) - ratio * this.hei - ((e.cy + e.yr) - ratio * e.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    var flag3: Bool;
                    if (dist <= 11.0) {
                        var hasColl: Bool;
                        var rtFlag:Bool = false;
                        var rtLimit:Null<Int> = null;
                        var rtOwner:Entity = this;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            var levelMap2: LevelMap;
                            levelMap2 = (this._level == null ? null : this._level.map);
                            var cx2: Int;
                            cx2 = e.cx;
                            var cy2: Int;
                            cy2 = e.cy;
                            hasColl = levelMap2.hasColl(cx2, cy2);
                        } else {
                            hasColl = false;
                        }
                        if (hasColl) {
                            flag3 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var cx: Int;
                            cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var centerCy: Int;
                            centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var eCx: Int;
                            eCx = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var eCenterCy: Int;
                            eCenterCy = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (rtLimit != null) {
                                var n5: Int;
                                n5 = cx;
                                var n6: Int;
                                n6 = centerCy;
                                var n7: Int;
                                n7 = eCx;
                                var n8: Int;
                                n8 = eCenterCy;
                                var levelMap3: LevelMap;
                                levelMap3 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var levelMap4: LevelMap;
                                var flag4: Bool;
                                if (!(cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) || levelMap3.hasColl(cx, centerCy) && levelMap3.collisions[cx + centerCy * levelMap3.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        levelMap4 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                        if (cx >= 0 && cx < levelMap4.wid && centerCy >= 0 && centerCy < levelMap4.hei) {
                                            if (levelMap4.collisions[cx + centerCy * levelMap4.wid] & 8 != 0) {
                                                if (levelMap4.hasColl(cx, centerCy + 1)) {
                                                    var rtIndex = centerCy - 1;
                                                    flag4 = cx >= 0 && cx < levelMap4.wid && rtIndex >= 0 && rtIndex < levelMap4.hei && levelMap4.collisions[cx + (rtIndex) * levelMap4.wid] & 512 != 0;
                                                } else {
                                                    flag4 = true;
                                                }
                                            } else {
                                                flag4 = false;
                                            }
                                        } else {
                                            flag4 = false;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = true;
                                }
                                var flag5: Bool;
                                if (!flag4) {
                                    var levelMap5: LevelMap;
                                    levelMap5 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var rtLimit2: Int;
                                    rtLimit2 = cast(rtLimit, Int);
                                    var cellIdx: Int;
                                    cellIdx = cx + centerCy * levelMap5.wid;
                                    if (cellIdx >= levelMap5.fastSpots.length) {
                                        flag5 = false;
                                    } else {
                                        var fastSpot: SpotFlags;
                                        fastSpot = levelMap5.fastSpots[cellIdx];
                                        if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                                    }
                                } else {
                                    flag5 = true;
                                }
                                var flag6: Bool;
                                if (flag5) {
                                    var levelMap6: LevelMap;
                                    levelMap6 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var levelMap7: LevelMap;
                                    var flag7: Bool;
                                    if (!(eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) || levelMap6.hasColl(eCx, eCenterCy) && levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            levelMap7 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                            if (eCx >= 0 && eCx < levelMap7.wid && eCenterCy >= 0 && eCenterCy < levelMap7.hei) {
                                                if (levelMap7.collisions[eCx + eCenterCy * levelMap7.wid] & 8 != 0) {
                                                    if (levelMap7.hasColl(eCx, eCenterCy + 1)) {
                                                        var rtIndex = eCenterCy - 1;
                                                        flag7 = eCx >= 0 && eCx < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[eCx + (rtIndex) * levelMap7.wid] & 512 != 0;
                                                    } else {
                                                        flag7 = true;
                                                    }
                                                } else {
                                                    flag7 = false;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                    var flag8: Bool;
                                    if (!flag7) {
                                        var levelMap8: LevelMap;
                                        levelMap8 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                        var rtLimit3: Int;
                                        rtLimit3 = cast(rtLimit, Int);
                                        var cellIdx: Int;
                                        cellIdx = eCx + eCenterCy * levelMap8.wid;
                                        if (cellIdx >= levelMap8.fastSpots.length) {
                                            flag8 = false;
                                        } else {
                                            var fastSpot2: SpotFlags;
                                            fastSpot2 = levelMap8.fastSpots[cellIdx];
                                            if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag8 = true; } else { flag8 = false; }
                                        }
                                    } else {
                                        flag8 = true;
                                    }
                                    flag6 = !flag8;
                                } else {
                                    flag6 = true;
                                }
                                if (flag6) {
                                    flag3 = false;
                                } else {
                                    var diff: Int;
                                    diff = eCenterCy - centerCy;
                                    var diff2: Int;
                                    diff2 = eCx - cx;
                                    var absDiff: Int;
                                    absDiff = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int;
                                    absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                                    var flag9: Bool;
                                    flag9 = absDiff > absDiff2;
                                    if (flag9) {
                                        n5 = centerCy;
                                        n6 = cx;
                                        n7 = eCenterCy;
                                        n8 = eCx;
                                    }
                                    if (n7 < n5) {
                                        var n15: Int;
                                        n15 = n5;
                                        n5 = n7;
                                        n7 = n15;
                                        var n16: Int;
                                        n16 = n6;
                                        n6 = n8;
                                        n8 = n16;
                                    }
                                    var diff3: Int;
                                    diff3 = n7 - n5;
                                    var diff4: Int;
                                    diff4 = n8 - n6;
                                    var absDiff4: Int;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    absDiff4 = Math.floor(absDiff3);
                                    var n21: Int;
                                    n21 = Math.floor(diff3 / 2.0);
                                    var n22: Int;
                                    n22 = n6;
                                    var n23: Int;
                                    n23 = (n6 < n8 ? 1 : -1);
                                    var flag10: Bool;
                                    flag10 = true;
                                    if (flag9) {
                                        for (i in n5...n7 + 1) {
                                            var levelMap9: LevelMap;
                                            levelMap9 = (rtOwner._level == null ? null : rtOwner._level.map);
                                            var levelMap10: LevelMap;
                                            var flag11: Bool;
                                            if (!(n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n22 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n22 + i * levelMap9.wid] & 4 == 0) {
                                                if (rtFlag) {
                                                    levelMap10 = (rtOwner._level == null ? null : rtOwner._level.map);
                                                    if (n22 >= 0 && n22 < levelMap10.wid && i >= 0 && i < levelMap10.hei) {
                                                        if (levelMap10.collisions[n22 + i * levelMap10.wid] & 8 != 0) {
                                                            if (levelMap10.hasColl(n22, i + 1)) {
                                                                var rtIndex = i - 1;
                                                                flag11 = n22 >= 0 && n22 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n22 + (rtIndex) * levelMap10.wid] & 512 != 0;
                                                            } else {
                                                                flag11 = true;
                                                            }
                                                        } else {
                                                            flag11 = false;
                                                        }
                                                    } else {
                                                        flag11 = false;
                                                    }
                                                } else {
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = true;
                                            }
                                            var flag12: Bool;
                                            if (!flag11) {
                                                var levelMap11: LevelMap;
                                                levelMap11 = (rtOwner._level == null ? null : rtOwner._level.map);
                                                var rtLimit4: Int;
                                                rtLimit4 = cast(rtLimit, Int);
                                                var wid4: Int;
                                                var cellIdx: Int;
                                                cellIdx = n22 + i * levelMap11.wid;
                                                if (cellIdx >= levelMap11.fastSpots.length) {
                                                    flag12 = false;
                                                } else {
                                                    var fastSpot3: SpotFlags;
                                                    fastSpot3 = levelMap11.fastSpots[cellIdx];
                                                    if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                                }
                                            } else {
                                                flag12 = true;
                                            }
                                            if (!flag12) {
                                                flag10 = false;
                                                break;
                                            }
                                            n21 -= absDiff4;
                                            if (n21 < 0) {
                                                n22 += n23;
                                                n21 += diff3;
                                            }
                                        }
                                    } else {
                                        for (i2 in n5...n7 + 1) {
                                            var levelMap12: LevelMap;
                                            levelMap12 = (rtOwner._level == null ? null : rtOwner._level.map);
                                            var levelMap13: LevelMap;
                                            var flag13: Bool;
                                            if (!(i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei ? levelMap12.collisions[i2 + n22 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n22 * levelMap12.wid] & 4 == 0) {
                                                if (rtFlag) {
                                                    levelMap13 = (rtOwner._level == null ? null : rtOwner._level.map);
                                                    if (i2 >= 0 && i2 < levelMap13.wid && n22 >= 0 && n22 < levelMap13.hei) {
                                                        if (levelMap13.collisions[i2 + n22 * levelMap13.wid] & 8 != 0) {
                                                            if (levelMap13.hasColl(i2, n22 + 1)) {
                                                                var rtIndex = n22 - 1;
                                                                flag13 = i2 >= 0 && i2 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[i2 + (rtIndex) * levelMap13.wid] & 512 != 0;
                                                            } else {
                                                                flag13 = true;
                                                            }
                                                        } else {
                                                            flag13 = false;
                                                        }
                                                    } else {
                                                        flag13 = false;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                            var flag14: Bool;
                                            if (!flag13) {
                                                var levelMap14: LevelMap;
                                                levelMap14 = (rtOwner._level == null ? null : rtOwner._level.map);
                                                var rtLimit5: Int;
                                                rtLimit5 = cast(rtLimit, Int);
                                                var wid7: Int;
                                                var cellIdx: Int;
                                                cellIdx = i2 + n22 * levelMap14.wid;
                                                if (cellIdx >= levelMap14.fastSpots.length) {
                                                    flag14 = false;
                                                } else {
                                                    var fastSpot4: SpotFlags;
                                                    fastSpot4 = levelMap14.fastSpots[cellIdx];
                                                    if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                                }
                                            } else {
                                                flag14 = true;
                                            }
                                            if (!flag14) {
                                                flag10 = false;
                                                break;
                                            }
                                            n21 -= absDiff4;
                                            if (n21 < 0) {
                                                n22 += n23;
                                                n21 += diff3;
                                            }
                                        }
                                    }
                                    flag3 = flag10;
                                }
                            } else {
                                var n26: Int;
                                n26 = cx;
                                var n27: Int;
                                n27 = centerCy;
                                var n28: Int;
                                n28 = eCx;
                                var n29: Int;
                                n29 = eCenterCy;
                                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                                isPositionEmptyWithoutOneWay = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                                    flag3 = false;
                                } else {
                                    var diff: Int;
                                    diff = eCenterCy - centerCy;
                                    var diff2: Int;
                                    diff2 = eCx - cx;
                                    var absDiff: Int;
                                    absDiff = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int;
                                    absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                                    var flag15: Bool;
                                    flag15 = absDiff > absDiff2;
                                    if (flag15) {
                                        n26 = centerCy;
                                        n27 = cx;
                                        n28 = eCenterCy;
                                        n29 = eCx;
                                    }
                                    if (n28 < n26) {
                                        var n34: Int;
                                        n34 = n26;
                                        n26 = n28;
                                        n28 = n34;
                                        var n35: Int;
                                        n35 = n27;
                                        n27 = n29;
                                        n29 = n35;
                                    }
                                    var diff3: Int;
                                    diff3 = n28 - n26;
                                    var diff4: Int;
                                    diff4 = n29 - n27;
                                    var absDiff4: Int;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    absDiff4 = Math.floor(absDiff3);
                                    var n40: Int;
                                    n40 = Math.floor(diff3 / 2.0);
                                    var n41: Int;
                                    n41 = n27;
                                    var n42: Int;
                                    n42 = (n27 < n29 ? 1 : -1);
                                    var flag16: Bool;
                                    flag16 = true;
                                    if (flag15) {
                                        for (i3 in n26...n28 + 1) {
                                            if (!isPositionEmptyWithoutOneWay(n41, i3)) {
                                                flag16 = false;
                                                break;
                                            }
                                            n40 -= absDiff4;
                                            if (n40 < 0) {
                                                n41 += n42;
                                                n40 += diff3;
                                            }
                                        }
                                    } else {
                                        for (i4 in n26...n28 + 1) {
                                            if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                                                flag16 = false;
                                                break;
                                            }
                                            n40 -= absDiff4;
                                            if (n40 < 0) {
                                                n41 += n42;
                                                n40 += diff3;
                                            }
                                        }
                                    }
                                    flag3 = flag16;
                                }
                            }
                        }
                    } else {
                        flag3 = false;
                    }
                    if (!flag3) {
                        var dist: Float;
                        if (e == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (e == null) {
                                distSq = 99999.0;
                            } else {
                                var ratio: Float = 0.020833333333333332;
                                var dx: Float;
                                dx = (this.cx + this.xr) - (e.cx + e.xr);
                                var centerY: Float = (this.cy + this.yr) - ratio * this.hei - ((e.cy + e.yr) - ratio * e.hei);
                                distSq = dx * dx + centerY * centerY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        if (dist <= 17.0) {
                            var cellToRoom2: Int;
                            if (this._level == null) {
                                cellToRoom2 = -1;
                            } else {
                                var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
                                var cx8: Int;
                                cx8 = this.cx;
                                var cy8: Int;
                                cy8 = this.cy;
                                var cellToRoom: Int;
                                if (cx8 >= 0 && cx8 < levelMap15.wid && cy8 >= 0 && cy8 < levelMap15.hei) {
                                    var wid16: Int;
                                    cellToRoom = levelMap15.cellToRoom[cx8 + cy8 * levelMap15.wid];
                                } else {
                                    cellToRoom = -1;
                                }
                                cellToRoom2 = cellToRoom;
                            }
                            var cellToRoom: Int;
                            if (e._level == null) {
                                cellToRoom = -1;
                            } else {
                                var levelMap16: LevelMap = (e._level == null ? null : e._level.map);
                                var eCx10: Int;
                                eCx10 = e.cx;
                                var eCy10: Int;
                                eCy10 = e.cy;
                                var cellToRoom2: Int;
                                if (eCx10 >= 0 && eCx10 < levelMap16.wid && eCy10 >= 0 && eCy10 < levelMap16.hei) {
                                    var wid17: Int;
                                    cellToRoom2 = levelMap16.cellToRoom[eCx10 + eCy10 * levelMap16.wid];
                                } else {
                                    cellToRoom2 = -1;
                                }
                                cellToRoom = cellToRoom2;
                            }
                            flag2 = cellToRoom2 == cellToRoom;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.open();
                    break;
                }
            }
        }
        var tLight: tool.EntityLight = this.tLight;
        tLight.globalAlpha = tLight.globalAlpha + (0.95 + 0.05 * Math.sin(this.__uid + pr.Game.ME.ftime * 0.06) - this.tLight.globalAlpha) * 0.06;
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        if (this.opened) {
            return;
        }
        var roomAt:Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap:LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var verticalOffset:Int;
        switch (roomAt.rGroup) {
            case 47, 73:
                verticalOffset = 4;
            case 95:
                var hero:en.Hero = this._level.game.hero;
                if (hero != null) {
                    var roomAt2:Room;
                    if (hero._level == null) {
                        roomAt2 = null;
                    } else {
                        var levelMap2:LevelMap;
                        if (hero._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = hero._level.map;
                        }
                        roomAt2 = levelMap2.getRoomAt(hero.cx, hero.cy);
                    }
                    if (roomAt2 != null) {
                        var roomAt3:Room;
                        if (hero._level == null) {
                            roomAt3 = null;
                        } else {
                            var levelMap3:LevelMap;
                            if (hero._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = hero._level.map;
                            }
                            roomAt3 = levelMap3.getRoomAt(hero.cx, hero.cy);
                        }
                        if (roomAt3.rGroup != 87) {
                            var roomAt4:Room;
                            if (hero._level == null) {
                                roomAt4 = null;
                            } else {
                                var levelMap4:LevelMap;
                                if (hero._level == null) {
                                    levelMap4 = null;
                                } else {
                                    levelMap4 = hero._level.map;
                                }
                                roomAt4 = levelMap4.getRoomAt(hero.cx, hero.cy);
                            }
                            if (roomAt4.rGroup != 86) {
                                return;
                            }
                        }
                    }
                }
                verticalOffset = 20;
            default:
                return;
        }
        if (this.isHeroShouldRevealTeleporter(verticalOffset)) {
            this.open();
            var levelMap5:LevelMap;
            if (this._level == null) {
                levelMap5 = null;
            } else {
                levelMap5 = this._level.map;
            }
            levelMap5.revealRoomAt(this.cx, this.cy);
        }
    }

    public function isHeroShouldRevealTeleporter(verticalOffset: Int): Bool {
        var hero: en.Hero = this._level.game.hero;
        if (hero != null) {
            if (verticalOffset >= hero.cy - this.cy
                && (hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)) != null
                && (({
                var id: Int;
                if (this._level == null) {
                    id = -1;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    id = (cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei ? levelMap.cellToRoom[cx + cy * levelMap.wid] : -1);
                }
                id;
            }) == ({
                var id: Int;
                if (hero._level == null) {
                    id = -1;
                } else {
                    var levelMap: LevelMap = (hero._level == null ? null : hero._level.map);
                    var cx: Int = hero.cx;
                    var cy: Int = hero.cy;
                    id = (cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei ? levelMap.cellToRoom[cx + cy * levelMap.wid] : -1);
                }
                id;
            })
                    || ((hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).parent != null && (hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).parent.id == ({
                var id: Int;
                if (this._level == null) {
                    id = -1;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    id = (cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei ? levelMap.cellToRoom[cx + cy * levelMap.wid] : -1);
                }
                id;
            }))
                    || ((hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).children != null && (hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).children.indexOf((this._level == null ? null : ((this._level == null ? null : this._level.map)).getRoomAt(this.cx, this.cy)), null) > -1))) {
                return true;
            }
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Teleport.__eclids;
    }
}
