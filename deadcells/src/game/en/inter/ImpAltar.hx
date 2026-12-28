// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
class ImpAltar extends en.Interactive {
    public static var __eclids: Array<Int> = [59559, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ImpAltar);

    public var isActivated: Bool;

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
        var spr2: h2d.Object<Dynamic> = this.spr;
        var lightSpr: HSprite = new HSprite(loreAtlas, "RoR_impAltar_light", 0, null);
        if (spr2 != null) {
            spr2.addChild(lightSpr);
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
        lightSpr.posChanged = true;
        var var29: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        lightSpr.x = var29;
        lightSpr.posChanged = true;
        var var36: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        lightSpr.y = var36;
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
            var var87: Bool;
            if (!(((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y - 1)))) {
                var87 = !(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y));
            } else {
                var87 = false;
            }
            var var28: Bool;
            if (var87) {
                var28 = ((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y + 1));
            } else {
                var28 = false;
            }
            return var28;
        });
        dh.score(function(element2) {
            var gameHero: en.Hero = this._level.game.hero;
            var var137: Float = gameHero.cx + gameHero.xr;
            var var143: Float = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
            var var147: Float = element2.x + 0.5;
            var var150: Float = element2.y + 0.5;
            return Math.sqrt((var137 - var147) * (var137 - var147) + (var143 - var150) * (var143 - var150)) * 5.0;
        });
        dh.score(function(element3) {
            var var182: LevelMap = (this._level == null ? null : this._level.map);
            return var182.platformGrid[element3.x + (element3.y + 1) * var182.wid] != m.get_pf() ? 10.0 : 0.0;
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
        e.addActivate(GetText.inlineL113(Lang.t, "Activer", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (by.inDanger()) {
            by.popError(GetText.inlineL113(Lang.t, "Eliminez d'abord les ennemis proches !", null), null);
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

    public override function getCLID(): Int {
        return en.inter.ImpAltar.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isActivated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ImpAltar.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isActivated = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
