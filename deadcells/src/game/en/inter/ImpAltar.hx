// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class ImpAltar extends en.Interactive {
    public static var __eclids: Array<Int> = [59559, 47977, 38538];

    @:s public var isActivated: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var loreAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        super.initSprite(loreAtlas, "RoR_ImpAltar", 0.5, cast 1, Const.DP_ROOM_MAIN, true, null, loreAtlas.getNormalMapFromGroup("RoR_ImpAltar"));
        if (this.isActivated) {
            this.activateLight();
        }
    }

    public function activateLight(): Void {
        var __dcNs: Null<Bool> = null;
        var loreAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        var spr: h2d.Object = this.spr;
        var lightSpr: HSprite = new HSprite(loreAtlas, "RoR_impAltar_light", 0, null);
        if (spr != null) {
            spr.addChild(lightSpr);
        }
        var lightSprPivot: SpritePivot = lightSpr.pivot;
        lightSprPivot.centerFactorX = 0.0;
        lightSprPivot.centerFactorY = 0.0;
        lightSprPivot.usingFactor = true;
        lightSprPivot.isUndefined = false;
        if (__dcNs != null) {
            lightSpr.smooth = __dcNs;
        }
        var lightSprPivot2: SpritePivot = lightSpr.pivot;
        lightSprPivot2.centerFactorX = 0.5;
        lightSprPivot2.centerFactorY = 1.0;
        lightSprPivot2.usingFactor = true;
        lightSprPivot2.isUndefined = false;
        lightSpr.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        lightSpr.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        this._level.scroller.addChildAt(lightSpr, Const.DP_ROOM_MAIN);
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 443129, (this.isActivated ? "minimapATSwitchOrange" : "minimapATSwitch"), null, null, null, null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isActivated;
        }
        return false;
    }

    public function getSpawnPosition(m: en.mob.Imp): { var x: Int; var y: Int; } {
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(m.cx, m.cy, 3) : Array<h2d.col.IPoint>));
        dh.keepOnly(function(element1) {
            var noColl: Bool;
            if (!(((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y - 1)))) {
                noColl = !(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y));
            } else {
                noColl = false;
            }
            var hasColl: Bool;
            if (noColl) {
                hasColl = ((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y + 1));
            } else {
                hasColl = false;
            }
            return hasColl;
        });
        dh.score(function(element2) {
            var gameHero: en.Hero = this._level.game.hero;
            var gameHeroCellX: Float = gameHero.cx + gameHero.xr;
            var gameHeroCenterY: Float = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
            var value3: Float = element2.x + 0.5;
            var value4: Float = element2.y + 0.5;
            return Math.sqrt((gameHeroCellX - value3) * (gameHeroCellX - value3) + (gameHeroCenterY - value4) * (gameHeroCenterY - value4)) * 5.0;
        });
        dh.score(function(element3) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            return levelMap.platformGrid[element3.x + (element3.y + 1) * levelMap.wid] != m.get_pf() ? 10.0 : 0.0;
        });
        dh.score(function(element4) {
            element4;
            return 10.0 + Math.random() * 20.0;
        });
        return cast dh.getBest();
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(Lang.t.get("Activer",null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (by.inDanger()) {
            by.popError(Lang.t.get("Eliminez d'abord les ennemis proches !",null), null);
            return;
        }
        var i: en.mob.Imp = (cast en.Mob.create("Imp", this._level, this.cx, this.cy, this._level.map.mobDmgTier) : en.mob.Imp);
        var nextPos: { var x: Int; var y: Int; } = this.getSpawnPosition(i);
        if (nextPos != null) {
            i.setPosCase(nextPos.x, nextPos.y, null, null);
        }
        i = (cast en.Mob.create("Imp", this._level, this.cx, this.cy, this._level.map.mobDmgTier) : en.mob.Imp);
        nextPos = this.getSpawnPosition(i);
        if (nextPos != null) {
            i.setPosCase(nextPos.x, nextPos.y, null, null);
        }
        this.isActivated = true;
        this.minimapTracking();
        this.activateLight();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ImpAltar.__eclids;
    }
}
