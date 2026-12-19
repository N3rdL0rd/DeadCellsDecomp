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
        var t: h2d.Tile = Assets.common.getTile("teleportAltar", 0, (null : libs.heaps.slib.TileFlipMode));
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(t.height);
        this._level.lDisp.groupGameplayProps.add(Std.int((this.cx + this.xr) * 24.0), Std.int((this.cy + this.yr) * 24.0), t);
        this._level.lDisp.groupGameplayProps.invalidate();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        this.tLight = super.createConfLight("TeleportClosed");
        this.tLight.l.visibilityGroup = 1;
        this.tLight.globalAlpha = 0.0;
        var var28: LevelMap;
        if (this._level == null) {
            var28 = null;
        } else {
            var28 = this._level.map;
        }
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
            if (var10 != null) {
                if (31 < 24) {
                    var29 = var10.high;
                } else {
                    var29 = var10.low;
                }
                var9 = var29 & 1 << 24 != 0;
            } else {
                var9 = false;
            }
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
                    if (byCx < 0 || byCx >= var27.wid || var29 < 0 || var29 >= var27.hei || var27.collisions[byCx + var29 * var27.wid] & 1 != 0) {
                        var byYr: Float;
                        byYr = by.yr;
                        var var9: LevelMap;
                        if (by._level == null) {
                            var9 = null;
                        } else {
                            var9 = by._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var9.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr && by.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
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
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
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
                var var8: LevelMap;
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var var26: Int;
                if (cx2 >= 0 && cx2 < var8.wid && cy2 >= 0 && cy2 < var8.hei) {
                    var26 = var8.cellToRoom[cx2 + cy2 * var8.wid];
                } else {
                    var26 = -1;
                }
                var6 = var26;
            }
            var var31: Int;
            if (e._level == null) {
                var31 = -1;
            } else {
                var var33: LevelMap;
                if (e._level == null) {
                    var33 = null;
                } else {
                    var33 = e._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var var45: Int;
                if (eCx >= 0 && eCx < var33.wid && eCy >= 0 && eCy < var33.hei) {
                    var45 = var33.cellToRoom[eCx + eCy * var33.wid];
                } else {
                    var45 = -1;
                }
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
                var var13: LevelMap;
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var var92: Bool;
                if (eCx >= 0 && eCx < var13.wid && eCy >= 0 && eCy < var13.hei) {
                    var wid2: Int;
                    wid2 = var13.wid;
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
                            var cx3: Int;
                            cx3 = this.cx;
                            var cx2: Float;
                            cx2 = this.cx;
                            var xr2: Float;
                            xr2 = this.xr;
                            var var96: Float;
                            var96 = cx2 + this.xr;
                            var eCx2: Int;
                            eCx2 = e.cx;
                            var eCx3: Float;
                            eCx3 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var var100: Float;
                            var100 = var96 - (eCx3 + e.xr);
                            var cy2: Int;
                            cy2 = this.cy;
                            var cy3: Float;
                            cy3 = this.cy;
                            var yr2: Float;
                            yr2 = this.yr;
                            var var104: Float;
                            var104 = cy3 + this.yr;
                            var hei2: Float;
                            hei2 = this.hei;
                            var var106: Float;
                            var106 = var104 - 0.020833333333333332 * this.hei;
                            var eCy2: Int;
                            eCy2 = e.cy;
                            var eCy3: Float;
                            eCy3 = e.cy;
                            var eYr: Float;
                            eYr = e.yr;
                            var var110: Float;
                            var110 = eCy3 + e.yr;
                            var eHei: Float;
                            eHei = e.hei;
                            var var112: Float;
                            var112 = var110 - 0.020833333333333332 * e.hei;
                            var93 = var100 * var100 + (var106 - var112) * (var106 - var112);
                        }
                        var20 = Math.sqrt(var93);
                    }
                    var var151: Bool;
                    if (var20 <= 11.0) {
                        var var33: Bool;
                        if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                            var33 = false;
                        } else {
                            var var16: LevelMap;
                            if (this._level == null) {
                                var16 = null;
                            } else {
                                var16 = this._level.map;
                            }
                            var eCx4: Int;
                            eCx4 = e.cx;
                            var eCy4: Int;
                            eCy4 = e.cy;
                            if (eCx4 >= 0 && eCx4 < var16.wid && eCy4 >= 0 && eCy4 < var16.hei) {
                                var wid3: Int;
                                wid3 = var16.wid;
                                var33 = var16.collisions[eCx4 + eCy4 * var16.wid] & 1 != 0;
                            } else {
                                var33 = true;
                            }
                        }
                        if (var33) {
                            var eCx5: Int;
                            eCx5 = e.cx;
                            var var141: Int;
                            var141 = e.cx - 1;
                            var eCy5: Int;
                            eCy5 = e.cy;
                            var151 = super.sightCheckCase(var141, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                        } else {
                            var cx4: Int;
                            cx4 = this.cx;
                            var cx5: Float;
                            cx5 = this.cx;
                            var xr3: Float;
                            xr3 = this.xr;
                            var var160: Int;
                            var160 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                            var cy4: Int;
                            cy4 = this.cy;
                            var cy5: Float;
                            cy5 = this.cy;
                            var yr3: Float;
                            yr3 = this.yr;
                            var var166: Float;
                            var166 = (cy5 + this.yr) * 24.0;
                            var hei3: Float;
                            hei3 = this.hei;
                            var var173: Int;
                            var173 = Std.int((var166 - this.hei * 0.5) / 24.0);
                            var eCx6: Int;
                            eCx6 = e.cx;
                            var eCx7: Float;
                            eCx7 = e.cx;
                            var eXr2: Float;
                            eXr2 = e.xr;
                            var var182: Int;
                            var182 = Std.int((eCx7 + e.xr) * 24.0 / 24.0);
                            var eCy6: Int;
                            eCy6 = e.cy;
                            var eCy7: Float;
                            eCy7 = e.cy;
                            var eYr2: Float;
                            eYr2 = e.yr;
                            var var188: Float;
                            var188 = (eCy7 + e.yr) * 24.0;
                            var eHei3: Float;
                            eHei3 = e.hei;
                            var var195: Int;
                            var195 = Std.int((var188 - e.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var196: Int;
                                var196 = var160;
                                var var40: Int;
                                var40 = var173;
                                var var41: Int;
                                var41 = var182;
                                var var42: Int;
                                var42 = var195;
                                var var198: LevelMap;
                                if (this._level == null) {
                                    var198 = null;
                                } else {
                                    var198 = this._level.map;
                                }
                                var var35: LevelMap;
                                var var48: Bool;
                                if (var160 >= 0 && var160 < var198.wid && var173 >= 0 && var173 < var198.hei) {
                                    var var217: Bool;
                                    if (var160 >= 0 && var160 < var198.wid && var173 >= 0 && var173 < var198.hei) {
                                        var wid4: Int;
                                        wid4 = var198.wid;
                                        var217 = var198.collisions[var160 + var173 * var198.wid] & 1 != 0;
                                    } else {
                                        var217 = true;
                                    }
                                    if (var217) {
                                        var wid6: Int;
                                        wid6 = var198.wid;
                                        if (var198.collisions[var160 + var173 * var198.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var35 = null;
                                                } else {
                                                    var35 = this._level.map;
                                                }
                                                if (var160 >= 0 && var160 < var35.wid && var173 >= 0 && var173 < var35.hei) {
                                                    if (var35.collisions[var160 + var173 * var35.wid] & 8 != 0) {
                                                        if (var160 < 0 || var160 >= var35.wid || var173 + 1 < 0 || var173 + 1 >= var35.hei || var35.collisions[var160 + (var173 + 1) * var35.wid] & 1 != 0) {
                                                            var48 = var160 >= 0 && var160 < var35.wid && var173 - 1 >= 0 && var173 - 1 < var35.hei && var35.collisions[var160 + (var173 - 1) * var35.wid] & 512 != 0;
                                                        } else {
                                                            var48 = true;
                                                        }
                                                    } else {
                                                        var48 = false;
                                                    }
                                                } else {
                                                    var48 = false;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var35 = null;
                                        } else {
                                            var35 = this._level.map;
                                        }
                                        if (var160 >= 0 && var160 < var35.wid && var173 >= 0 && var173 < var35.hei) {
                                            if (var35.collisions[var160 + var173 * var35.wid] & 8 != 0) {
                                                if (var160 < 0 || var160 >= var35.wid || var173 + 1 < 0 || var173 + 1 >= var35.hei || var35.collisions[var160 + (var173 + 1) * var35.wid] & 1 != 0) {
                                                    var48 = var160 >= 0 && var160 < var35.wid && var173 - 1 >= 0 && var173 - 1 < var35.hei && var35.collisions[var160 + (var173 - 1) * var35.wid] & 512 != 0;
                                                } else {
                                                    var48 = true;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                }
                                var var50: Bool;
                                if (!var48) {
                                    var var284: LevelMap;
                                    if (this._level == null) {
                                        var284 = null;
                                    } else {
                                        var284 = this._level.map;
                                    }
                                    var var286: Int;
                                    var286 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var284.wid;
                                    var var289: Int;
                                    var289 = var160 + var173 * var284.wid;
                                    if (var289 >= var284.fastSpots.length) {
                                        var50 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var284.fastSpots;
                                        var var51: SpotFlags;
                                        var51 = var284.fastSpots[var289];
                                        if (var51 != null) {
                                            var var296: Int;
                                            if (var286 > 31) {
                                                var296 = var51.high;
                                            } else {
                                                var296 = var51.low;
                                            }
                                            var50 = var296 & 1 << var286 != 0;
                                        } else {
                                            var50 = false;
                                        }
                                    }
                                } else {
                                    var50 = true;
                                }
                                var var412: Bool;
                                if (var50) {
                                    var var302: LevelMap;
                                    if (this._level == null) {
                                        var302 = null;
                                    } else {
                                        var302 = this._level.map;
                                    }
                                    var var46: LevelMap;
                                    var var52: Bool;
                                    if (var182 >= 0 && var182 < var302.wid && var195 >= 0 && var195 < var302.hei) {
                                        var var324: Bool;
                                        if (var182 >= 0 && var182 < var302.wid && var195 >= 0 && var195 < var302.hei) {
                                            var wid8: Int;
                                            wid8 = var302.wid;
                                            var324 = var302.collisions[var182 + var195 * var302.wid] & 1 != 0;
                                        } else {
                                            var324 = true;
                                        }
                                        if (var324) {
                                            var wid9: Int;
                                            wid9 = var302.wid;
                                            if (var302.collisions[var182 + var195 * var302.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var46 = null;
                                                    } else {
                                                        var46 = this._level.map;
                                                    }
                                                    if (var182 >= 0 && var182 < var46.wid && var195 >= 0 && var195 < var46.hei) {
                                                        if (var46.collisions[var182 + var195 * var46.wid] & 8 != 0) {
                                                            if (var182 < 0 || var182 >= var46.wid || var195 + 1 < 0 || var195 + 1 >= var46.hei || var46.collisions[var182 + (var195 + 1) * var46.wid] & 1 != 0) {
                                                                var52 = var182 >= 0 && var182 < var46.wid && var195 - 1 >= 0 && var195 - 1 < var46.hei && var46.collisions[var182 + (var195 - 1) * var46.wid] & 512 != 0;
                                                            } else {
                                                                var52 = true;
                                                            }
                                                        } else {
                                                            var52 = false;
                                                        }
                                                    } else {
                                                        var52 = false;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = this._level.map;
                                            }
                                            if (var182 >= 0 && var182 < var46.wid && var195 >= 0 && var195 < var46.hei) {
                                                if (var46.collisions[var182 + var195 * var46.wid] & 8 != 0) {
                                                    if (var182 < 0 || var182 >= var46.wid || var195 + 1 < 0 || var195 + 1 >= var46.hei || var46.collisions[var182 + (var195 + 1) * var46.wid] & 1 != 0) {
                                                        var52 = var182 >= 0 && var182 < var46.wid && var195 - 1 >= 0 && var195 - 1 < var46.hei && var46.collisions[var182 + (var195 - 1) * var46.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    }
                                    var var53: Bool;
                                    if (!var52) {
                                        var var393: LevelMap;
                                        if (this._level == null) {
                                            var393 = null;
                                        } else {
                                            var393 = this._level.map;
                                        }
                                        var var395: Int;
                                        var395 = cast(null, Int);
                                        var wid10: Int;
                                        wid10 = var393.wid;
                                        var var398: Int;
                                        var398 = var182 + var195 * var393.wid;
                                        if (var398 >= var393.fastSpots.length) {
                                            var53 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var393.fastSpots;
                                            var var403: SpotFlags;
                                            var403 = var393.fastSpots[var398];
                                            if (var403 != null) {
                                                var var407: Int;
                                                if (var395 > 31) {
                                                    var407 = var403.high;
                                                } else {
                                                    var407 = var403.low;
                                                }
                                                var53 = var407 & 1 << var395 != 0;
                                            } else {
                                                var53 = false;
                                            }
                                        }
                                    } else {
                                        var53 = true;
                                    }
                                    var412 = !var53;
                                } else {
                                    var412 = true;
                                }
                                if (var412) {
                                    var151 = false;
                                } else {
                                    var var415: Int;
                                    var415 = var195 - var173;
                                    var var416: Int;
                                    var416 = var182 - var160;
                                    var var418: Int;
                                    var418 = (var415 < 0 ? -var415 : var415);
                                    var var420: Int;
                                    var420 = (var416 < 0 ? -var416 : var416);
                                    var var421: Bool;
                                    var421 = var418 > var420;
                                    if (var418 > var420) {
                                        var196 = var173;
                                        var40 = var160;
                                        var41 = var195;
                                        var42 = var182;
                                    }
                                    if (var41 < var196) {
                                        var var422: Int;
                                        var422 = var196;
                                        var196 = var41;
                                        var41 = var422;
                                        var var423: Int;
                                        var423 = var40;
                                        var40 = var42;
                                        var42 = var423;
                                    }
                                    var var424: Int;
                                    var424 = var41 - var196;
                                    var var425: Int;
                                    var425 = var42 - var40;
                                    var var427: Int;
                                    var427 = Math.floor((var42 - var40 < 0 ? -var425 : var425));
                                    var var431: Int;
                                    var431 = Math.floor(var424 / 2.0);
                                    var var57: Int;
                                    var57 = var40;
                                    var var58: Int;
                                    var58 = (var40 < var42 ? 1 : -1);
                                    var var432: Bool;
                                    var432 = true;
                                    if (var421) {
                                        var var60: Int;
                                        var60 = var41 + 1;
                                        for (var433 in var196...var60) {
                                            var var435: LevelMap;
                                            if (this._level == null) {
                                                var435 = null;
                                            } else {
                                                var435 = this._level.map;
                                            }
                                            var var468: LevelMap;
                                            var var66: Bool;
                                            if (var57 >= 0 && var57 < var435.wid && var433 >= 0 && var433 < var435.hei) {
                                                var var454: Bool;
                                                if (var57 >= 0 && var57 < var435.wid && var433 >= 0 && var433 < var435.hei) {
                                                    var wid5: Int;
                                                    wid5 = var435.wid;
                                                    var454 = var435.collisions[var57 + var433 * var435.wid] & 1 != 0;
                                                } else {
                                                    var454 = true;
                                                }
                                                if (var454) {
                                                    var wid11: Int;
                                                    wid11 = var435.wid;
                                                    if (var435.collisions[var57 + var433 * var435.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var468 = null;
                                                            } else {
                                                                var468 = this._level.map;
                                                            }
                                                            if (var57 >= 0 && var57 < var468.wid && var433 >= 0 && var433 < var468.hei) {
                                                                if (var468.collisions[var57 + var433 * var468.wid] & 8 != 0) {
                                                                    if (var57 < 0 || var57 >= var468.wid || var433 + 1 < 0 || var433 + 1 >= var468.hei || var468.collisions[var57 + (var433 + 1) * var468.wid] & 1 != 0) {
                                                                        var66 = var57 >= 0 && var57 < var468.wid && var433 - 1 >= 0 && var433 - 1 < var468.hei && var468.collisions[var57 + (var433 - 1) * var468.wid] & 512 != 0;
                                                                    } else {
                                                                        var66 = true;
                                                                    }
                                                                } else {
                                                                    var66 = false;
                                                                }
                                                            } else {
                                                                var66 = false;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var468 = null;
                                                    } else {
                                                        var468 = this._level.map;
                                                    }
                                                    if (var57 >= 0 && var57 < var468.wid && var433 >= 0 && var433 < var468.hei) {
                                                        if (var468.collisions[var57 + var433 * var468.wid] & 8 != 0) {
                                                            if (var57 < 0 || var57 >= var468.wid || var433 + 1 < 0 || var433 + 1 >= var468.hei || var468.collisions[var57 + (var433 + 1) * var468.wid] & 1 != 0) {
                                                                var66 = var57 >= 0 && var57 < var468.wid && var433 - 1 >= 0 && var433 - 1 < var468.hei && var468.collisions[var57 + (var433 - 1) * var468.wid] & 512 != 0;
                                                            } else {
                                                                var66 = true;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            }
                                            var var68: Bool;
                                            if (!var66) {
                                                var var522: LevelMap;
                                                if (this._level == null) {
                                                    var522 = null;
                                                } else {
                                                    var522 = this._level.map;
                                                }
                                                var var524: Int;
                                                var524 = cast(null, Int);
                                                var wid12: Int;
                                                wid12 = var522.wid;
                                                var var527: Int;
                                                var527 = var57 + var433 * var522.wid;
                                                if (var527 >= var522.fastSpots.length) {
                                                    var68 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var522.fastSpots;
                                                    var var532: SpotFlags;
                                                    var532 = var522.fastSpots[var527];
                                                    if (var532 != null) {
                                                        var var536: Int;
                                                        if (var524 > 31) {
                                                            var536 = var532.high;
                                                        } else {
                                                            var536 = var532.low;
                                                        }
                                                        var68 = var536 & 1 << var524 != 0;
                                                    } else {
                                                        var68 = false;
                                                    }
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                            if (!var68) {
                                                var432 = false;
                                                break;
                                            }
                                            var var542: Int;
                                            var542 = var431 - var427;
                                            var431 = var542;
                                            if (var542 < 0) {
                                                var57 += var58;
                                                var431 += var424;
                                            }
                                        }
                                    } else {
                                        var var548: Int;
                                        var548 = var41 + 1;
                                        for (var549 in var196...var548) {
                                            var var551: LevelMap;
                                            if (this._level == null) {
                                                var551 = null;
                                            } else {
                                                var551 = this._level.map;
                                            }
                                            var var587: LevelMap;
                                            var var642: Bool;
                                            if (var549 >= 0 && var549 < var551.wid && var57 >= 0 && var57 < var551.hei) {
                                                var var573: Bool;
                                                if (var549 >= 0 && var549 < var551.wid && var57 >= 0 && var57 < var551.hei) {
                                                    var wid13: Int;
                                                    wid13 = var551.wid;
                                                    var573 = var551.collisions[var549 + var57 * var551.wid] & 1 != 0;
                                                } else {
                                                    var573 = true;
                                                }
                                                if (var573) {
                                                    var wid14: Int;
                                                    wid14 = var551.wid;
                                                    if (var551.collisions[var549 + var57 * var551.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var587 = null;
                                                            } else {
                                                                var587 = this._level.map;
                                                            }
                                                            if (var549 >= 0 && var549 < var587.wid && var57 >= 0 && var57 < var587.hei) {
                                                                if (var587.collisions[var549 + var57 * var587.wid] & 8 != 0) {
                                                                    if (var549 < 0 || var549 >= var587.wid || var57 + 1 < 0 || var57 + 1 >= var587.hei || var587.collisions[var549 + (var57 + 1) * var587.wid] & 1 != 0) {
                                                                        var642 = var549 >= 0 && var549 < var587.wid && var57 - 1 >= 0 && var57 - 1 < var587.hei && var587.collisions[var549 + (var57 - 1) * var587.wid] & 512 != 0;
                                                                    } else {
                                                                        var642 = true;
                                                                    }
                                                                } else {
                                                                    var642 = false;
                                                                }
                                                            } else {
                                                                var642 = false;
                                                            }
                                                        } else {
                                                            var642 = false;
                                                        }
                                                    } else {
                                                        var642 = true;
                                                    }
                                                } else {
                                                    var642 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var587 = null;
                                                    } else {
                                                        var587 = this._level.map;
                                                    }
                                                    if (var549 >= 0 && var549 < var587.wid && var57 >= 0 && var57 < var587.hei) {
                                                        if (var587.collisions[var549 + var57 * var587.wid] & 8 != 0) {
                                                            if (var549 < 0 || var549 >= var587.wid || var57 + 1 < 0 || var57 + 1 >= var587.hei || var587.collisions[var549 + (var57 + 1) * var587.wid] & 1 != 0) {
                                                                var642 = var549 >= 0 && var549 < var587.wid && var57 - 1 >= 0 && var57 - 1 < var587.hei && var587.collisions[var549 + (var57 - 1) * var587.wid] & 512 != 0;
                                                            } else {
                                                                var642 = true;
                                                            }
                                                        } else {
                                                            var642 = false;
                                                        }
                                                    } else {
                                                        var642 = false;
                                                    }
                                                } else {
                                                    var642 = false;
                                                }
                                            }
                                            var var652: Bool;
                                            if (!var642) {
                                                var var644: LevelMap;
                                                if (this._level == null) {
                                                    var644 = null;
                                                } else {
                                                    var644 = this._level.map;
                                                }
                                                var var646: Int;
                                                var646 = cast(null, Int);
                                                var wid15: Int;
                                                wid15 = var644.wid;
                                                var var649: Int;
                                                var649 = var549 + var57 * var644.wid;
                                                if (var649 >= var644.fastSpots.length) {
                                                    var652 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var644.fastSpots;
                                                    var var655: SpotFlags;
                                                    var655 = var644.fastSpots[var649];
                                                    if (var655 != null) {
                                                        var var659: Int;
                                                        if (var646 > 31) {
                                                            var659 = var655.high;
                                                        } else {
                                                            var659 = var655.low;
                                                        }
                                                        var652 = var659 & 1 << var646 != 0;
                                                    } else {
                                                        var652 = false;
                                                    }
                                                }
                                            } else {
                                                var652 = true;
                                            }
                                            if (!var652) {
                                                var432 = false;
                                                break;
                                            }
                                            var var665: Int;
                                            var665 = var431 - var427;
                                            var431 = var665;
                                            if (var665 < 0) {
                                                var57 += var58;
                                                var431 += var424;
                                            }
                                        }
                                    }
                                    var151 = var432;
                                }
                            } else {
                                var var669: Int;
                                var669 = var160;
                                var var670: Int;
                                var670 = var173;
                                var var671: Int;
                                var671 = var182;
                                var var672: Int;
                                var672 = var195;
                                var var69: ((Int, Int) -> Bool);
                                if (false) {
                                    var69 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var69 = this.isPositionEmpty;
                                }
                                if (var69(var160, var173) && var69(var182, var195)) {
                                    var var676: Int;
                                    var676 = var195 - var173;
                                    var var677: Int;
                                    var677 = var182 - var160;
                                    var var679: Int;
                                    var679 = (var676 < 0 ? -var676 : var676);
                                    var var681: Int;
                                    var681 = (var677 < 0 ? -var677 : var677);
                                    var var682: Bool;
                                    var682 = var679 > var681;
                                    if (var679 > var681) {
                                        var669 = var173;
                                        var670 = var160;
                                        var671 = var195;
                                        var672 = var182;
                                    }
                                    if (var671 < var669) {
                                        var var683: Int;
                                        var683 = var669;
                                        var669 = var671;
                                        var671 = var683;
                                        var var684: Int;
                                        var684 = var670;
                                        var670 = var672;
                                        var672 = var684;
                                    }
                                    var var685: Int;
                                    var685 = var671 - var669;
                                    var var686: Int;
                                    var686 = var672 - var670;
                                    var var690: Int;
                                    var690 = Math.floor((var672 - var670 < 0 ? -var686 : var686));
                                    var var694: Int;
                                    var694 = Math.floor(var685 / 2.0);
                                    var var695: Int;
                                    var695 = var670;
                                    var var696: Int;
                                    var696 = (var670 < var672 ? 1 : -1);
                                    var var697: Bool;
                                    var697 = true;
                                    if (var682) {
                                        var var700: Int;
                                        var700 = var671 + 1;
                                        for (var701 in var669...var700) {
                                            if (!var69(var695, var701)) {
                                                var697 = false;
                                                break;
                                            }
                                            var var704: Int;
                                            var704 = var694 - var690;
                                            var694 = var704;
                                            if (var704 < 0) {
                                                var695 += var696;
                                                var694 += var685;
                                            }
                                        }
                                    } else {
                                        var var710: Int;
                                        var710 = var671 + 1;
                                        for (var711 in var669...var710) {
                                            if (!var69(var711, var695)) {
                                                var697 = false;
                                                break;
                                            }
                                            var var714: Int;
                                            var714 = var694 - var690;
                                            var694 = var714;
                                            if (var714 < 0) {
                                                var695 += var696;
                                                var694 += var685;
                                            }
                                        }
                                    }
                                    var151 = var697;
                                } else {
                                    var151 = false;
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
                                var cx6: Int;
                                cx6 = this.cx;
                                var cx7: Float;
                                cx7 = this.cx;
                                var xr4: Float;
                                xr4 = this.xr;
                                var var727: Float;
                                var727 = cx7 + this.xr;
                                var eCx8: Int;
                                eCx8 = e.cx;
                                var eCx9: Float;
                                eCx9 = e.cx;
                                var eXr3: Float;
                                eXr3 = e.xr;
                                var var732: Float;
                                var732 = var727 - (eCx9 + e.xr);
                                var cy6: Int;
                                cy6 = this.cy;
                                var cy7: Float;
                                cy7 = this.cy;
                                var yr4: Float;
                                yr4 = this.yr;
                                var var736: Float;
                                var736 = cy7 + this.yr;
                                var hei4: Float;
                                hei4 = this.hei;
                                var var739: Float;
                                var739 = var736 - 0.020833333333333332 * this.hei;
                                var eCy8: Int;
                                eCy8 = e.cy;
                                var eCy9: Float;
                                eCy9 = e.cy;
                                var eYr3: Float;
                                eYr3 = e.yr;
                                var var743: Float;
                                var743 = eCy9 + e.yr;
                                var eHei2: Float;
                                eHei2 = e.hei;
                                var var745: Float;
                                var745 = var743 - 0.020833333333333332 * e.hei;
                                var722 = var732 * var732 + (var739 - var745) * (var739 - var745);
                            }
                            var720 = Math.sqrt(var722);
                        }
                        if (var720 <= 17.0) {
                            var var754: Int;
                            if (this._level == null) {
                                var754 = -1;
                            } else {
                                var var756: LevelMap;
                                if (this._level == null) {
                                    var756 = null;
                                } else {
                                    var756 = this._level.map;
                                }
                                var cx8: Int;
                                cx8 = this.cx;
                                var cy8: Int;
                                cy8 = this.cy;
                                var var769: Int;
                                if (cx8 >= 0 && cx8 < var756.wid && cy8 >= 0 && cy8 < var756.hei) {
                                    var wid16: Int;
                                    wid16 = var756.wid;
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
                                var var777: LevelMap;
                                if (e._level == null) {
                                    var777 = null;
                                } else {
                                    var777 = e._level.map;
                                }
                                var eCx10: Int;
                                eCx10 = e.cx;
                                var eCy10: Int;
                                eCy10 = e.cy;
                                var var790: Int;
                                if (eCx10 >= 0 && eCx10 < var777.wid && eCy10 >= 0 && eCy10 < var777.hei) {
                                    var wid17: Int;
                                    wid17 = var777.wid;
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
        var globalAlpha2: Float = tLight2.globalAlpha;
        var var808: Float = 0.95 + 0.05 * Math.sin(this.__uid + pr.Game.ME.ftime * 0.06) - this.tLight.globalAlpha;
        tLight2.globalAlpha = globalAlpha2 + var808 * 0.06;
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        if (this.opened) {
            return;
        }
        var var4: Room;
        if (this._level == null) {
            var4 = null;
        } else {
            var var6: LevelMap;
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var4 = var6.getRoomAt(this.cx, this.cy);
        }
        var rGroup2: Int = var4.rGroup;
        var verticalOffset: Int;
        var var41: LevelMap;
        switch (rGroup2) {
            case 47, 73:
            case 95:
                var hero: en.Hero = this._level.game.hero;
                if (hero != null) {
                    var var16: Room;
                    if (hero._level == null) {
                        var16 = null;
                    } else {
                        var var18: LevelMap;
                        if (hero._level == null) {
                            var18 = null;
                        } else {
                            var18 = hero._level.map;
                        }
                        var16 = var18.getRoomAt(hero.cx, hero.cy);
                    }
                    if (var16 != null) {
                        var var22: Room;
                        if (hero._level == null) {
                            var22 = null;
                        } else {
                            var var24: LevelMap;
                            if (hero._level == null) {
                                var24 = null;
                            } else {
                                var24 = hero._level.map;
                            }
                            var22 = var24.getRoomAt(hero.cx, hero.cy);
                        }
                        if (var22.rGroup != 87) {
                            var var31: Room;
                            if (hero._level == null) {
                                var31 = null;
                            } else {
                                var var33: LevelMap;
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
                if (this.isHeroShouldRevealTeleporter(verticalOffset)) {
                    this.open();
                    if (this._level == null) {
                        var41 = null;
                    } else {
                        var41 = this._level.map;
                    }
                    var41.revealRoomAt(this.cx, this.cy);
                }
                return;
            default:
                return;
        }
        verticalOffset = 4;
        if (this.isHeroShouldRevealTeleporter(verticalOffset)) {
            this.open();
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
            var var124: Bool;
            if (verticalOffset >= hero.cy - this.cy) {
                var var7: Room;
                if (hero._level == null) {
                    var7 = null;
                } else {
                    var var8: LevelMap;
                    if (hero._level == null) {
                        var8 = null;
                    } else {
                        var8 = hero._level.map;
                    }
                    var7 = var8.getRoomAt(hero.cx, hero.cy);
                }
                if (var7 != null) {
                    var var31: Int;
                    if (this._level == null) {
                        var31 = -1;
                    } else {
                        var var33: LevelMap;
                        if (this._level == null) {
                            var33 = null;
                        } else {
                            var33 = this._level.map;
                        }
                        var cx2: Int;
                        cx2 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        var var41: Int;
                        if (cx2 >= 0 && cx2 < var33.wid && cy2 >= 0 && cy2 < var33.hei) {
                            var41 = var33.cellToRoom[cx2 + cy2 * var33.wid];
                        } else {
                            var41 = -1;
                        }
                        var31 = var41;
                    }
                    var var46: Int;
                    if (hero._level == null) {
                        var46 = -1;
                    } else {
                        var var48: LevelMap;
                        if (hero._level == null) {
                            var48 = null;
                        } else {
                            var48 = hero._level.map;
                        }
                        var heroCx: Int;
                        heroCx = hero.cx;
                        var heroCy: Int;
                        heroCy = hero.cy;
                        var var60: Int;
                        if (heroCx >= 0 && heroCx < var48.wid && heroCy >= 0 && heroCy < var48.hei) {
                            var60 = var48.cellToRoom[heroCx + heroCy * var48.wid];
                        } else {
                            var60 = -1;
                        }
                        var46 = var60;
                    }
                    var var18: Bool;
                    if (var31 != var46) {
                        var var65: Room;
                        if (hero._level == null) {
                            var65 = null;
                        } else {
                            var var67: LevelMap;
                            if (hero._level == null) {
                                var67 = null;
                            } else {
                                var67 = hero._level.map;
                            }
                            var65 = var67.getRoomAt(hero.cx, hero.cy);
                        }
                        if (var65.parent != null) {
                            var var73: Room;
                            if (hero._level == null) {
                                var73 = null;
                            } else {
                                var var75: LevelMap;
                                if (hero._level == null) {
                                    var75 = null;
                                } else {
                                    var75 = hero._level.map;
                                }
                                var73 = var75.getRoomAt(hero.cx, hero.cy);
                            }
                            var var81: Int;
                            if (this._level == null) {
                                var81 = -1;
                            } else {
                                var var83: LevelMap;
                                if (this._level == null) {
                                    var83 = null;
                                } else {
                                    var83 = this._level.map;
                                }
                                var cx3: Int;
                                cx3 = this.cx;
                                var cy3: Int;
                                cy3 = this.cy;
                                var var95: Int;
                                if (cx3 >= 0 && cx3 < var83.wid && cy3 >= 0 && cy3 < var83.hei) {
                                    var95 = var83.cellToRoom[cx3 + cy3 * var83.wid];
                                } else {
                                    var95 = -1;
                                }
                                var81 = var95;
                            }
                            var18 = var73.parent.id == var81;
                        } else {
                            var18 = false;
                        }
                    } else {
                        var18 = true;
                    }
                    var var20: Bool;
                    if (!var18) {
                        var var101: Room;
                        if (hero._level == null) {
                            var101 = null;
                        } else {
                            var var103: LevelMap;
                            if (hero._level == null) {
                                var103 = null;
                            } else {
                                var103 = hero._level.map;
                            }
                            var101 = var103.getRoomAt(hero.cx, hero.cy);
                        }
                        if (var101.children != null) {
                            var var108: Room;
                            if (hero._level == null) {
                                var108 = null;
                            } else {
                                var var110: LevelMap;
                                if (hero._level == null) {
                                    var110 = null;
                                } else {
                                    var110 = hero._level.map;
                                }
                                var108 = var110.getRoomAt(hero.cx, hero.cy);
                            }
                            var children2: Array<Dynamic>;
                            children2 = var108.children;
                            var var116: Room;
                            if (this._level == null) {
                                var116 = null;
                            } else {
                                var var118: LevelMap;
                                if (this._level == null) {
                                    var118 = null;
                                } else {
                                    var118 = this._level.map;
                                }
                                var116 = var118.getRoomAt(this.cx, this.cy);
                            }
                            var20 = children2.indexOf(var116, null) > -1;
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = true;
                    }
                    var124 = var20;
                } else {
                    var124 = false;
                }
            } else {
                var124 = false;
            }
            if (var124) {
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
