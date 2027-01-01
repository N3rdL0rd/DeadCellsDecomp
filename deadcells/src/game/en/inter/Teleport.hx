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
        var levelMap: LevelMap = this.getLevelMap();
        var n: Null<Int> = 3;
        var infosFlagsProps: Data.Level_flagsProps = levelMap.infos.flagsProps;
        var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
            || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
        if (hasFlag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != Data.Level_group.Challenge && levelMap.infos.group != Data.Level_group.Transition) {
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
        var hSpriteBE: HSpriteBE = assetsFx.hbe_get(ldispSbAddProps, "teleportPentagram", 0, 0.5, 0.5);
        this.pentagram = hSpriteBE;
        this.pentagram.x = (this.cx + this.xr) * 24.0;
        this.pentagram.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.pentagram.visible = !animated;
        this.runes = ([] : Array<HSpriteBE>);
        if (!this.broken) {
            var p: Array<Int> = [0, -50, -51, 7, 51, 6, 0, 48, 37, -34, -37, -34];
            for (i in 0...6) {
                var t: String = "teleportRune" + String.fromCharCode(65 + i);
                var assetsFx2: SpriteLib = Assets.fx;
                var ldispSbAddProps2: HSpriteBatch = ldisp.sbAddProps;
                var n2: Null<Int> = 0;
                var centerFactorX2: Null<Float> = 0.5;
                var centerFactorY2: Null<Float> = 0.5;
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
                var r: HSpriteBE = new HSpriteBE(ldispSbAddProps2, assetsFx2, t, n2);
                var rPivot: SpritePivot = r.pivot;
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
        super.minimapTracking();
        var levelMap: LevelMap = this._level.map;
        var cellIdx: Int = this.cx + this.cy * levelMap.wid;
        var flag: Bool;
        if (cellIdx >= levelMap.fastSpots.length) {
            flag = false;
        } else {
            var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
            var spotK: Int = 24;
            flag = fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0;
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
				var levelMap: LevelMap = by.getLevelMap();
				if (levelMap != null) {
					var levelMap2: LevelMap = by.getLevelMap();
					var byCx: Int = by.cx;
					var belowByCy: Int = by.cy + 1;
					var levelMap3: LevelMap;
					var cx: Int;
					var cy: Int;
					if (levelMap2.hasColl(byCx, belowByCy) && by.yr >= by.getLevelMap().getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
						flag = true;
					} else if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
						levelMap3 = by.getLevelMap();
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
                var levelMap: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                cellToRoom2 = cellToRoom;
            }
            var cellToRoom: Int;
            if (e._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = e.getLevelMap();
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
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
            teleports = (cast this._level.getEntities(en.inter.Teleport));
        } else {
            this._level.fx.refusal(this.pentagram.x, this.pentagram.y, null);
            var e: Tooltip = super.createLargeTip(cast 20);
            e.title(Lang.t._("Pas d'autre téléporteur disponible"));
            e.text(Lang.t._("Aucune destination disponible."), 16731983, null);
            return;
        }
        for (t in teleports) {
            if (t.opened && !t.broken && t != this) {
                targets.push(t);
            }
        }
        for (t in this._level.getEntities(en.inter.exit.BgDoor)) {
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
            e.title(Lang.t._("Téléporteur cassé"));
        } else {
            if (this._level.nbTeleportOpened >= 2) {
                var e: LightTip = super.createLightTip(null);
                e.addActivate(Lang.t._("Se téléporter"), null, null);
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
            for (e in this._level.getEntities(en.Hero)) {
                var levelMap: LevelMap = this.getLevelMap();
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                var flag: Bool;
                if (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei) {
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
                            var dx: Float = (this.cx + this.xr) - (e.cx + e.xr);
                            var centerY: Float = (this.cy + this.yr) - ratio * this.hei - ((e.cy + e.yr) - ratio * e.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    var flag3: Bool;
                    if (dist <= 11.0) {
                        flag3 = this.sightCheck(e);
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
                                var dx: Float = (this.cx + this.xr) - (e.cx + e.xr);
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
                                var levelMap15: LevelMap = this.getLevelMap();
                                var cx8: Int = this.cx;
                                var cy8: Int = this.cy;
                                var cellToRoom: Int;
                                if (cx8 >= 0 && cx8 < levelMap15.wid && cy8 >= 0 && cy8 < levelMap15.hei) {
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
                                var levelMap16: LevelMap = e.getLevelMap();
                                var eCx10: Int = e.cx;
                                var eCy10: Int = e.cy;
                                var cellToRoom2: Int;
                                if (eCx10 >= 0 && eCx10 < levelMap16.wid && eCy10 >= 0 && eCy10 < levelMap16.hei) {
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
            var levelMap: LevelMap = this.getLevelMap();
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
                        var levelMap2: LevelMap = hero.getLevelMap();
                        roomAt2 = levelMap2.getRoomAt(hero.cx, hero.cy);
                    }
                    if (roomAt2 != null) {
                        var roomAt3:Room;
                        if (hero._level == null) {
                            roomAt3 = null;
                        } else {
                            var levelMap3: LevelMap = hero.getLevelMap();
                            roomAt3 = levelMap3.getRoomAt(hero.cx, hero.cy);
                        }
                        if (roomAt3.rGroup != 87) {
                            var roomAt4:Room;
                            if (hero._level == null) {
                                roomAt4 = null;
                            } else {
                                var levelMap4: LevelMap = hero.getLevelMap();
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
            var levelMap5: LevelMap = this.getLevelMap();
            levelMap5.revealRoomAt(this.cx, this.cy);
        }
    }

    public function isHeroShouldRevealTeleporter(verticalOffset: Int): Bool {
        var hero: en.Hero = this._level.game.hero;
        if (hero != null) {
            if (verticalOffset >= hero.cy - this.cy
                && hero.getRoom() != null
                && (({
                var id: Int;
                if (this._level == null) {
                    id = -1;
                } else {
                    var levelMap: LevelMap = this.getLevelMap();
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
                    var levelMap: LevelMap = hero.getLevelMap();
                    var cx: Int = hero.cx;
                    var cy: Int = hero.cy;
                    id = (cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei ? levelMap.cellToRoom[cx + cy * levelMap.wid] : -1);
                }
                id;
            })
                    || (hero.getRoom().parent != null && hero.getRoom().parent.id == ({
                var id: Int;
                if (this._level == null) {
                    id = -1;
                } else {
                    var levelMap: LevelMap = this.getLevelMap();
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    id = (cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei ? levelMap.cellToRoom[cx + cy * levelMap.wid] : -1);
                }
                id;
            }))
                    || (hero.getRoom().children != null && hero.getRoom().children.indexOf(this.getRoom(), null) > -1))) {
                return true;
            }
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Teleport.__eclids;
    }
}
