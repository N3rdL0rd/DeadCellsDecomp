// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import tool.Weapon;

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
        if (this.isOnGround() && isLastRod) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("detonate", 0.1 * this.cd.baseFps, false);
        }
    }

    public override function onReload(): Void {
        super.onReload();
    }

    public override function initGfx(): Void {var text: String; super.initGfx(); super.initSprite(Assets.gameElements, "lightningRod", 0.5, cast 1, null, false, null, null);   if (this.isOnGround()) { var spr: HSprite = this.spr; var rotation: Float = spr.rotation + Math.PI * (Math.random() * 0.05 * (Std.random(2) * 2 - 1)); spr.rotation = rotation; this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 72.0, 6507316, 6451334); } var powerItem: tool.InventItem = this.power.item; var info: Data.Item = (powerItem.getItemData()); super.setGlowColor(cast(info.props.color, Int), info.props.color2, null, null); }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var spr: HSprite = this.spr;
        var rotation: Float = spr.rotation + Math.PI * (Math.random() * 0.05 * (Std.random(2) * 2 - 1));
        spr.rotation = rotation;
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 72.0, 6507316, 6451334);
        if (this.isLastRod) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("detonate", 0.1 * this.cd.baseFps, false);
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
