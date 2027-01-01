// This file has been completely decompiled.
package en.inter;

import cine.UseZDoor;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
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
        var levelMap: LevelMap = this.getLevelMap();
        var cx: Int = this.cx + 3;
        var cy2: Int = this.cy;
        var hasColl: Bool;
        if (!(levelMap.hasColl(cx, cy2))) {
            var levelMap2: LevelMap = this.getLevelMap();
            var cx: Int = this.cx + 4;
            var cy3: Int = this.cy;
            hasColl = levelMap2.hasColl(cx, cy3);
        } else {
            hasColl = true;
        }
        if (hasColl) {
            this.dir = -1;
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
            var levelMap: LevelMap = this.getLevelMap();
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
        var hSprite: HSprite = Assets.gameElements.h_get("uiPointer", 0, 0.5, 0.5);
        this.arrow = hSprite;
        this._level.scroller.addChildAt(this.arrow, Const.DP_ROOM_FRONT);
        var cid: String = this.getClueIconId(false);
        if (cid != null) {
            var hSprite2: HSprite = Assets.gameElements.h_get(cid, 0, 0.5, 0.5);
            this.clueIcon = hSprite2;
            this._level.scroller.addChildAt(this.clueIcon, Const.DP_ROOM_BACK);
            this.clueIcon.alpha = 0.4;
        }
        var glowColor: Null<Int> = this._level.lDisp.lmap.infos.props.zDoorColor;
        var subBiomes: Array<Data.Level_specificSubBiome> = this._level.map.infos.specificSubBiome;
        var index: Int = 0;
        while (index < subBiomes.length) {
            var b = subBiomes[index++];
            if (b.biome.id.toString() == this.destMap.forcedBiome) {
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
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: color | Std.int(blue) }];
            var glow: GlowKey = new GlowKey(cast colorsData);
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
            e.addActivate(Lang.t._("Franchir"), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.arrow != null) {
            var arrow2: HSprite = this.arrow;
            arrow2.x = (this.cx + this.xr) * 24.0;
            var arrow3: HSprite = this.arrow;
            var cellY: Float = this.cy + this.yr;
            var value2: Float = Math.sin(pr.Game.ME.ftime * 0.1) * 12.0;
            arrow3.y = cellY * 24.0 - 82.0 - (value2 < 0.0 ? -value2 : value2);
            var arrow4: HSprite = this.arrow;
            arrow4.rotation = 1.57;
            var close: Bool = false;
            for (e in this._level.getEntities(en.Hero)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx2: Int = this.cx;
                        var cx3: Float = this.cx;
                        var xr2: Float = this.xr;
                        var value5: Float = cx3 + this.xr;
                        var eCx: Int = e.cx;
                        var eCx2: Float = e.cx;
                        var eXr: Float = e.xr;
                        var value6: Float = value5 - (eCx2 + e.xr);
                        var cy2: Int = this.cy;
                        var cy3: Float = this.cy;
                        var yr2: Float = this.yr;
                        var value7: Float = cy3 + this.yr;
                        var hei: Float;
                        hei = this.hei;
                        var value8: Float = value7 - 0.020833333333333332 * this.hei;
                        var eCy: Int = e.cy;
                        var eCy2: Float = e.cy;
                        var eYr: Float = e.yr;
                        var value9: Float = eCy2 + e.yr;
                        var eHei: Float = e.hei;
                        var value10: Float = value8 - (value9 - 0.020833333333333332 * e.hei);
                        distSq = value6 * value6 + value10 * value10;
                    }
                    dist = Math.sqrt(distSq);
                }
                var tr0Var397_2: Bool;
                if (dist <= 5.0) {
                    tr0Var397_2 = this.sightCheck(e);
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
                var levelMap: LevelMap = by.getLevelMap();
                if (levelMap != null) {
                    var levelMap2: LevelMap = by.getLevelMap();
                    var byCx: Int = by.cx;
                    var belowByCy: Int = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, belowByCy)) && by.yr >= by.getLevelMap().getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            levelMap3 = by.getLevelMap();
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
            return !by.cd.has("noZDoor");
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
            for (mob in by._level.getEntities(en.Mob)) {
                if (mob.infos.id == Data.MobKind.Scarecrow) {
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
