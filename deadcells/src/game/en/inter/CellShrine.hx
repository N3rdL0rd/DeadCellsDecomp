// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;

class CellShrine extends en.Interactive {
    public static var __eclids: Array<Int> = [27191, 47977, 38538];

    @:s public var floatCpt: Float;
    @:s public var landed: Bool = false;
    @:s public var dr: Float = 0.0;
    @:s public var rspd: Float;
    @:s public var dxAfterFloat: Null<Float>;
    @:s public var dyAfterFloat: Null<Float>;
    @:s public var cells: Int;
    @:s public var spouting: Bool;
    public var glows: Array<HSprite>;
    public var cellIcons: Array<{ var e: HSprite; var off: Float; }>;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.floatCpt = 0.0;
        this.hei = 72.0;
        this.spouting = false;
        this.radius = 24.0;
        super.disableAllPhysics();
        this.rspd = (0.04 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        this.activationPriority = 1.0;
        this.cells = 0;
    }

    public function setContent(n: Int): Void {
        this.cells = n;
        this.initCellIcons();
    }

    public function initCellIcons(): Void {
        if (this.cellIcons != null) {
            for (e in this.cellIcons) {
                var eE: HSprite = e.e;
                if (eE != null && eE.parent != null) {
                    eE.parent.removeChild(eE);
                }
            }
        }
        this.cellIcons = ([] : Array<{ var e: HSprite; var off: Float; }>);
        for (i in 0...(this.cells > 9 ? 9 : this.cells)) {
            var e1: HSprite = Assets.gameElements.h_get("cell", 0, 0.5, 0.5);
            this._level.scroller.addChildAt(e1, Const.DP_ROOM_MAIN);
            e1.alpha = 0.7 + Math.random() * 0.20000000000000007;
            this.cellIcons.push({ e: e1, off: Math.random() });
            if (i % 2 == 0) {
                e1.blendMode = h2d.BlendMode.Add;
            }
        }
        this._level.scroller.over(this.spr);
        if (this.pText != null) {
            this.pText.set_text(Lang.t.untranslated(this.cells > 0 ? this.cells : ""));
        }
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        this.initCellIcons();
        super.initSprite(Assets.gameElements, "steleCell", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.glows = ([] : Array<HSprite>);
        var e: HSprite = Assets.gameElements.h_get("steleGlow", 0, 0.5, 1, __dcNs, __dcNp);
        this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.2;
        e.colorize(969457);
        e.x = (this.cx + this.xr) * 24.0;
        e.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e);
        var e1: HSprite = Assets.gameElements.h_get("steleGlow", 0, 0.5, 1, __dcNs, __dcNp);
        this._level.scroller.addChildAt(e1, Const.DP_ROOM_MAIN);
        e1.blendMode = h2d.BlendMode.Add;
        e1.alpha = 0.2;
        e1.colorize(969457);
        e1.x = (this.cx + this.xr) * 24.0;
        e1.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e1);
        var e11: HSprite = Assets.gameElements.h_get("steleGlow", 0, 0.5, 1, __dcNs, __dcNp);
        this._level.scroller.addChildAt(e11, Const.DP_ROOM_MAIN);
        e11.blendMode = h2d.BlendMode.Add;
        e11.alpha = 0.2;
        e11.colorize(969457);
        e11.x = (this.cx + this.xr) * 24.0;
        e11.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e11);
        e = Assets.gameElements.h_get("steleGlow", 0, 0.5, 1, __dcNs, __dcNp);
        this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.2;
        e.colorize(969457);
        e.x = (this.cx + this.xr) * 24.0;
        e.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e);
        super.setPermanentLightTip(Lang.t.untranslated(this.cells), Text.COLORS.get("CE"), Direction.Up);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Ouvrir"), null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.glows) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.glows = null;
        for (e in this.cellIcons) {
            var e1E: HSprite = e.e;
            if (e1E != null && e1E.parent != null) {
                e1E.parent.removeChild(e1E);
            }
        }
        this.cellIcons = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (super.canBeActivated(by) && !this.spouting && this.cells > 0) {
            if (this._level != null && this.getLevelMap() != null) {
                var groundMap2: LevelMap = this.getLevelMap();
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = this.getLevelMap();
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            if (by._level != null && by.getLevelMap() != null) {
                var groundMap: LevelMap = by.getLevelMap();
                var groundX: Int = by.cx;
                var groundY: Int = by.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && by.yr >= by.getLevelMap().getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0)) {
                    if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                        var slopeMap: LevelMap = by.getLevelMap();
                        var slopeX: Int = by.cx;
                        var slopeY: Int = by.cy;
                        flag2 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        var levelMap: LevelMap;
        if (flag2 && by.cy == this.cy) {
            levelMap = this.getLevelMap();
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(levelMap.hasColl(cx3, cy2))) {
                var flag3: Bool = false;
                var n: Null<Int> = null;
                var by2: Entity = by;
                return by.sightCheck(this, flag3);
            }
            return true;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this._level.fx.brokenGlass((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_scroll_breakglass, null, null, null);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("spout", 0.4 * this.cd.baseFps, false);
        var spr: HSprite = this.spr;
                spr.set(null, "steleCellBroken");
        this.spouting = true;
        HUD.ME.minimap.stopTracking(this);
        super.removeAllLights(false);
        if (this._level.slm != null) {
            for (entitiesByCla in this._level.slm.lvl.getEntities(en.inter.Portal)) {
                var roomAt: Room;
                if (entitiesByCla._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = entitiesByCla.getLevelMap();
                    roomAt = levelMap.getRoomAt(entitiesByCla.cx, entitiesByCla.cy);
                }
                if (roomAt.rType == "Entrance") {
                    entitiesByCla.close();
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cells > 0 && (this.cachedLights == null || this.cachedLights.length == 0)) {
            super.createConfLight("CellShrine");
        }
        this.floatCpt += super.get_tmod();
        var cellIconsLength: Int = this.cellIcons.length;
        var e: HSprite;
        for (i in 0...cellIconsLength) {
            e = this.cellIcons[i].e;
            var off: Float;
            off = this.cellIcons[i].off;
            var r: Float = off * 2.0 + pr.Game.ME.ftime * (0.06 + 0.06 * off);
            var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            var cosVal: Float = Math.cos(r);
            e.x = value + cosVal * 5.0;
            e.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 33.599999999999994 - 16.799999999999997 * i / this.cellIcons.length;
            var scaleX: Float = (0.3 + 0.3 * off) * (0.8 + 0.2 * Math.sin(r));
            e.scaleX = scaleX;
            e.scaleY = scaleX;
        }
        var glowsLength: Int = this.glows.length;
        for (i in 0...glowsLength) {
            e = this.glows[i];
            if (this.cells > 0) {
                var scaleX2: Float = 0.7 + 0.2 * Math.sin(6.28 * i / this.glows.length + pr.Game.ME.ftime * 0.03);
                e.scaleX = scaleX2;
            } else {
                e.scaleX *= 0.96;
            }
        }
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var sinVal: Float = Math.sin(pr.Game.ME.ftime * 0.02);
            this.cachedLights[0].offY = 3.0 * sinVal;
            var cachedLight: tool.EntityLight = this.cachedLights[0];
            var decayStart: Float = 0.6 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            cachedLight.invalidateDebug = true;
            cachedLight.l.shader.decayStart = decayStart;
        }
    }

    public override function fixedUpdate(): Void {
        var n: Int;
        var genericCell: en.loot.GenericCell;
        var e: en.loot.GenericCell;
        var heros: Array<en.Hero>;
        var h: en.Hero;
        var e2: { var e: HSprite; var off: Float; };
        var e1E: HSprite;
        super.fixedUpdate();
        if (!this.cd.has("spout") && this.spouting && this.cells > 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("spout", 0.1 * this.cd.baseFps, false);
            var cells: Int = this.cells;
            var n2: Int = (this.cells >= 10 ? 3 : (this.cells >= 5 ? 2 : 1));
            if (cells < n2) {
                n = cells;
            } else {
                n = n2;
            }
            for (i in 0...n) {
                genericCell = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, false, 0.8 + Math.random() * 0.19999999999999996, null);
                genericCell.init();
                e = genericCell;
                genericCell.dx = (0.2 + Math.random() * 0.39999999999999997) * (Std.random(2) * 2 - 1);
                genericCell.dy = -(0.6 + Math.random() * 0.6);
                genericCell.lockFor(0.2 + Math.random() * 0.09999999999999998);
                heros = (cast this._level.getEntities(en.Hero));
                if (heros.length > 0) {
                    h = heros[0];
                    e.allocateTo(h);
                }
                this.cells--;
            }
            this.pText.set_text(Lang.t.untranslated(this.cells > 0 ? this.cells : ""));
            while (this.cells < this.cellIcons.length) {
                e2 = this.cellIcons.splice(0, 1)[0];
                e1E = e2.e;
                if (e1E != null && e1E.parent != null) {
                    e1E.parent.removeChild(e1E);
                }
            }
            if (this.cells <= 0) {
                super.removeAllLights(false);
            }
        }
        this.permanentLT.offY = 6.0 * this._level.scroller.scaleY;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CellShrine.__eclids;
    }
}
