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
        var var13: LevelMap = (this._level == null ? null : this._level.map);
        var var34: Int = this.cx + 3;
        var cy2: Int = this.cy;
        var var24: Bool;
        if (!(var13.hasColl(var34, cy2))) {
            var var20: LevelMap = (this._level == null ? null : this._level.map);
            var var51: Int = this.cx + 4;
            var cy3: Int = this.cy;
            var24 = var20.hasColl(var51, cy3);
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
            var var6: LevelMap = (this._level == null ? null : this._level.map);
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
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiPointer", var117);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var119, Float);
        pivot2.centerFactorY = cast(var121, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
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
            var hSprite2: HSprite = new HSprite(Assets.gameElements, cid, var137);
            if (__dcNp != null) {
                __dcNp.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var139, Float);
            pivot3.centerFactorY = cast(var46, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (__dcNs != null) {
                hSprite2.smooth = __dcNs;
            }
            this.clueIcon = hSprite2;
            this._level.scroller.addChildAt(this.clueIcon, Const.DP_ROOM_BACK);
            this.clueIcon.alpha = 0.4;
        }
        var glowColor: Null<Int> = this._level.lDisp.lmap.infos.props.zDoorColor;
        for (b in this._level.map.infos.specificSubBiome) {
            var id2: String;
            id2 = (cast b : Data.Level_specificSubBiome).biome.id;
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
                    var tr0Var165: LevelMap;
                    var tr0Var27: LevelMap;
                    var tr0Var251: LevelMap;
                    var tr0Var267: LevelMap;
                    var tr0Var40: LevelMap;
                    var tr0Var358: LevelMap;
                    var tr0Var390: Int;
                    var tr0Var651: Int;
                    var tr0RtFlag0:Bool = false;
                    var tr0RtLimit0:Null<Int> = null;
                    var tr0RtOwner0:Entity = this;
                    var tr0Var24: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var tr0Var22: LevelMap = (this._level == null ? null : this._level.map);
                        var tr0HCx: Int = e.cx;
                        var tr0HCy: Int = e.cy;
                        tr0Var24 = tr0Var22.hasColl(tr0HCx, tr0HCy);
                    } else {
                        tr0Var24 = false;
                    }
                    if (tr0Var24) {
                        var157 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0RtLimit0 != null) {
                            var tr0Var163: Int = tr0Var132;
                            var tr0Var34: Int = tr0Var140;
                            var tr0Var35: Int = tr0Var149;
                            var tr0Var36: Int = tr0Var162;
                            if ((this : Entity)._level == null) {
                                tr0Var165 = null;
                            } else {
                                tr0Var165 = (this : Entity)._level.map;
                            }
                            var tr0Var42: Bool;
                            if (!(tr0Var132 >= 0 && tr0Var132 < tr0Var165.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var165.hei) || tr0Var165.hasColl(tr0Var132, tr0Var140) && tr0Var165.collisions[tr0Var132 + tr0Var140 * tr0Var165.wid] & 4 == 0) {
                                if (tr0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var27 = null;
                                    } else {
                                        tr0Var27 = (this : Entity)._level.map;
                                    }
                                    if (tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var27.hei) {
                                        if (tr0Var27.collisions[tr0Var132 + tr0Var140 * tr0Var27.wid] & 8 != 0) {
                                            if (tr0Var27.hasColl(tr0Var132, tr0Var140 + 1)) {
                                                var tr0RtIndex = tr0Var140 - 1;
                                                tr0Var42 = tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var27.hei && tr0Var27.collisions[tr0Var132 + (tr0RtIndex) * tr0Var27.wid] & 512 != 0;
                                            } else {
                                                tr0Var42 = true;
                                            }
                                        } else {
                                            tr0Var42 = false;
                                        }
                                    } else {
                                        tr0Var42 = false;
                                    }
                                } else {
                                    tr0Var42 = false;
                                }
                            } else {
                                tr0Var42 = true;
                            }
                            var tr0Var45: Bool;
                            if (!tr0Var42) {
                                if ((this : Entity)._level == null) {
                                    tr0Var251 = null;
                                } else {
                                    tr0Var251 = (this : Entity)._level.map;
                                }
                                var tr0Var253: Int = cast(tr0RtLimit0, Int);
                                var tr0Var256: Int = tr0Var132 + tr0Var140 * tr0Var251.wid;
                                if (tr0Var256 >= tr0Var251.fastSpots.length) {
                                    tr0Var45 = false;
                                } else {
                                    var tr0Var46: SpotFlags = tr0Var251.fastSpots[tr0Var256];
                                    if (tr0Var46 != null && (tr0Var253 > 31 ? tr0Var46.high : tr0Var46.low) & 1 << tr0Var253 != 0) { tr0Var45 = true; } else { tr0Var45 = false; }
                                }
                            } else {
                                tr0Var45 = true;
                            }
                            var tr0Var377: Bool;
                            if (tr0Var45) {
                                if ((this : Entity)._level == null) {
                                    tr0Var267 = null;
                                } else {
                                    tr0Var267 = (this : Entity)._level.map;
                                }
                                var tr0Var49: Bool;
                                if (!(tr0Var149 >= 0 && tr0Var149 < tr0Var267.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var267.hei) || tr0Var267.hasColl(tr0Var149, tr0Var162) && tr0Var267.collisions[tr0Var149 + tr0Var162 * tr0Var267.wid] & 4 == 0) {
                                    if (tr0RtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0Var40 = null;
                                        } else {
                                            tr0Var40 = (this : Entity)._level.map;
                                        }
                                        if (tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var40.hei) {
                                            if (tr0Var40.collisions[tr0Var149 + tr0Var162 * tr0Var40.wid] & 8 != 0) {
                                                if (tr0Var40.hasColl(tr0Var149, tr0Var162 + 1)) {
                                                    var tr0RtIndex = tr0Var162 - 1;
                                                    tr0Var49 = tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var40.hei && tr0Var40.collisions[tr0Var149 + (tr0RtIndex) * tr0Var40.wid] & 512 != 0;
                                                } else {
                                                    tr0Var49 = true;
                                                }
                                            } else {
                                                tr0Var49 = false;
                                            }
                                        } else {
                                            tr0Var49 = false;
                                        }
                                    } else {
                                        tr0Var49 = false;
                                    }
                                } else {
                                    tr0Var49 = true;
                                }
                                var tr0Var50: Bool;
                                if (!tr0Var49) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var358 = null;
                                    } else {
                                        tr0Var358 = (this : Entity)._level.map;
                                    }
                                    var tr0Var360: Int = cast(tr0RtLimit0, Int);
                                    var tr0Var363: Int = tr0Var149 + tr0Var162 * tr0Var358.wid;
                                    if (tr0Var363 >= tr0Var358.fastSpots.length) {
                                        tr0Var50 = false;
                                    } else {
                                        var tr0Var368: SpotFlags = tr0Var358.fastSpots[tr0Var363];
                                        if (tr0Var368 != null && (tr0Var360 > 31 ? tr0Var368.high : tr0Var368.low) & 1 << tr0Var360 != 0) { tr0Var50 = true; } else { tr0Var50 = false; }
                                    }
                                } else {
                                    tr0Var50 = true;
                                }
                                tr0Var377 = !tr0Var50;
                            } else {
                                tr0Var377 = true;
                            }
                            if (tr0Var377) {
                                var157 = false;
                            } else {
                                var tr0Var380: Int = tr0Var162 - tr0Var140;
                                var tr0Var381: Int = tr0Var149 - tr0Var132;
                                var tr0Var383: Int = (tr0Var380 < 0 ? -tr0Var380 : tr0Var380);
                                var tr0Var385: Int = (tr0Var381 < 0 ? -tr0Var381 : tr0Var381);
                                var tr0Var386: Bool = tr0Var383 > tr0Var385;
                                if (tr0Var386) {
                                    tr0Var163 = tr0Var140;
                                    tr0Var34 = tr0Var132;
                                    tr0Var35 = tr0Var162;
                                    tr0Var36 = tr0Var149;
                                }
                                if (tr0Var35 < tr0Var163) {
                                    var tr0Var387: Int = tr0Var163;
                                    tr0Var163 = tr0Var35;
                                    tr0Var35 = tr0Var387;
                                    var tr0Var388: Int = tr0Var34;
                                    tr0Var34 = tr0Var36;
                                    tr0Var36 = tr0Var388;
                                }
                                var tr0Var389: Int = tr0Var35 - tr0Var163;
                                var tr0Var390: Int = tr0Var36 - tr0Var34;
                                var tr0Var392T: Int = (tr0Var390 < 0 ? -tr0Var390 : tr0Var390);
                                var tr0Var392: Int = Math.floor(tr0Var392T);
                                var tr0Var396: Int = Math.floor(tr0Var389 / 2.0);
                                var tr0Var54: Int = tr0Var34;
                                var tr0Var55: Int = (tr0Var34 < tr0Var36 ? 1 : -1);
                                var tr0Var397: Bool = true;
                                if (tr0Var386) {
                                    for (tr0Var398 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var400: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var63: Bool;
                                        if (!(tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei) || (tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei ? tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 1 != 0 : true) && tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var433: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var433.hei) {
                                                    if (tr0Var433.collisions[tr0Var54 + tr0Var398 * tr0Var433.wid] & 8 != 0) {
                                                        if (tr0Var433.hasColl(tr0Var54, tr0Var398 + 1)) {
                                                            var tr0RtIndex = tr0Var398 - 1;
                                                            tr0Var63 = tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var433.hei && tr0Var433.collisions[tr0Var54 + (tr0RtIndex) * tr0Var433.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var63 = true;
                                                        }
                                                    } else {
                                                        tr0Var63 = false;
                                                    }
                                                } else {
                                                    tr0Var63 = false;
                                                }
                                            } else {
                                                tr0Var63 = false;
                                            }
                                        } else {
                                            tr0Var63 = true;
                                        }
                                        var tr0Var65: Bool;
                                        if (!tr0Var63) {
                                            var tr0Var487: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var489: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var492: Int = tr0Var54 + tr0Var398 * tr0Var487.wid;
                                            if (tr0Var492 >= tr0Var487.fastSpots.length) {
                                                tr0Var65 = false;
                                            } else {
                                                var tr0Var497: SpotFlags = tr0Var487.fastSpots[tr0Var492];
                                                if (tr0Var497 != null && (tr0Var489 > 31 ? tr0Var497.high : tr0Var497.low) & 1 << tr0Var489 != 0) { tr0Var65 = true; } else { tr0Var65 = false; }
                                            }
                                        } else {
                                            tr0Var65 = true;
                                        }
                                        if (!tr0Var65) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                } else {
                                    for (tr0Var514 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var516: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var607: Bool;
                                        if (!(tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei) || (tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei ? tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 1 != 0 : true) && tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var552: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var552.hei) {
                                                    if (tr0Var552.collisions[tr0Var514 + tr0Var54 * tr0Var552.wid] & 8 != 0) {
                                                        if (tr0Var552.hasColl(tr0Var514, tr0Var54 + 1)) {
                                                            var tr0RtIndex = tr0Var54 - 1;
                                                            tr0Var607 = tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var552.hei && tr0Var552.collisions[tr0Var514 + (tr0RtIndex) * tr0Var552.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var607 = true;
                                                        }
                                                    } else {
                                                        tr0Var607 = false;
                                                    }
                                                } else {
                                                    tr0Var607 = false;
                                                }
                                            } else {
                                                tr0Var607 = false;
                                            }
                                        } else {
                                            tr0Var607 = true;
                                        }
                                        var tr0Var617: Bool;
                                        if (!tr0Var607) {
                                            var tr0Var609: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var611: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var614: Int = tr0Var514 + tr0Var54 * tr0Var609.wid;
                                            if (tr0Var614 >= tr0Var609.fastSpots.length) {
                                                tr0Var617 = false;
                                            } else {
                                                var tr0Var620: SpotFlags = tr0Var609.fastSpots[tr0Var614];
                                                if (tr0Var620 != null && (tr0Var611 > 31 ? tr0Var620.high : tr0Var620.low) & 1 << tr0Var611 != 0) { tr0Var617 = true; } else { tr0Var617 = false; }
                                            }
                                        } else {
                                            tr0Var617 = true;
                                        }
                                        if (!tr0Var617) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                }
                                var157 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                var157 = false;
                            } else {
                                var tr0Var641: Int = tr0Var162 - tr0Var140;
                                var tr0Var642: Int = tr0Var149 - tr0Var132;
                                var tr0Var644: Int = (tr0Var641 < 0 ? -tr0Var641 : tr0Var641);
                                var tr0Var646: Int = (tr0Var642 < 0 ? -tr0Var642 : tr0Var642);
                                var tr0Var647: Bool = tr0Var644 > tr0Var646;
                                if (tr0Var647) {
                                    tr0Var634 = tr0Var140;
                                    tr0Var635 = tr0Var132;
                                    tr0Var636 = tr0Var162;
                                    tr0Var637 = tr0Var149;
                                }
                                if (tr0Var636 < tr0Var634) {
                                    var tr0Var648: Int = tr0Var634;
                                    tr0Var634 = tr0Var636;
                                    tr0Var636 = tr0Var648;
                                    var tr0Var649: Int = tr0Var635;
                                    tr0Var635 = tr0Var637;
                                    tr0Var637 = tr0Var649;
                                }
                                var tr0Var650: Int = tr0Var636 - tr0Var634;
                                var tr0Var651: Int = tr0Var637 - tr0Var635;
                                var tr0Var655T: Int = (tr0Var651 < 0 ? -tr0Var651 : tr0Var651);
                                var tr0Var655: Int = Math.floor(tr0Var655T);
                                var tr0Var659: Int = Math.floor(tr0Var650 / 2.0);
                                var tr0Var660: Int = tr0Var635;
                                var tr0Var661: Int = (tr0Var635 < tr0Var637 ? 1 : -1);
                                var tr0Var662: Bool = true;
                                if (tr0Var647) {
                                    for (tr0Var666 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var660, tr0Var666)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                } else {
                                    for (tr0Var676 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var676, tr0Var660)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                }
                                var157 = tr0Var662;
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
                var var37: LevelMap = (by._level == null ? null : by._level.map);
                if (var37 != null) {
                    var var40: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var var42: Int;
                    var42 = by.cy + 1;
                    var var66: LevelMap;
                    var var68: Int;
                    var var69: Int;
                    if ((var40.hasColl(byCx, var42)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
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
