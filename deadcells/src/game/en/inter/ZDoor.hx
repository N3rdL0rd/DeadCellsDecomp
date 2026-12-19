// This file has been completely decompiled.
package en.inter;

import cine.UseZDoor;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class ZDoor extends en.Interactive {
    public static var __eclids: Array<Int> = [3929, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ZDoor);

    public var destMap: LevelMap;
    public var linkId: Int;
    public var arrow: HSprite;
    public var clueIcon: HSprite;
    public var defLight: tool.EntityLight;
    public var backLayer: Int;
    public var lockZDoor: Bool;
    public var visited: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, lockZDoor: Bool = false) {
        this.backLayer = Const.DP_ROOM_WALLS;
        super(lvl, x, y);
        super.disableAllPhysics();
        this.destMap = destMap;
        this.linkId = linkId;
        this.lockZDoor = lockZDoor;
        this.hei = 96.0;
        this.activationPriority = 1.0;
        this.onScreenPadding = 200;
        super.setAffectS(31, 99999.0);
        var var13: LevelMap;
        if (this._level == null) {
            var13 = null;
        } else {
            var13 = this._level.map;
        }
        var var34: Int = this.cx + 3;
        var cy2: Int = this.cy;
        var var24: Bool;
        if (!(var34 < 0 || var34 >= var13.wid || cy2 < 0 || cy2 >= var13.hei || var13.collisions[var34 + cy2 * var13.wid] & 1 != 0)) {
            var var20: LevelMap;
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            var var51: Int = this.cx + 4;
            var cy3: Int = this.cy;
            var24 = var51 < 0 || var51 >= var20.wid || cy3 < 0 || cy3 >= var20.hei || var20.collisions[var51 + cy3 * var20.wid] & 1 != 0;
        } else {
            var24 = true;
        }
        if (var24) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            this.dir = -1;
        }
        this.visited = false;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.arrow != null) {
            var arrow2: HSprite = this.arrow;
            if (arrow2 != null && arrow2.parent != null) {
                arrow2.parent.removeChild(arrow2);
            }
            this.arrow = null;
        }
        if (this.clueIcon != null) {
            var clueIcon2: HSprite = this.clueIcon;
            if (clueIcon2 != null && clueIcon2.parent != null) {
                clueIcon2.parent.removeChild(clueIcon2);
            }
            this.clueIcon = null;
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        var cid: String = this.getClueIconId(true);
        var col: Int = (this.visited ? 14069897 : 16744448);
        if (cid == null && this._level.map.forcedBiome == "Castle") {
            var destMapForcedBiome: String = this.destMap.forcedBiome;
            if (destMapForcedBiome == null) {
                HUD.ME.minimap.track(this, col, "minimapExitVisited", null, null, null, null, null);
            } else {
                switch (destMapForcedBiome) {
                    case "CastleAlchemy":
                        HUD.ME.minimap.track(this, col, "minimapExitAlchemy", null, null, null, null, null);
                    case "CastleTorture":
                        HUD.ME.minimap.track(this, col, "minimapExitTorture", null, null, null, null, null);
                    case "CastleVegan":
                        HUD.ME.minimap.track(this, col, "minimapExitVegan", null, null, null, null, null);
                    default:
                        HUD.ME.minimap.track(this, col, "minimapExitVisited", null, null, null, null, null);
                }
            }
        } else {
            if (cid != null) {
                HUD.ME.minimap.track(this, col, cid, null, null, null, null, null);
            } else {
                HUD.ME.minimap.track(this, col, "minimapExitVisited", null, null, null, null, null);
            }
        }
    }

    public function getClueIconId(forMap: Bool): String {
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
        for (zl in var4.zLinks) {
            if (zl.id == this.linkId && zl.contentClue != null) {
                var var21: Int;
                var21 = Type.enumIndex(zl.contentClue);
                switch (var21) {
                    case 0:
                        return (forMap ? "minimapExitVisitedChest" : "minimapGoldChest");
                    case 1:
                        return (forMap ? "minimapExitVisitedCursedChest" : "minimapGoldChest");
                    case 2:
                        return (forMap ? "minimapExitVisitedShop" : "minimapMerchant");
                    case 3:
                        return (forMap ? "minimapExitVisitedKey" : "minimapKey");
                    case 4:
                        return (forMap ? "minimapExitVisited2" : "minimapExit");
                    case 5:
                        return (forMap ? "minimapTimedDoor" : "minimapTimedDoor");
                }
            }
        }
        return null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            this.backLayer = Const.DP_ROOM_BACK;
        }
        var slib2: SpriteLib = this._level.slib;
        var tname: String = (0 >= 0 && slib2.groups.exists("ZDoor") && (slib2.groups.get("ZDoor") : LibGroup).frames.length > 0 ? "ZDoor" : "exitDoor");
        if (this._level.map.forcedBiome == "Castle") {
            var destMapForcedBiome: String = this.destMap.forcedBiome;
            if (destMapForcedBiome != null) {
                switch (destMapForcedBiome) {
                    case "CastleAlchemy":
                        tname = "ZDoorAlchemy";
                    case "CastleTorture":
                        tname = "ZDoorTorture";
                    case "CastleVegan":
                        tname = "ZDoorVegan";
                }
            }
        }
        super.initSprite(this._level.slib, tname, 0.5, cast 1, this.backLayer, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var117: Null<Int> = 0;
        var var119: Null<Float> = 0.5;
        var var121: Null<Float> = 0.5;
        if (var121 == null) {
            var121 = 0.0;
        }
        if (var119 == null) {
            var119 = 0.0;
        }
        if (var117 == null) {
            var117 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiPointer", var117, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var119, Float);
        pivot2.centerFactorY = cast(var121, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.arrow = hSprite;
        this._level.scroller.addChildAt(this.arrow, Const.DP_ROOM_FRONT);
        var cid: String = this.getClueIconId(false);
        if (cid != null) {
            var var137: Null<Int> = 0;
            var var139: Null<Float> = 0.5;
            var var46: Null<Float> = 0.5;
            if (var46 == null) {
                var46 = 0.0;
            }
            if (var139 == null) {
                var139 = 0.0;
            }
            if (var137 == null) {
                var137 = 0;
            }
            var hSprite2: HSprite = new HSprite(Assets.gameElements, cid, var137, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var139, Float);
            pivot3.centerFactorY = cast(var46, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            this.clueIcon = hSprite2;
            this._level.scroller.addChildAt(this.clueIcon, Const.DP_ROOM_BACK);
            this.clueIcon.alpha = 0.4;
        }
        var glowColor: Null<Int> = this._level.lDisp.lmap.infos.props.zDoorColor;
        for (b in this._level.map.infos.specificSubBiome) {
            var id2: String;
            id2 = (b : Data.Level_specificSubBiome).biome.id;
            if (id2 == this.destMap.forcedBiome) {
                glowColor = b.zDoorColor;
                break;
            }
        }
        if (glowColor != null) {
            var var172: Int = cast(glowColor, Int);
            var var179: Float = (var172 >> 16 & 255) * 0.00392156862745098;
            var var184: Float = (var172 >> 8 & 255) * 0.00392156862745098;
            var var187: Float = (var172 & 255) * 0.00392156862745098;
            var var190: Float = (var172 >>> 24) * 0.00392156862745098;
            var var191: Float = var179 * 0.3;
            var var194: Float = var184 * 0.3;
            var var197: Float = var187 * 0.3;
            var var66: Float;
            if (var190 < 0.0) {
                var66 = 0.0;
            } else {
                if (var190 > 1.0) {
                    var66 = 1.0;
                } else {
                    var66 = var190;
                }
            }
            var var204: Int = Std.int(var66 * 255.0 + 0.499) << 24;
            var var70: Float;
            if (var191 < 0.0) {
                var70 = 0.0;
            } else {
                if (var191 > 1.0) {
                    var70 = 1.0;
                } else {
                    var70 = var191;
                }
            }
            var var209: Int = var204 | Std.int(var70 * 255.0 + 0.499) << 16;
            var var76: Float;
            if (var194 < 0.0) {
                var76 = 0.0;
            } else {
                if (var194 > 1.0) {
                    var76 = 1.0;
                } else {
                    var76 = var194;
                }
            }
            var var215: Int = var209 | Std.int(var76 * 255.0 + 0.499) << 8;
            var var81: Float;
            if (var197 < 0.0) {
                var81 = 0.0;
            } else {
                if (var197 > 1.0) {
                    var81 = 1.0;
                } else {
                    var81 = var197;
                }
            }
            var var220: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var220[0] = cast { inner: var215 | Std.int(var81 * 255.0 + 0.499) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var220);
            var glow: GlowKey = new GlowKey(colorsData);
            if ((cast this.spr.getShader(GlowKey) : GlowKey) != null) {
                this.spr.removeShader((cast this.spr.getShader(GlowKey) : GlowKey));
            }
            (cast this.spr.addShader(glow) : GlowKey);
        }
        var mapId: String = this._level.map.id;
        var var90: tool.EntityLight;
        switch (mapId) {
            case "Castle":
                var destMapForcedBiome3: String = this.destMap.forcedBiome;
                if (destMapForcedBiome3 == null) {
                    var90 = super.createConfLight("CastleZDoor");
                } else {
                    var90 = switch (destMapForcedBiome3) {
                        case "CastleAlchemy": super.createConfLight("CastleZDoorAlchemy");
                        case "CastleTorture": super.createConfLight("CastleZDoorTorture");
                        case "CastleVegan": super.createConfLight("CastleZDoorVegan");
                        default: super.createConfLight("CastleZDoor");
                    }
                }
            case "Cemetery":
                var90 = super.createConfLight("ZDoorCemetery");
            case "StiltVillage":
                var90 = super.createConfLight("ZDoorStilt");
            default:
                var destMapForcedBiome2: String = this.destMap.forcedBiome;
                if (destMapForcedBiome2 == null) {
                    var90 = super.createConfLight("ZDoorGeneric");
                } else {
                    var90 = switch (destMapForcedBiome2) {
                        case "CastleAlchemy": super.createConfLight("CastleZDoorAlchemy");
                        case "CastleTorture": super.createConfLight("CastleZDoorTorture");
                        case "CastleVegan": super.createConfLight("CastleZDoorVegan");
                        default: super.createConfLight("ZDoorGeneric");
                    }
                }
        }
        this.defLight = var90;
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        this.disposeGfx();
        this.initGfx();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.arrow != null) {
            var arrow2: HSprite = this.arrow;
            if (arrow2 != null && arrow2.parent != null) {
                arrow2.parent.removeChild(arrow2);
            }
            this.arrow = null;
        }
        if (this.clueIcon != null) {
            var clueIcon2: HSprite = this.clueIcon;
            if (clueIcon2 != null && clueIcon2.parent != null) {
                clueIcon2.parent.removeChild(clueIcon2);
            }
            this.clueIcon = null;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.clueIcon != null) {
            this.clueIcon.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.arrow != null) {
            this.arrow.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function onFocus(): Void {
        if (!this.lockZDoor && (!this._level.game.isBossRush() || this._level.map.id == "BossRushHUB" || !this._level.game.bossRush.hasBossRemaining(null))) {
            super.onFocus();
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Franchir", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.arrow != null) {
            var arrow2: HSprite = this.arrow;
            arrow2.posChanged = true;
            arrow2.x = (this.cx + this.xr) * 24.0;
            var arrow3: HSprite = this.arrow;
            var var80: Float = this.cy + this.yr;
            var var89: Float = Math.sin(pr.Game.ME.ftime * 0.1) * 12.0;
            arrow3.posChanged = true;
            arrow3.y = var80 * 24.0 - 82.0 - (var89 < 0.0 ? -var89 : var89);
            var arrow4: HSprite = this.arrow;
            arrow4.posChanged = true;
            arrow4.rotation = 1.57;
            var close: Bool = false;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var99: Float;
                if (e == null) {
                    var99 = 99999.0;
                } else {
                    var var101: Float;
                    if (e == null) {
                        var101 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = this.cx;
                        var cx3: Float;
                        cx3 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var106: Float;
                        var106 = cx3 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var110: Float;
                        var110 = var106 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var114: Float;
                        var114 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var116: Float;
                        var116 = var114 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var120: Float;
                        var120 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var123: Float;
                        var123 = var116 - (var120 - 0.020833333333333332 * e.hei);
                        var101 = var110 * var110 + var123 * var123;
                    }
                    var99 = Math.sqrt(var101);
                }
                var var157: Bool;
                if (var99 <= 5.0) {
                    var var32: Bool;
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var32 = false;
                    } else {
                        var var31: LevelMap;
                        if (this._level == null) {
                            var31 = null;
                        } else {
                            var31 = this._level.map;
                        }
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var31.wid && eCy3 >= 0 && eCy3 < var31.hei) {
                            var wid2: Int;
                            wid2 = var31.wid;
                            var32 = var31.collisions[eCx3 + eCy3 * var31.wid] & 1 != 0;
                        } else {
                            var32 = true;
                        }
                    }
                    if (var32) {
                        var eCx4: Int;
                        eCx4 = e.cx;
                        var var147: Int;
                        var147 = e.cx - 1;
                        var eCy4: Int;
                        eCy4 = e.cy;
                        var157 = super.sightCheckCase(var147, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var166: Int;
                        var166 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var var172: Float;
                        var172 = (cy5 + this.yr) * 24.0;
                        var hei3: Float;
                        hei3 = this.hei;
                        var var179: Int;
                        var179 = Std.int((var172 - this.hei * 0.5) / 24.0);
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var var188: Int;
                        var188 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var var194: Float;
                        var194 = (eCy6 + e.yr) * 24.0;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var var201: Int;
                        var201 = Std.int((var194 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var202: Int;
                            var202 = var166;
                            var var42: Int;
                            var42 = var179;
                            var var43: Int;
                            var43 = var188;
                            var var44: Int;
                            var44 = var201;
                            var var204: LevelMap;
                            if (this._level == null) {
                                var204 = null;
                            } else {
                                var204 = this._level.map;
                            }
                            var var35: LevelMap;
                            var var50: Bool;
                            if (var166 >= 0 && var166 < var204.wid && var179 >= 0 && var179 < var204.hei) {
                                var var223: Bool;
                                if (var166 >= 0 && var166 < var204.wid && var179 >= 0 && var179 < var204.hei) {
                                    var wid3: Int;
                                    wid3 = var204.wid;
                                    var223 = var204.collisions[var166 + var179 * var204.wid] & 1 != 0;
                                } else {
                                    var223 = true;
                                }
                                if (var223) {
                                    var wid5: Int;
                                    wid5 = var204.wid;
                                    if (var204.collisions[var166 + var179 * var204.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var35 = null;
                                            } else {
                                                var35 = this._level.map;
                                            }
                                            if (var166 >= 0 && var166 < var35.wid && var179 >= 0 && var179 < var35.hei) {
                                                if (var35.collisions[var166 + var179 * var35.wid] & 8 != 0) {
                                                    if (var166 < 0 || var166 >= var35.wid || var179 + 1 < 0 || var179 + 1 >= var35.hei || var35.collisions[var166 + (var179 + 1) * var35.wid] & 1 != 0) {
                                                        var50 = var166 >= 0 && var166 < var35.wid && var179 - 1 >= 0 && var179 - 1 < var35.hei && var35.collisions[var166 + (var179 - 1) * var35.wid] & 512 != 0;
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
                                } else {
                                    var50 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var35 = null;
                                    } else {
                                        var35 = this._level.map;
                                    }
                                    if (var166 >= 0 && var166 < var35.wid && var179 >= 0 && var179 < var35.hei) {
                                        if (var35.collisions[var166 + var179 * var35.wid] & 8 != 0) {
                                            if (var166 < 0 || var166 >= var35.wid || var179 + 1 < 0 || var179 + 1 >= var35.hei || var35.collisions[var166 + (var179 + 1) * var35.wid] & 1 != 0) {
                                                var50 = var166 >= 0 && var166 < var35.wid && var179 - 1 >= 0 && var179 - 1 < var35.hei && var35.collisions[var166 + (var179 - 1) * var35.wid] & 512 != 0;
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
                            }
                            var var52: Bool;
                            if (!var50) {
                                var var290: LevelMap;
                                if (this._level == null) {
                                    var290 = null;
                                } else {
                                    var290 = this._level.map;
                                }
                                var var292: Int;
                                var292 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var290.wid;
                                var var295: Int;
                                var295 = var166 + var179 * var290.wid;
                                if (var295 >= var290.fastSpots.length) {
                                    var52 = false;
                                } else {
                                    var var53: SpotFlags;
                                    var53 = var290.fastSpots[var295];
                                    if (var53 != null) {
                                        var var302: Int;
                                        if (var292 > 31) {
                                            var302 = var53.high;
                                        } else {
                                            var302 = var53.low;
                                        }
                                        var52 = var302 & 1 << var292 != 0;
                                    } else {
                                        var52 = false;
                                    }
                                }
                            } else {
                                var52 = true;
                            }
                            var var418: Bool;
                            if (var52) {
                                var var308: LevelMap;
                                if (this._level == null) {
                                    var308 = null;
                                } else {
                                    var308 = this._level.map;
                                }
                                var var48: LevelMap;
                                var var54: Bool;
                                if (var188 >= 0 && var188 < var308.wid && var201 >= 0 && var201 < var308.hei) {
                                    var var330: Bool;
                                    if (var188 >= 0 && var188 < var308.wid && var201 >= 0 && var201 < var308.hei) {
                                        var wid7: Int;
                                        wid7 = var308.wid;
                                        var330 = var308.collisions[var188 + var201 * var308.wid] & 1 != 0;
                                    } else {
                                        var330 = true;
                                    }
                                    if (var330) {
                                        var wid8: Int;
                                        wid8 = var308.wid;
                                        if (var308.collisions[var188 + var201 * var308.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var48 = null;
                                                } else {
                                                    var48 = this._level.map;
                                                }
                                                if (var188 >= 0 && var188 < var48.wid && var201 >= 0 && var201 < var48.hei) {
                                                    if (var48.collisions[var188 + var201 * var48.wid] & 8 != 0) {
                                                        if (var188 < 0 || var188 >= var48.wid || var201 + 1 < 0 || var201 + 1 >= var48.hei || var48.collisions[var188 + (var201 + 1) * var48.wid] & 1 != 0) {
                                                            var54 = var188 >= 0 && var188 < var48.wid && var201 - 1 >= 0 && var201 - 1 < var48.hei && var48.collisions[var188 + (var201 - 1) * var48.wid] & 512 != 0;
                                                        } else {
                                                            var54 = true;
                                                        }
                                                    } else {
                                                        var54 = false;
                                                    }
                                                } else {
                                                    var54 = false;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = true;
                                        }
                                    } else {
                                        var54 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var48 = null;
                                        } else {
                                            var48 = this._level.map;
                                        }
                                        if (var188 >= 0 && var188 < var48.wid && var201 >= 0 && var201 < var48.hei) {
                                            if (var48.collisions[var188 + var201 * var48.wid] & 8 != 0) {
                                                if (var188 < 0 || var188 >= var48.wid || var201 + 1 < 0 || var201 + 1 >= var48.hei || var48.collisions[var188 + (var201 + 1) * var48.wid] & 1 != 0) {
                                                    var54 = var188 >= 0 && var188 < var48.wid && var201 - 1 >= 0 && var201 - 1 < var48.hei && var48.collisions[var188 + (var201 - 1) * var48.wid] & 512 != 0;
                                                } else {
                                                    var54 = true;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                }
                                var var55: Bool;
                                if (!var54) {
                                    var var399: LevelMap;
                                    if (this._level == null) {
                                        var399 = null;
                                    } else {
                                        var399 = this._level.map;
                                    }
                                    var var401: Int;
                                    var401 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var399.wid;
                                    var var404: Int;
                                    var404 = var188 + var201 * var399.wid;
                                    if (var404 >= var399.fastSpots.length) {
                                        var55 = false;
                                    } else {
                                        var var409: SpotFlags;
                                        var409 = var399.fastSpots[var404];
                                        if (var409 != null) {
                                            var var413: Int;
                                            if (var401 > 31) {
                                                var413 = var409.high;
                                            } else {
                                                var413 = var409.low;
                                            }
                                            var55 = var413 & 1 << var401 != 0;
                                        } else {
                                            var55 = false;
                                        }
                                    }
                                } else {
                                    var55 = true;
                                }
                                var418 = !var55;
                            } else {
                                var418 = true;
                            }
                            if (var418) {
                                var157 = false;
                            } else {
                                var var421: Int;
                                var421 = var201 - var179;
                                var var422: Int;
                                var422 = var188 - var166;
                                var var424: Int;
                                var424 = (var421 < 0 ? -var421 : var421);
                                var var426: Int;
                                var426 = (var422 < 0 ? -var422 : var422);
                                var var427: Bool;
                                var427 = var424 > var426;
                                if (var424 > var426) {
                                    var202 = var179;
                                    var42 = var166;
                                    var43 = var201;
                                    var44 = var188;
                                }
                                if (var43 < var202) {
                                    var var428: Int;
                                    var428 = var202;
                                    var202 = var43;
                                    var43 = var428;
                                    var var429: Int;
                                    var429 = var42;
                                    var42 = var44;
                                    var44 = var429;
                                }
                                var var430: Int;
                                var430 = var43 - var202;
                                var var431: Int;
                                var431 = var44 - var42;
                                var var433: Int;
                                var433 = Math.floor((var44 - var42 < 0 ? -var431 : var431));
                                var var437: Int;
                                var437 = Math.floor(var430 / 2.0);
                                var var59: Int;
                                var59 = var42;
                                var var60: Int;
                                var60 = (var42 < var44 ? 1 : -1);
                                var var438: Bool;
                                var438 = true;
                                if (var427) {
                                    var var62: Int;
                                    var62 = var43 + 1;
                                    for (var439 in var202...var62) {
                                        var var441: LevelMap;
                                        if (this._level == null) {
                                            var441 = null;
                                        } else {
                                            var441 = this._level.map;
                                        }
                                        var var474: LevelMap;
                                        var var68: Bool;
                                        if (var59 >= 0 && var59 < var441.wid && var439 >= 0 && var439 < var441.hei) {
                                            var var460: Bool;
                                            if (var59 >= 0 && var59 < var441.wid && var439 >= 0 && var439 < var441.hei) {
                                                var wid4: Int;
                                                wid4 = var441.wid;
                                                var460 = var441.collisions[var59 + var439 * var441.wid] & 1 != 0;
                                            } else {
                                                var460 = true;
                                            }
                                            if (var460) {
                                                var wid10: Int;
                                                wid10 = var441.wid;
                                                if (var441.collisions[var59 + var439 * var441.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var474 = null;
                                                        } else {
                                                            var474 = this._level.map;
                                                        }
                                                        if (var59 >= 0 && var59 < var474.wid && var439 >= 0 && var439 < var474.hei) {
                                                            if (var474.collisions[var59 + var439 * var474.wid] & 8 != 0) {
                                                                if (var59 < 0 || var59 >= var474.wid || var439 + 1 < 0 || var439 + 1 >= var474.hei || var474.collisions[var59 + (var439 + 1) * var474.wid] & 1 != 0) {
                                                                    var68 = var59 >= 0 && var59 < var474.wid && var439 - 1 >= 0 && var439 - 1 < var474.hei && var474.collisions[var59 + (var439 - 1) * var474.wid] & 512 != 0;
                                                                } else {
                                                                    var68 = true;
                                                                }
                                                            } else {
                                                                var68 = false;
                                                            }
                                                        } else {
                                                            var68 = false;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = true;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var474 = null;
                                                } else {
                                                    var474 = this._level.map;
                                                }
                                                if (var59 >= 0 && var59 < var474.wid && var439 >= 0 && var439 < var474.hei) {
                                                    if (var474.collisions[var59 + var439 * var474.wid] & 8 != 0) {
                                                        if (var59 < 0 || var59 >= var474.wid || var439 + 1 < 0 || var439 + 1 >= var474.hei || var474.collisions[var59 + (var439 + 1) * var474.wid] & 1 != 0) {
                                                            var68 = var59 >= 0 && var59 < var474.wid && var439 - 1 >= 0 && var439 - 1 < var474.hei && var474.collisions[var59 + (var439 - 1) * var474.wid] & 512 != 0;
                                                        } else {
                                                            var68 = true;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        }
                                        var var70: Bool;
                                        if (!var68) {
                                            var var528: LevelMap;
                                            if (this._level == null) {
                                                var528 = null;
                                            } else {
                                                var528 = this._level.map;
                                            }
                                            var var530: Int;
                                            var530 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var528.wid;
                                            var var533: Int;
                                            var533 = var59 + var439 * var528.wid;
                                            if (var533 >= var528.fastSpots.length) {
                                                var70 = false;
                                            } else {
                                                var var538: SpotFlags;
                                                var538 = var528.fastSpots[var533];
                                                if (var538 != null) {
                                                    var var542: Int;
                                                    if (var530 > 31) {
                                                        var542 = var538.high;
                                                    } else {
                                                        var542 = var538.low;
                                                    }
                                                    var70 = var542 & 1 << var530 != 0;
                                                } else {
                                                    var70 = false;
                                                }
                                            }
                                        } else {
                                            var70 = true;
                                        }
                                        if (!var70) {
                                            var438 = false;
                                            break;
                                        }
                                        var var548: Int;
                                        var548 = var437 - var433;
                                        var437 = var548;
                                        if (var548 < 0) {
                                            var59 += var60;
                                            var437 += var430;
                                        }
                                    }
                                } else {
                                    var var554: Int;
                                    var554 = var43 + 1;
                                    for (var555 in var202...var554) {
                                        var var557: LevelMap;
                                        if (this._level == null) {
                                            var557 = null;
                                        } else {
                                            var557 = this._level.map;
                                        }
                                        var var593: LevelMap;
                                        var var648: Bool;
                                        if (var555 >= 0 && var555 < var557.wid && var59 >= 0 && var59 < var557.hei) {
                                            var var579: Bool;
                                            if (var555 >= 0 && var555 < var557.wid && var59 >= 0 && var59 < var557.hei) {
                                                var wid12: Int;
                                                wid12 = var557.wid;
                                                var579 = var557.collisions[var555 + var59 * var557.wid] & 1 != 0;
                                            } else {
                                                var579 = true;
                                            }
                                            if (var579) {
                                                var wid13: Int;
                                                wid13 = var557.wid;
                                                if (var557.collisions[var555 + var59 * var557.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var593 = null;
                                                        } else {
                                                            var593 = this._level.map;
                                                        }
                                                        if (var555 >= 0 && var555 < var593.wid && var59 >= 0 && var59 < var593.hei) {
                                                            if (var593.collisions[var555 + var59 * var593.wid] & 8 != 0) {
                                                                if (var555 < 0 || var555 >= var593.wid || var59 + 1 < 0 || var59 + 1 >= var593.hei || var593.collisions[var555 + (var59 + 1) * var593.wid] & 1 != 0) {
                                                                    var648 = var555 >= 0 && var555 < var593.wid && var59 - 1 >= 0 && var59 - 1 < var593.hei && var593.collisions[var555 + (var59 - 1) * var593.wid] & 512 != 0;
                                                                } else {
                                                                    var648 = true;
                                                                }
                                                            } else {
                                                                var648 = false;
                                                            }
                                                        } else {
                                                            var648 = false;
                                                        }
                                                    } else {
                                                        var648 = false;
                                                    }
                                                } else {
                                                    var648 = true;
                                                }
                                            } else {
                                                var648 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var593 = null;
                                                } else {
                                                    var593 = this._level.map;
                                                }
                                                if (var555 >= 0 && var555 < var593.wid && var59 >= 0 && var59 < var593.hei) {
                                                    if (var593.collisions[var555 + var59 * var593.wid] & 8 != 0) {
                                                        if (var555 < 0 || var555 >= var593.wid || var59 + 1 < 0 || var59 + 1 >= var593.hei || var593.collisions[var555 + (var59 + 1) * var593.wid] & 1 != 0) {
                                                            var648 = var555 >= 0 && var555 < var593.wid && var59 - 1 >= 0 && var59 - 1 < var593.hei && var593.collisions[var555 + (var59 - 1) * var593.wid] & 512 != 0;
                                                        } else {
                                                            var648 = true;
                                                        }
                                                    } else {
                                                        var648 = false;
                                                    }
                                                } else {
                                                    var648 = false;
                                                }
                                            } else {
                                                var648 = false;
                                            }
                                        }
                                        var var658: Bool;
                                        if (!var648) {
                                            var var650: LevelMap;
                                            if (this._level == null) {
                                                var650 = null;
                                            } else {
                                                var650 = this._level.map;
                                            }
                                            var var652: Int;
                                            var652 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var650.wid;
                                            var var655: Int;
                                            var655 = var555 + var59 * var650.wid;
                                            if (var655 >= var650.fastSpots.length) {
                                                var658 = false;
                                            } else {
                                                var var661: SpotFlags;
                                                var661 = var650.fastSpots[var655];
                                                if (var661 != null) {
                                                    var var665: Int;
                                                    if (var652 > 31) {
                                                        var665 = var661.high;
                                                    } else {
                                                        var665 = var661.low;
                                                    }
                                                    var658 = var665 & 1 << var652 != 0;
                                                } else {
                                                    var658 = false;
                                                }
                                            }
                                        } else {
                                            var658 = true;
                                        }
                                        if (!var658) {
                                            var438 = false;
                                            break;
                                        }
                                        var var671: Int;
                                        var671 = var437 - var433;
                                        var437 = var671;
                                        if (var671 < 0) {
                                            var59 += var60;
                                            var437 += var430;
                                        }
                                    }
                                }
                                var157 = var438;
                            }
                        } else {
                            var var675: Int;
                            var675 = var166;
                            var var676: Int;
                            var676 = var179;
                            var var677: Int;
                            var677 = var188;
                            var var678: Int;
                            var678 = var201;
                            var var71: ((Int, Int) -> Bool);
                            if (false) {
                                var71 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var71 = this.isPositionEmpty;
                            }
                            if (var71(var166, var179) && var71(var188, var201)) {
                                var var682: Int;
                                var682 = var201 - var179;
                                var var683: Int;
                                var683 = var188 - var166;
                                var var685: Int;
                                var685 = (var682 < 0 ? -var682 : var682);
                                var var687: Int;
                                var687 = (var683 < 0 ? -var683 : var683);
                                var var688: Bool;
                                var688 = var685 > var687;
                                if (var685 > var687) {
                                    var675 = var179;
                                    var676 = var166;
                                    var677 = var201;
                                    var678 = var188;
                                }
                                if (var677 < var675) {
                                    var var689: Int;
                                    var689 = var675;
                                    var675 = var677;
                                    var677 = var689;
                                    var var690: Int;
                                    var690 = var676;
                                    var676 = var678;
                                    var678 = var690;
                                }
                                var var691: Int;
                                var691 = var677 - var675;
                                var var692: Int;
                                var692 = var678 - var676;
                                var var696: Int;
                                var696 = Math.floor((var678 - var676 < 0 ? -var692 : var692));
                                var var700: Int;
                                var700 = Math.floor(var691 / 2.0);
                                var var701: Int;
                                var701 = var676;
                                var var702: Int;
                                var702 = (var676 < var678 ? 1 : -1);
                                var var703: Bool;
                                var703 = true;
                                if (var688) {
                                    var var706: Int;
                                    var706 = var677 + 1;
                                    for (var707 in var675...var706) {
                                        if (!var71(var701, var707)) {
                                            var703 = false;
                                            break;
                                        }
                                        var var710: Int;
                                        var710 = var700 - var696;
                                        var700 = var710;
                                        if (var710 < 0) {
                                            var701 += var702;
                                            var700 += var691;
                                        }
                                    }
                                } else {
                                    var var716: Int;
                                    var716 = var677 + 1;
                                    for (var717 in var675...var716) {
                                        if (!var71(var717, var701)) {
                                            var703 = false;
                                            break;
                                        }
                                        var var720: Int;
                                        var720 = var700 - var696;
                                        var700 = var720;
                                        if (var720 < 0) {
                                            var701 += var702;
                                            var700 += var691;
                                        }
                                    }
                                }
                                var157 = var703;
                            } else {
                                var157 = false;
                            }
                        }
                    }
                } else {
                    var157 = false;
                }
                if (var157) {
                    close = true;
                    break;
                }
            }
            var arrow5: HSprite = this.arrow;
            var alpha2: Float = arrow5.alpha;
            var var728: Int = (close ? 1 : 0);
            var arrowAlpha: Float = this.arrow.alpha;
            arrow5.alpha = alpha2 + (var728 - arrowAlpha) * 0.1;
        }
        if (this.clueIcon != null) {
            var clueIcon2: HSprite = this.clueIcon;
            clueIcon2.posChanged = true;
            clueIcon2.x = (this.cx + this.xr) * 24.0 + 44 * this.dir;
            var clueIcon3: HSprite = this.clueIcon;
            clueIcon3.posChanged = true;
            clueIcon3.y = (this.cy + this.yr) * 24.0 - 56.0;
        }
    }

    public function enter(h: en.Hero): Void {
        new UseZDoor(h, this, function() {
            cine.LevelTransition.gotoSub(this.destMap, this.linkId);
        });
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var24: Bool;
        if (!this.lockZDoor && (!this._level.game.isBossRush() || this._level.map.id == "BossRushHUB" || !this._level.game.bossRush.hasBossRemaining(null)) && super.canBeActivated(by)) {
            if (by._level != null) {
                var var37: LevelMap;
                if (by._level == null) {
                    var37 = null;
                } else {
                    var37 = by._level.map;
                }
                if (var37 != null) {
                    var var40: LevelMap;
                    if (by._level == null) {
                        var40 = null;
                    } else {
                        var40 = by._level.map;
                    }
                    var byCx: Int;
                    byCx = by.cx;
                    var var42: Int;
                    var42 = by.cy + 1;
                    var var66: LevelMap;
                    var var68: Int;
                    var var69: Int;
                    if (byCx < 0 || byCx >= var40.wid || var42 < 0 || var42 >= var40.hei || var40.collisions[byCx + var42 * var40.wid] & 1 != 0) {
                        var byYr: Float;
                        byYr = by.yr;
                        var var14: LevelMap;
                        if (by._level == null) {
                            var14 = null;
                        } else {
                            var14 = by._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var14.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr && by.dy == 0.0) {
                            var24 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var66 = null;
                                } else {
                                    var66 = by._level.map;
                                }
                                var68 = by.cx;
                                var69 = by.cy;
                                var24 = var68 >= 0 && var68 < var66.wid && var69 >= 0 && var69 < var66.hei && var66.collisions[var68 + var69 * var66.wid] & 512 != 0;
                            } else {
                                var24 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var66 = null;
                            } else {
                                var66 = by._level.map;
                            }
                            var68 = by.cx;
                            var69 = by.cy;
                            var24 = var68 >= 0 && var68 < var66.wid && var69 >= 0 && var69 < var66.hei && var66.collisions[var68 + var69 * var66.wid] & 512 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    var24 = false;
                }
            } else {
                var24 = false;
            }
        } else {
            var24 = false;
        }
        if (var24) {
            return !by.cd.fastCheck.exists(1128267776);
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.visited = true;
        this.minimapTracking();
        by.cancelMainSkills(null);
        by.cancelVelocities();
        this.enter(by);
        if (this._level.game.isTraining() && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo")) {
            by.fullHeal();
            for (mob in (cast pr.Level.inlineL41(by._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                if (mob._infos.id == "Scarecrow") {
                    continue;
                }
                mob.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ZDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ZDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.destMap);
        var linkId2: Int = this.linkId;
        if (linkId2 >= 0 && linkId2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = linkId2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), linkId2);
            @:privateAccess out4.pos += 4;
        }
        var var37: Int = (this.visited ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var37;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("destMap");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.LevelMap"));
        schema.fieldsNames.push("linkId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("visited");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ZDoor.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.backLayer = Const.DP_ROOM_WALLS;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.destMap = (cast __ctx.getRef(LevelMap, LevelMap.__clid) : LevelMap);
        var var14: Int = __ctx.input.get(__ctx.inPos++);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.linkId = var14;
        this.visited = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
