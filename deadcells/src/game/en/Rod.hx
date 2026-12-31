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
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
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
        if (flag && isLastRod) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1965031424, 0.1 * this.cd.baseFps, false);
        }
    }

    public override function onReload(): Void {
        super.onReload();
    }

    public override function initGfx(): Void {var enumParam: String; super.initGfx(); super.initSprite(Assets.gameElements, "lightningRod", 0.5, cast 1, null, false, null, null); var flag: Bool; if (this._level != null) { if ((this._level == null ? null : this._level.map) != null) { if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) { if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) { flag = true; } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var levelMap: LevelMap = (this._level == null ? null : this._level.map); var cx: Int = this.cx; var cy: Int = this.cy; flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0; } else { flag = false; } } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var levelMap2: LevelMap = (this._level == null ? null : this._level.map); var cx2: Int = this.cx; var cy2: Int = this.cy; flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0; } else { flag = false; } } else { flag = false; } } else { flag = false; } if (flag) { var spr: HSprite = this.spr; var rotation: Float = spr.rotation + Math.PI * (Math.random() * 0.05 * (Std.random(2) * 2 - 1)); spr.rotation = rotation; this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 72.0, 6507316, 6451334); } var powerItem: tool.InventItem = this.power.item; if (powerItem._itemData == null) { var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item; var kind: tool.InventItemKind = powerItem.kind; switch (kind) { case Weapon(enumParam150): enumParam = enumParam150; case Active(enumParam151): enumParam = enumParam151; case Talisman(enumParam152): enumParam = enumParam152; case BagItem(enumParam153): enumParam = enumParam153; case __D_Passive: enumParam = null; case Consumable(enumParam154): enumParam = enumParam154; case PreciousLoot(enumParam155): enumParam = enumParam155; case Meta(enumParam156): enumParam = enumParam156; case Perk(enumParam157): enumParam = enumParam157; case Skin(enumParam158): enumParam = enumParam158; case Head(enumParam159): enumParam = enumParam159; case Aspect(enumParam160): enumParam = enumParam160; case BossRushStatueUnlock(enumParam161): enumParam = enumParam161; } powerItem._itemData = dataItem.byId.get(enumParam); } var info: Rows.ItemRow2 = (cast powerItem._itemData); super.setGlowColor(cast(info.props.color, Int), info.props.color2, null, null); }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var spr: HSprite = this.spr;
        var rotation: Float = spr.rotation + Math.PI * (Math.random() * 0.05 * (Std.random(2) * 2 - 1));
        spr.rotation = rotation;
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
