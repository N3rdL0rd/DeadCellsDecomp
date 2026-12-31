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

    @:s public var destMap: LevelMap;
    @:s public var linkId: Int;
    public var arrow: HSprite;
    public var clueIcon: HSprite;
    public var defLight: tool.EntityLight;
    public var backLayer: Int = Const.DP_ROOM_WALLS;
    public var lockZDoor: Bool;
    @:s public var visited: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, lockZDoor: Bool = false) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.destMap = destMap;
        this.linkId = linkId;
        this.lockZDoor = lockZDoor;
        this.hei = 96.0;
        this.activationPriority = 1.0;
        this.onScreenPadding = 200;
        super.setAffectS(31, 99999.0);
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Int = this.cx + 3;
        var cy2: Int = this.cy;
        var hasColl: Bool;
        if (!(levelMap.hasColl(n, cy2))) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            var n2: Int = this.cx + 4;
            var cy3: Int = this.cy;
            hasColl = levelMap2.hasColl(n2, cy3);
        } else {
            hasColl = true;
        }
        if (hasColl) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            @:bypassAccessor this.dir = -1;
        }
        this.visited = false;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.arrow != null) {
            var arrow: HSprite = this.arrow;
            if (arrow != null && arrow.parent != null) {
                arrow.parent.removeChild(arrow);
            }
            this.arrow = null;
        }
        if (this.clueIcon != null) {
            var clueIcon: HSprite = this.clueIcon;
            if (clueIcon != null && clueIcon.parent != null) {
                clueIcon.parent.removeChild(clueIcon);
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
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        for (zl in roomAt.zLinks) {
            if (zl.id == this.linkId && zl.contentClue != null) {
                var enumIndex: Int;
                enumIndex = Type.enumIndex(zl.contentClue);
                switch (enumIndex) {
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
        var slib: SpriteLib = this._level.slib;
        var frame: Int = 0;
        var tname: String = (frame >= 0 && slib.groups.exists("ZDoor") && (slib.groups.get("ZDoor") : LibGroup).frames.length > frame ? "ZDoor" : "exitDoor");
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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var smooth121: Null<Bool> = null;
        var parent121: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiPointer", n);
        if (parent121 != null) {
            parent121.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth121 != null) {
            hSprite.smooth = smooth121;
        }
        this.arrow = hSprite;
        this._level.scroller.addChildAt(this.arrow, Const.DP_ROOM_FRONT);
        var cid: String = this.getClueIconId(false);
        if (cid != null) {
            var n2: Null<Int> = 0;
            var centerFactorX2: Null<Float> = 0.5;
            var centerFactorY2: Null<Float> = 0.5;
            var smooth46: Null<Bool> = null;
            var parent46: h2d.Object = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            var hSprite2: HSprite = new HSprite(Assets.gameElements, cid, n2);
            if (parent46 != null) {
                parent46.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(centerFactorX2, Float);
            pivot3.centerFactorY = cast(centerFactorY2, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (smooth46 != null) {
                hSprite2.smooth = smooth46;
            }
            this.clueIcon = hSprite2;
            this._level.scroller.addChildAt(this.clueIcon, Const.DP_ROOM_BACK);
            this.clueIcon.alpha = 0.4;
        }
        var glowColor: Null<Int> = this._level.lDisp.lmap.infos.props.zDoorColor;
        var subBiomes: Array<{ var biome: String; var zDoorColor: Int; }> = cast this._level.map.infos.specificSubBiome;
        var index: Int = 0;
        while (index < subBiomes.length) {
            var b = subBiomes[index++];
            if ((cast b : Data.Level_specificSubBiome).biome.id == this.destMap.forcedBiome) {
                glowColor = b.zDoorColor;
                break;
            }
        }
        if (glowColor != null) {
            var glowColor2: Int = cast(glowColor, Int);
            var shared0_00392156862745098: Float = 0.00392156862745098;
            var value: Float = (glowColor2 >> 16 & 255) * shared0_00392156862745098;
            var value2: Float = (glowColor2 >> 8 & 255) * shared0_00392156862745098;
            var value3: Float = (glowColor2 & 255) * shared0_00392156862745098;
            var value4: Float = (glowColor2 >>> 24) * shared0_00392156862745098;
            value *= 0.3;
            value2 *= 0.3;
            value3 *= 0.3;
            var color: Int = (((Std.int(({ var lo: Float = 0.0; var hi: Float = 1.0; var x: Float; if (value4 < lo) x = lo; else if (value4 > hi) x = hi; else x = value4; x; }) * 255.0 + 0.499) << 24) | Std.int(({ var lo: Float = 0.0; var hi: Float = 1.0; var x: Float; if (value < lo) x = lo; else if (value > hi) x = hi; else x = value; x; }) * 255.0 + 0.499) << 16) | Std.int(({ var lo: Float = 0.0; var hi: Float = 1.0; var x: Float; if (value2 < lo) x = lo; else if (value2 > hi) x = hi; else x = value2; x; }) * 255.0 + 0.499) << 8);
            var blue: Float = ({ var lo: Float = 0.0; var hi: Float = 1.0; var x: Float; if (value3 < lo) x = lo; else if (value3 > hi) x = hi; else x = value3; x; }) * 255.0 + 0.499;
            var glowParams: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: color | Std.int(blue) }];
            var glow: GlowKey = new GlowKey(cast glowParams);
            if ((cast this.spr.getShader(GlowKey) : GlowKey) != null) {
                this.spr.removeShader(((cast this.spr.getShader(GlowKey) : GlowKey)));
            }
            (cast this.spr.addShader(glow) : GlowKey);
        }
        var confLight: tool.EntityLight;
        switch (this._level.map.id) {
            case "Castle":
            var destMapForcedBiome3: String = this.destMap.forcedBiome;
            if (destMapForcedBiome3 == null) {
                confLight = super.createConfLight("CastleZDoor");
            } else {
                confLight = switch (destMapForcedBiome3) {
                    case "CastleAlchemy": super.createConfLight("CastleZDoorAlchemy");
                    case "CastleTorture": super.createConfLight("CastleZDoorTorture");
                    case "CastleVegan": super.createConfLight("CastleZDoorVegan");
                    default: super.createConfLight("CastleZDoor");
                }
            }
            case "Cemetery":
            confLight = super.createConfLight("ZDoorCemetery");
            case "StiltVillage":
            confLight = super.createConfLight("ZDoorStilt");
            default:
            var destMapForcedBiome2: String = this.destMap.forcedBiome;
            if (destMapForcedBiome2 == null) {
                confLight = super.createConfLight("ZDoorGeneric");
            } else {
                confLight = switch (destMapForcedBiome2) {
                    case "CastleAlchemy": super.createConfLight("CastleZDoorAlchemy");
                    case "CastleTorture": super.createConfLight("CastleZDoorTorture");
                    case "CastleVegan": super.createConfLight("CastleZDoorVegan");
                    default: super.createConfLight("ZDoorGeneric");
                }
            }
        }
        this.defLight = confLight;
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        this.disposeGfx();
        this.initGfx();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.arrow != null) {
            var arrow: HSprite = this.arrow;
            if (arrow != null && arrow.parent != null) {
                arrow.parent.removeChild(arrow);
            }
            this.arrow = null;
        }
        if (this.clueIcon != null) {
            var clueIcon: HSprite = this.clueIcon;
            if (clueIcon != null && clueIcon.parent != null) {
                clueIcon.parent.removeChild(clueIcon);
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
            arrow2.x = (this.cx + this.xr) * 24.0;
            var arrow3: HSprite = this.arrow;
            var value: Float = this.cy + this.yr;
            var value2: Float = Math.sin(pr.Game.ME.ftime * 0.1) * 12.0;
            arrow3.y = value * 24.0 - 82.0 - (value2 < 0.0 ? -value2 : value2);
            var arrow4: HSprite = this.arrow;
            arrow4.rotation = 1.57;
            var close: Bool = false;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value3: Float;
                if (e == null) {
                    value3 = 99999.0;
                } else {
                    var value4: Float;
                    if (e == null) {
                        value4 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = this.cx;
                        var cx3: Float;
                        cx3 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var value5: Float;
                        value5 = cx3 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var value6: Float;
                        value6 = value5 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var value7: Float;
                        value7 = cy3 + this.yr;
                        var hei: Float;
                        hei = this.hei;
                        var value8: Float;
                        value8 = value7 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var value9: Float;
                        value9 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var value10: Float;
                        value10 = value8 - (value9 - 0.020833333333333332 * e.hei);
                        value4 = value6 * value6 + value10 * value10;
                    }
                    value3 = Math.sqrt(value4);
                }
                var tr0Var397_2: Bool;
                if (value3 <= 5.0) {
                    var flag: Bool;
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
                        tr0Var397_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
                                tr0Var397_2 = false;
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
                                tr0Var397_2 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                tr0Var397_2 = false;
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
                                tr0Var397_2 = tr0Var662;
                            }
                        }
                    }
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    close = true;
                    break;
                }
            }
            var arrow5: HSprite = this.arrow;
            var alpha: Float = arrow5.alpha;
            var n: Int = (close ? 1 : 0);
            var arrowAlpha: Float = this.arrow.alpha;
            arrow5.alpha = alpha + (n - arrowAlpha) * 0.1;
        }
        if (this.clueIcon != null) {
            var clueIcon2: HSprite = this.clueIcon;
            clueIcon2.x = (this.cx + this.xr) * 24.0 + 44 * this.dir;
            var clueIcon3: HSprite = this.clueIcon;
            clueIcon3.y = (this.cy + this.yr) * 24.0 - 56.0;
        }
    }

    public function enter(h: en.Hero): Void {
        new UseZDoor(h, this, function() {
            cine.LevelTransition.gotoSub(this.destMap, this.linkId);
        });
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (!this.lockZDoor && (!this._level.game.isBossRush() || this._level.map.id == "BossRushHUB" || !this._level.game.bossRush.hasBossRemaining(null)) && super.canBeActivated(by)) {
            if (by._level != null) {
                var levelMap: LevelMap = (by._level == null ? null : by._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var n: Int;
                    n = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, n)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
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
}
