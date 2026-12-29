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
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import ui.Tooltip;
class Teleport extends en.Interactive {
    public static var __eclids: Array<Int> = [1386, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Teleport);

    public var opened: Bool;
    public var revealed: Bool;
    public var broken: Bool;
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
        var var28: LevelMap = (this._level == null ? null : this._level.map);
        var var30: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var28.infos.flagsProps;
        var var35: Bool;
        if (null != null) {
            var35 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var35 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var30 != null) {
                    var35 = infosFlagsProps.gameplayFlags & 1 << cast(var30, Int) != 0;
                } else {
                    if (null != null) {
                        var35 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var35 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var35 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var28.infos.group != 3 && var28.infos.group != 1) {
            var var113: Null<Bool> = true;
            if (var113 == null) {
                var113 = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx - 3, this.cy, cast 6, var113)).init();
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
        var var9: Null<Int> = 0;
        var var11: Null<Float> = 0.5;
        var var12: Null<Float> = 0.5;
        if (var12 == null) {
            var12 = 0.0;
        }
        if (var11 == null) {
            var11 = 0.0;
        }
        if (var9 == null) {
            var9 = 0;
        }
        if (ldispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            ldispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(ldispSbAddProps, assetsFx, "teleportPentagram", var9);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var11, Float);
        pivot2.centerFactorY = cast(var12, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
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
                var var136: Null<Int>;
                var136 = 0;
                var var138: Null<Float>;
                var138 = 0.5;
                var var39: Null<Float>;
                var39 = 0.5;
                if (var39 == null) {
                    var39 = 0.0;
                }
                if (var138 == null) {
                    var138 = 0.0;
                }
                if (var136 == null) {
                    var136 = 0;
                }
                var tile2: h2d.Tile;
                tile2 = ldispSbAddProps2.tile;
                if (ldispSbAddProps2.tile.isDisposed() && assetsFx2.pages.length == 1) {
                    ldispSbAddProps2.tile.setTexture(assetsFx2.pages[0].innerTex);
                }
                var r: HSpriteBE;
                r = new HSpriteBE(ldispSbAddProps2, assetsFx2, t, var136);
                var rPivot: SpritePivot;
                rPivot = r.pivot;
                rPivot.centerFactorX = cast(var138, Float);
                rPivot.centerFactorY = cast(var39, Float);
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
        var var9: Bool;
        var var29: Int;
        super.minimapTracking();
        var map2: LevelMap = this._level.map;
        var var24: Int = this.cx + this.cy * map2.wid;
        if (var24 >= map2.fastSpots.length) {
            var9 = false;
        } else {
            var var10: SpotFlags = map2.fastSpots[var24];
            var spotK: Int = 24;
            if (var10 != null && (spotK > 31 ? var10.high : var10.low) & 1 << spotK != 0) { var9 = true; } else { var9 = false; }
        }
        if (var9) {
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
            var var3: pr.Level = this._level;
            var3.nbTeleportOpened--;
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
		var var19: Bool;
		if (super.canBeActivated(by)) {
			if (by._level != null) {
				var var4: LevelMap;
				if (by._level == null) {
					var4 = null;
				} else {
					var4 = by._level.map;
				}
				if (var4 != null) {
					var var27: LevelMap;
					if (by._level == null) {
						var27 = null;
					} else {
						var27 = by._level.map;
					}
					var byCx: Int;
					byCx = by.cx;
					var var29: Int;
					var29 = by.cy + 1;
					var var53: LevelMap;
					var var55: Int;
					var var56: Int;
					if (var27.hasColl(byCx, var29) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
						var19 = true;
					} else if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
						if (by._level == null) {
							var53 = null;
						} else {
							var53 = by._level.map;
						}
						var55 = by.cx;
						var56 = by.cy;
						var19 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
					} else {
						var19 = false;
					}
				} else {
					var19 = false;
				}
			} else {
				var19 = false;
			}
		} else {
			var19 = false;
		}
		if (var19) {
			return !by.cd.fastCheck.exists(1323302912);
		}
		return false;
	}

    public override function onTouch(e: Entity): Void {
        if (!Std.is(e, en.Hero)) {
            return;
        }
        var var16: Bool;
        if (!this.opened) {
            var var6: Int;
            if (this._level == null) {
                var6 = -1;
            } else {
                var var8: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var var26: Int = (cx2 >= 0 && cx2 < var8.wid && cy2 >= 0 && cy2 < var8.hei ? var8.cellToRoom[cx2 + cy2 * var8.wid] : -1);
                var6 = var26;
            }
            var var31: Int;
            if (e._level == null) {
                var31 = -1;
            } else {
                var var33: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var var45: Int = (eCx >= 0 && eCx < var33.wid && eCy >= 0 && eCy < var33.hei ? var33.cellToRoom[eCx + eCy * var33.wid] : -1);
                var31 = var45;
            }
            var16 = var6 == var31;
        } else {
            var16 = false;
        }
        if (var16) {
            this.open();
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var targets: Array<Entity>;
        var var25: Array<en.inter.Teleport>;
        if (this._level.nbTeleportOpened >= 2 && !this.broken) {
            targets = ([] : Array<Entity>);
            var25 = pr.Level.inlineL41(this._level.entitiesByClass, 1386);
        } else {
            this._level.fx.refusal(this.pentagram.x, this.pentagram.y, null);
            var e: Tooltip = super.createLargeTip(cast 20);
            e.title(GetText.inlineL113(Lang.t, "Pas d'autre téléporteur disponible", null));
            e.text(GetText.inlineL113(Lang.t, "Aucune destination disponible.", null), 16731983, null);
            return;
        }
        for (t in var25) {
            if (t.opened && !t.broken && t != this) {
                targets.push(t);
            }
        }
        for (t1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 20446) : Array<en.inter.exit.BgDoor>)) {
            if (t1.shouldServeAsTp) {
                targets.push(t1);
            }
        }
        HUD.ME.fullscreenMap(true, false);
        var var34: ((Entity) -> Void) = this.startTeleport.bind(by);
        HUD.ME.minimap.chooseTarget(this, targets, var34);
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
            e.title(GetText.inlineL113(Lang.t, "Téléporteur cassé", null));
        } else {
            if (this._level.nbTeleportOpened >= 2) {
                var e1: LightTip;
                e1 = super.createLightTip(null);
                e1.addActivate(GetText.inlineL113(Lang.t, "Se téléporter", null), null, null);
            }
        }
    }

    public function open(): Void {
        if (this.opened || this.broken) {
            return;
        }
        var var4: pr.Level = this._level;
        var4.nbTeleportOpened++;
        this.opened = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1635778560, 200.0 / (1000.0 / this.cd.baseFps), false);
        this.initOpenedGfx(true);
        this.minimapTracking();
        this._level.fx.teleporterOpen(this, 16749312);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/portal_full.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.opened) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var13: LevelMap = (this._level == null ? null : this._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var var92: Bool;
                if (eCx >= 0 && eCx < var13.wid && eCy >= 0 && eCy < var13.hei) {
                    var wid2: Int;
                    var92 = var13.collisions[eCx + eCy * var13.wid] & 1 != 0;
                } else {
                    var92 = true;
                }
                var var794: Bool;
                if (!var92) {
                    var var20: Float;
                    if (e == null) {
                        var20 = 99999.0;
                    } else {
                        var var93: Float;
                        if (e == null) {
                            var93 = 99999.0;
                        } else {
                            var ratio: Float = 0.020833333333333332;
                            var var100: Float;
                            var100 = (this.cx + this.xr) - (e.cx + e.xr);
                            var var106: Float = (this.cy + this.yr) - ratio * this.hei - ((e.cy + e.yr) - ratio * e.hei);
                            var93 = var100 * var100 + var106 * var106;
                        }
                        var20 = Math.sqrt(var93);
                    }
                    var var151: Bool;
                    if (var20 <= 11.0) {
                        var var25: Bool;
                        var rtFlag0:Bool = false;
                        var rtLimit0:Null<Int> = null;
                        var rtOwner0:Entity = this;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            var var24: LevelMap;
                            var24 = (this._level == null ? null : this._level.map);
                            var cx2: Int;
                            cx2 = e.cx;
                            var cy2: Int;
                            cy2 = e.cy;
                            var25 = var24.hasColl(cx2, cy2);
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            var151 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var var161: Int;
                            var161 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var var169: Int;
                            var169 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var var178: Int;
                            var178 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var var191: Int;
                            var191 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (rtLimit0 != null) {
                                var var192: Int;
                                var192 = var161;
                                var var35: Int;
                                var35 = var169;
                                var var36: Int;
                                var36 = var178;
                                var var37: Int;
                                var37 = var191;
                                var var194: LevelMap;
                                var194 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var var28: LevelMap;
                                var var43: Bool;
                                if (!(var161 >= 0 && var161 < var194.wid && var169 >= 0 && var169 < var194.hei) || var194.hasColl(var161, var169) && var194.collisions[var161 + var169 * var194.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var28 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                        if (var161 >= 0 && var161 < var28.wid && var169 >= 0 && var169 < var28.hei) {
                                            if (var28.collisions[var161 + var169 * var28.wid] & 8 != 0) {
                                                if (var28.hasColl(var161, var169 + 1)) {
                                                    var rtIndex = var169 - 1;
                                                    var43 = var161 >= 0 && var161 < var28.wid && rtIndex >= 0 && rtIndex < var28.hei && var28.collisions[var161 + (rtIndex) * var28.wid] & 512 != 0;
                                                } else {
                                                    var43 = true;
                                                }
                                            } else {
                                                var43 = false;
                                            }
                                        } else {
                                            var43 = false;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = true;
                                }
                                var var46: Bool;
                                if (!var43) {
                                    var var280: LevelMap;
                                    var280 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var var282: Int;
                                    var282 = cast(rtLimit0, Int);
                                    var var285: Int;
                                    var285 = var161 + var169 * var280.wid;
                                    if (var285 >= var280.fastSpots.length) {
                                        var46 = false;
                                    } else {
                                        var var47: SpotFlags;
                                        var47 = var280.fastSpots[var285];
                                        if (var47 != null && (var282 > 31 ? var47.high : var47.low) & 1 << var282 != 0) { var46 = true; } else { var46 = false; }
                                    }
                                } else {
                                    var46 = true;
                                }
                                var var406: Bool;
                                if (var46) {
                                    var var296: LevelMap;
                                    var296 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var var41: LevelMap;
                                    var var50: Bool;
                                    if (!(var178 >= 0 && var178 < var296.wid && var191 >= 0 && var191 < var296.hei) || var296.hasColl(var178, var191) && var296.collisions[var178 + var191 * var296.wid] & 4 == 0) {
                                        if (rtFlag0) {
                                            var41 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                            if (var178 >= 0 && var178 < var41.wid && var191 >= 0 && var191 < var41.hei) {
                                                if (var41.collisions[var178 + var191 * var41.wid] & 8 != 0) {
                                                    if (var41.hasColl(var178, var191 + 1)) {
                                                        var rtIndex = var191 - 1;
                                                        var50 = var178 >= 0 && var178 < var41.wid && rtIndex >= 0 && rtIndex < var41.hei && var41.collisions[var178 + (rtIndex) * var41.wid] & 512 != 0;
                                                    } else {
                                                        var50 = true;
                                                    }
                                                } else {
                                                    var50 = false;
                                                }
                                            } else {
                                                var50 = false;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    } else {
                                        var50 = true;
                                    }
                                    var var51: Bool;
                                    if (!var50) {
                                        var var387: LevelMap;
                                        var387 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                        var var389: Int;
                                        var389 = cast(rtLimit0, Int);
                                        var var392: Int;
                                        var392 = var178 + var191 * var387.wid;
                                        if (var392 >= var387.fastSpots.length) {
                                            var51 = false;
                                        } else {
                                            var var397: SpotFlags;
                                            var397 = var387.fastSpots[var392];
                                            if (var397 != null && (var389 > 31 ? var397.high : var397.low) & 1 << var389 != 0) { var51 = true; } else { var51 = false; }
                                        }
                                    } else {
                                        var51 = true;
                                    }
                                    var406 = !var51;
                                } else {
                                    var406 = true;
                                }
                                if (var406) {
                                    var151 = false;
                                } else {
                                    var var409: Int;
                                    var409 = var191 - var169;
                                    var var410: Int;
                                    var410 = var178 - var161;
                                    var var412: Int;
                                    var412 = (var409 < 0 ? -var409 : var409);
                                    var var414: Int;
                                    var414 = (var410 < 0 ? -var410 : var410);
                                    var var415: Bool;
                                    var415 = var412 > var414;
                                    if (var415) {
                                        var192 = var169;
                                        var35 = var161;
                                        var36 = var191;
                                        var37 = var178;
                                    }
                                    if (var36 < var192) {
                                        var var416: Int;
                                        var416 = var192;
                                        var192 = var36;
                                        var36 = var416;
                                        var var417: Int;
                                        var417 = var35;
                                        var35 = var37;
                                        var37 = var417;
                                    }
                                    var var418: Int;
                                    var418 = var36 - var192;
                                    var var419: Int;
                                    var419 = var37 - var35;
                                    var var421: Int;
                                    var var421T: Int = (var419 < 0 ? -var419 : var419);
                                    var421 = Math.floor(var421T);
                                    var var425: Int;
                                    var425 = Math.floor(var418 / 2.0);
                                    var var55: Int;
                                    var55 = var35;
                                    var var56: Int;
                                    var56 = (var35 < var37 ? 1 : -1);
                                    var var426: Bool;
                                    var426 = true;
                                    if (var415) {
                                        for (var427 in var192...var36 + 1) {
                                            var var429: LevelMap;
                                            var429 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            var var462: LevelMap;
                                            var var64: Bool;
                                            if (!(var55 >= 0 && var55 < var429.wid && var427 >= 0 && var427 < var429.hei) || (var55 >= 0 && var55 < var429.wid && var427 >= 0 && var427 < var429.hei ? var429.collisions[var55 + var427 * var429.wid] & 1 != 0 : true) && var429.collisions[var55 + var427 * var429.wid] & 4 == 0) {
                                                if (rtFlag0) {
                                                    var462 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                    if (var55 >= 0 && var55 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                                        if (var462.collisions[var55 + var427 * var462.wid] & 8 != 0) {
                                                            if (var462.hasColl(var55, var427 + 1)) {
                                                                var rtIndex = var427 - 1;
                                                                var64 = var55 >= 0 && var55 < var462.wid && rtIndex >= 0 && rtIndex < var462.hei && var462.collisions[var55 + (rtIndex) * var462.wid] & 512 != 0;
                                                            } else {
                                                                var64 = true;
                                                            }
                                                        } else {
                                                            var64 = false;
                                                        }
                                                    } else {
                                                        var64 = false;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = true;
                                            }
                                            var var66: Bool;
                                            if (!var64) {
                                                var var516: LevelMap;
                                                var516 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                var var518: Int;
                                                var518 = cast(rtLimit0, Int);
                                                var wid4: Int;
                                                var var521: Int;
                                                var521 = var55 + var427 * var516.wid;
                                                if (var521 >= var516.fastSpots.length) {
                                                    var66 = false;
                                                } else {
                                                    var var526: SpotFlags;
                                                    var526 = var516.fastSpots[var521];
                                                    if (var526 != null && (var518 > 31 ? var526.high : var526.low) & 1 << var518 != 0) { var66 = true; } else { var66 = false; }
                                                }
                                            } else {
                                                var66 = true;
                                            }
                                            if (!var66) {
                                                var426 = false;
                                                break;
                                            }
                                            var425 -= var421;
                                            if (var425 < 0) {
                                                var55 += var56;
                                                var425 += var418;
                                            }
                                        }
                                    } else {
                                        for (var543 in var192...var36 + 1) {
                                            var var545: LevelMap;
                                            var545 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            var var581: LevelMap;
                                            var var636: Bool;
                                            if (!(var543 >= 0 && var543 < var545.wid && var55 >= 0 && var55 < var545.hei) || (var543 >= 0 && var543 < var545.wid && var55 >= 0 && var55 < var545.hei ? var545.collisions[var543 + var55 * var545.wid] & 1 != 0 : true) && var545.collisions[var543 + var55 * var545.wid] & 4 == 0) {
                                                if (rtFlag0) {
                                                    var581 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                    if (var543 >= 0 && var543 < var581.wid && var55 >= 0 && var55 < var581.hei) {
                                                        if (var581.collisions[var543 + var55 * var581.wid] & 8 != 0) {
                                                            if (var581.hasColl(var543, var55 + 1)) {
                                                                var rtIndex = var55 - 1;
                                                                var636 = var543 >= 0 && var543 < var581.wid && rtIndex >= 0 && rtIndex < var581.hei && var581.collisions[var543 + (rtIndex) * var581.wid] & 512 != 0;
                                                            } else {
                                                                var636 = true;
                                                            }
                                                        } else {
                                                            var636 = false;
                                                        }
                                                    } else {
                                                        var636 = false;
                                                    }
                                                } else {
                                                    var636 = false;
                                                }
                                            } else {
                                                var636 = true;
                                            }
                                            var var646: Bool;
                                            if (!var636) {
                                                var var638: LevelMap;
                                                var638 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                var var640: Int;
                                                var640 = cast(rtLimit0, Int);
                                                var wid7: Int;
                                                var var643: Int;
                                                var643 = var543 + var55 * var638.wid;
                                                if (var643 >= var638.fastSpots.length) {
                                                    var646 = false;
                                                } else {
                                                    var var649: SpotFlags;
                                                    var649 = var638.fastSpots[var643];
                                                    if (var649 != null && (var640 > 31 ? var649.high : var649.low) & 1 << var640 != 0) { var646 = true; } else { var646 = false; }
                                                }
                                            } else {
                                                var646 = true;
                                            }
                                            if (!var646) {
                                                var426 = false;
                                                break;
                                            }
                                            var425 -= var421;
                                            if (var425 < 0) {
                                                var55 += var56;
                                                var425 += var418;
                                            }
                                        }
                                    }
                                    var151 = var426;
                                }
                            } else {
                                var var663: Int;
                                var663 = var161;
                                var var664: Int;
                                var664 = var169;
                                var var665: Int;
                                var665 = var178;
                                var var666: Int;
                                var666 = var191;
                                var var67: ((Int, Int) -> Bool);
                                var67 = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(var67(var161, var169) && var67(var178, var191))) {
                                    var151 = false;
                                } else {
                                    var var670: Int;
                                    var670 = var191 - var169;
                                    var var671: Int;
                                    var671 = var178 - var161;
                                    var var673: Int;
                                    var673 = (var670 < 0 ? -var670 : var670);
                                    var var675: Int;
                                    var675 = (var671 < 0 ? -var671 : var671);
                                    var var676: Bool;
                                    var676 = var673 > var675;
                                    if (var676) {
                                        var663 = var169;
                                        var664 = var161;
                                        var665 = var191;
                                        var666 = var178;
                                    }
                                    if (var665 < var663) {
                                        var var677: Int;
                                        var677 = var663;
                                        var663 = var665;
                                        var665 = var677;
                                        var var678: Int;
                                        var678 = var664;
                                        var664 = var666;
                                        var666 = var678;
                                    }
                                    var var679: Int;
                                    var679 = var665 - var663;
                                    var var680: Int;
                                    var680 = var666 - var664;
                                    var var684: Int;
                                    var var684T: Int = (var680 < 0 ? -var680 : var680);
                                    var684 = Math.floor(var684T);
                                    var var688: Int;
                                    var688 = Math.floor(var679 / 2.0);
                                    var var689: Int;
                                    var689 = var664;
                                    var var690: Int;
                                    var690 = (var664 < var666 ? 1 : -1);
                                    var var691: Bool;
                                    var691 = true;
                                    if (var676) {
                                        for (var695 in var663...var665 + 1) {
                                            if (!var67(var689, var695)) {
                                                var691 = false;
                                                break;
                                            }
                                            var688 -= var684;
                                            if (var688 < 0) {
                                                var689 += var690;
                                                var688 += var679;
                                            }
                                        }
                                    } else {
                                        for (var705 in var663...var665 + 1) {
                                            if (!var67(var705, var689)) {
                                                var691 = false;
                                                break;
                                            }
                                            var688 -= var684;
                                            if (var688 < 0) {
                                                var689 += var690;
                                                var688 += var679;
                                            }
                                        }
                                    }
                                    var151 = var691;
                                }
                            }
                        }
                    } else {
                        var151 = false;
                    }
                    if (!var151) {
                        var var720: Float;
                        if (e == null) {
                            var720 = 99999.0;
                        } else {
                            var var722: Float;
                            if (e == null) {
                                var722 = 99999.0;
                            } else {
                                var ratio: Float = 0.020833333333333332;
                                var var732: Float;
                                var732 = (this.cx + this.xr) - (e.cx + e.xr);
                                var var739: Float = (this.cy + this.yr) - ratio * this.hei - ((e.cy + e.yr) - ratio * e.hei);
                                var722 = var732 * var732 + var739 * var739;
                            }
                            var720 = Math.sqrt(var722);
                        }
                        if (var720 <= 17.0) {
                            var var754: Int;
                            if (this._level == null) {
                                var754 = -1;
                            } else {
                                var var756: LevelMap = (this._level == null ? null : this._level.map);
                                var cx8: Int;
                                cx8 = this.cx;
                                var cy8: Int;
                                cy8 = this.cy;
                                var var769: Int;
                                if (cx8 >= 0 && cx8 < var756.wid && cy8 >= 0 && cy8 < var756.hei) {
                                    var wid16: Int;
                                    var769 = var756.cellToRoom[cx8 + cy8 * var756.wid];
                                } else {
                                    var769 = -1;
                                }
                                var754 = var769;
                            }
                            var var775: Int;
                            if (e._level == null) {
                                var775 = -1;
                            } else {
                                var var777: LevelMap = (e._level == null ? null : e._level.map);
                                var eCx10: Int;
                                eCx10 = e.cx;
                                var eCy10: Int;
                                eCy10 = e.cy;
                                var var790: Int;
                                if (eCx10 >= 0 && eCx10 < var777.wid && eCy10 >= 0 && eCy10 < var777.hei) {
                                    var wid17: Int;
                                    var790 = var777.cellToRoom[eCx10 + eCy10 * var777.wid];
                                } else {
                                    var790 = -1;
                                }
                                var775 = var790;
                            }
                            var794 = var754 == var775;
                        } else {
                            var794 = false;
                        }
                    } else {
                        var794 = true;
                    }
                } else {
                    var794 = false;
                }
                if (var794) {
                    this.open();
                    break;
                }
            }
        }
        var tLight2: tool.EntityLight = this.tLight;
        tLight2.globalAlpha = tLight2.globalAlpha + (0.95 + 0.05 * Math.sin(this.__uid + pr.Game.ME.ftime * 0.06) - this.tLight.globalAlpha) * 0.06;
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        if (this.opened) {
            return;
        }
        var var4:Room;
        if (this._level == null) {
            var4 = null;
        } else {
            var var6:LevelMap;
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var4 = var6.getRoomAt(this.cx, this.cy);
        }
        var verticalOffset:Int;
        switch (var4.rGroup) {
            case 47, 73:
                verticalOffset = 4;
            case 95:
                var hero:en.Hero = this._level.game.hero;
                if (hero != null) {
                    var var16:Room;
                    if (hero._level == null) {
                        var16 = null;
                    } else {
                        var var18:LevelMap;
                        if (hero._level == null) {
                            var18 = null;
                        } else {
                            var18 = hero._level.map;
                        }
                        var16 = var18.getRoomAt(hero.cx, hero.cy);
                    }
                    if (var16 != null) {
                        var var22:Room;
                        if (hero._level == null) {
                            var22 = null;
                        } else {
                            var var24:LevelMap;
                            if (hero._level == null) {
                                var24 = null;
                            } else {
                                var24 = hero._level.map;
                            }
                            var22 = var24.getRoomAt(hero.cx, hero.cy);
                        }
                        if (var22.rGroup != 87) {
                            var var31:Room;
                            if (hero._level == null) {
                                var31 = null;
                            } else {
                                var var33:LevelMap;
                                if (hero._level == null) {
                                    var33 = null;
                                } else {
                                    var33 = hero._level.map;
                                }
                                var31 = var33.getRoomAt(hero.cx, hero.cy);
                            }
                            if (var31.rGroup != 86) {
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
            var var41:LevelMap;
            if (this._level == null) {
                var41 = null;
            } else {
                var41 = this._level.map;
            }
            var41.revealRoomAt(this.cx, this.cy);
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
                    var map: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    id = (cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei ? map.cellToRoom[cx + cy * map.wid] : -1);
                }
                id;
            }) == ({
                var id: Int;
                if (hero._level == null) {
                    id = -1;
                } else {
                    var map: LevelMap = (hero._level == null ? null : hero._level.map);
                    var cx: Int = hero.cx;
                    var cy: Int = hero.cy;
                    id = (cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei ? map.cellToRoom[cx + cy * map.wid] : -1);
                }
                id;
            })
                    || ((hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).parent != null && (hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).parent.id == ({
                var id: Int;
                if (this._level == null) {
                    id = -1;
                } else {
                    var map: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    id = (cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei ? map.cellToRoom[cx + cy * map.wid] : -1);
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

    public override function getCLID(): Int {
        return en.inter.Teleport.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.opened ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.revealed ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
        var var24: Int = (this.broken ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = var24;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("opened");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("revealed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("broken");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Teleport.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.opened = __ctx.input.get(__ctx.inPos++) != 0;
        this.revealed = __ctx.input.get(__ctx.inPos++) != 0;
        this.broken = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
