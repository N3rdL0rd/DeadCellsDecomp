// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;

class Rod extends Entity {
    @:generated public static var __eclids: Array<Int> = [19023, 38538];

    public var power: pow.LightningRod;
    public var isLastRod: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, power: pow.LightningRod, isLastRod: Bool) {
        super(lvl, x, y);
        this.baseWeight = 0.0;
        this.hasGravity = true;
        this.power = power;
        this.isLastRod = isLastRod;
        var var24: Bool;
        if (this._level != null) {
            var var12: LevelMap = (this._level == null ? null : this._level.map);
            if (var12 != null) {
                var var38: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var40: Int;
                var40 = this.cy + 1;
                var var65: LevelMap;
                var var67: Int;
                var var68: Int;
                if ((var38.hasColl(cx2, var40)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var24 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var65 = null;
                        } else {
                            var65 = this._level.map;
                        }
                        var67 = this.cx;
                        var68 = this.cy;
                        var24 = var67 >= 0 && var67 < var65.wid && var68 >= 0 && var68 < var65.hei && var65.collisions[var67 + var68 * var65.wid] & 512 != 0;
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
        if (var24 && isLastRod) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1965031424, 0.1 * this.cd.baseFps, false);
        }
    }

    public override function onReload(): Void {
        super.onReload();
    }

    public override function initGfx(): Void {var var43: String; super.initGfx(); super.initSprite(Assets.gameElements, "lightningRod", 0.5, cast 1, null, false, null, null); var var28: Bool; if (this._level != null) { if ((this._level == null ? null : this._level.map) != null) { if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) { if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) { var28 = true; } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var var52: LevelMap = (this._level == null ? null : this._level.map); var var54: Int = this.cx; var var55: Int = this.cy; var28 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0; } else { var28 = false; } } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var var52b: LevelMap = (this._level == null ? null : this._level.map); var var54b: Int = this.cx; var var55b: Int = this.cy; var28 = var54b >= 0 && var54b < var52b.wid && var55b >= 0 && var55b < var52b.hei && var52b.collisions[var54b + var55b * var52b.wid] & 512 != 0; } else { var28 = false; } } else { var28 = false; } } else { var28 = false; } if (var28) { var spr2: HSprite = this.spr; var var109: Float = spr2.rotation + Math.PI * (Math.random() * 0.05 * (Std.random(2) * 2 - 1)); spr2.rotation = var109; this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 72.0, 6507316, 6451334); } var powerItem: tool.InventItem = this.power.item; if (powerItem._itemData == null) { var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item; var kind2: tool.InventItemKind = powerItem.kind; switch (kind2) { case Weapon(enumParam150): var43 = enumParam150; case Active(enumParam151): var43 = enumParam151; case Talisman(enumParam152): var43 = enumParam152; case BagItem(enumParam153): var43 = enumParam153; case __D_Passive: var43 = null; case Consumable(enumParam154): var43 = enumParam154; case PreciousLoot(enumParam155): var43 = enumParam155; case Meta(enumParam156): var43 = enumParam156; case Perk(enumParam157): var43 = enumParam157; case Skin(enumParam158): var43 = enumParam158; case Head(enumParam159): var43 = enumParam159; case Aspect(enumParam160): var43 = enumParam160; case BossRushStatueUnlock(enumParam161): var43 = enumParam161; } powerItem._itemData = dataItem.byId.get(var43); } var info: Rows.ItemRow2 = (cast powerItem._itemData); super.setGlowColor(cast(info.props.color, Int), info.props.color2, null, null); }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var spr2: HSprite = this.spr;
        var var29: Float = spr2.rotation + Math.PI * (Math.random() * 0.05 * (Std.random(2) * 2 - 1));
        spr2.rotation = var29;
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 72.0, 6507316, 6451334);
        if (this.isLastRod) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1965031424, 0.1 * this.cd.baseFps, false);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "detonate") {
            this.power.prematureTrigger();
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Rod.__eclids;
    }
}
