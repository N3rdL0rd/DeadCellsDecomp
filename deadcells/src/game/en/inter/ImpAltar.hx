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
        var var29: Float;
        var var36: Float;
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
        if (null != null) {
            lightSpr.smooth = null;
        }
        var lightSprPivot2: SpritePivot = lightSpr.pivot;
        lightSprPivot2.centerFactorX = 0.5;
        lightSprPivot2.centerFactorY = 1.0;
        lightSprPivot2.usingFactor = true;
        lightSprPivot2.isUndefined = false;
        lightSpr.posChanged = true;
        if (this.spr != null) {
            var29 = this.spr.x;
        } else {
            var29 = (this.cx + this.xr) * 24.0;
        }
        lightSpr.x = var29;
        lightSpr.posChanged = true;
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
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
        var item2: h2d.col.IPoint;
        var var17: LevelMap;
        var x2: Int;
        var var55: Int;
        var var21: LevelMap;
        var x3: Int;
        var y2: Int;
        var var87: Bool;
        var var89: LevelMap;
        var x4: Int;
        var var94: Int;
        var var28: Bool;
        var var111: Bool;
        var item3: h2d.col.IPoint;
        var gameHero: en.Hero;
        var var137: Float;
        var var143: Float;
        var var147: Float;
        var var150: Float;
        var var153: tool.DecisionHelper.DecisionElement;
        var item4: h2d.col.IPoint;
        var var182: LevelMap;
        var var186: tool.DecisionHelper.DecisionElement;
        var var221: tool.DecisionHelper.DecisionElement;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(m.cx, m.cy, 3) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var45 in 0...dhElementsCount) {
            if (!dh.all[var45].out) {
                item2 = dh.all[var45].item;
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                x2 = item2.x;
                var55 = item2.y - 1;
                if (!(x2 < 0 || x2 >= var17.wid || var55 < 0 || var55 >= var17.hei || var17.collisions[x2 + var55 * var17.wid] & 1 != 0)) {
                    if (this._level == null) {
                        var21 = null;
                    } else {
                        var21 = this._level.map;
                    }
                    x3 = item2.x;
                    y2 = item2.y;
                    var87 = !(x3 < 0 || x3 >= var21.wid || y2 < 0 || y2 >= var21.hei || var21.collisions[x3 + y2 * var21.wid] & 1 != 0);
                } else {
                    var87 = false;
                }
                if (var87) {
                    if (this._level == null) {
                        var89 = null;
                    } else {
                        var89 = this._level.map;
                    }
                    x4 = item2.x;
                    var94 = item2.y + 1;
                    var28 = x4 < 0 || x4 >= var89.wid || var94 < 0 || var94 >= var89.hei || var89.collisions[x4 + var94 * var89.wid] & 1 != 0;
                } else {
                    var28 = false;
                }
                var111 = !var28;
            } else {
                var111 = false;
            }
            if (var111) {
                dh.all[var45].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var121 in 0...dhElementsCount2) {
            if (!dh.all[var121].out) {
                item3 = dh.all[var121].item;
                gameHero = this._level.game.hero;
                var137 = gameHero.cx + gameHero.xr;
                var143 = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
                var147 = item3.x + 0.5;
                var150 = item3.y + 0.5;
                var153 = dh.all[var121];
                var153.score += Math.sqrt((var137 - var147) * (var137 - var147) + (var143 - var150) * (var143 - var150)) * 5.0;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var167 in 0...dhElementsCount3) {
            if (!dh.all[var167].out) {
                item4 = dh.all[var167].item;
                if (this._level == null) {
                    var182 = null;
                } else {
                    var182 = this._level.map;
                }
                var186 = dh.all[var167];
                var186.score += (var182.platformGrid[item4.x + (item4.y + 1) * var182.wid] != m.get_pf() ? 10.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var205 in 0...dhElementsCount4) {
            if (!dh.all[var205].out) {
                dh.all[var205].item;
                var221 = dh.all[var205];
                var221.score += 10.0 + Math.random() * 20.0;
            }
        }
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isActivated = input2.get(inPos2) != 0;
    }
}
