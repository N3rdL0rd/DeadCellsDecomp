// This file has been completely decompiled.
package en.gr;

import tool.Cooldown.Weapon;
import en.Active;

class Magnet extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [48693, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = false;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "magneticBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            this.cd._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 16593201, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Magnet.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var level3: pr.Level = this._level;
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item.kind;
            switch (kind3) {
                case Weapon(enumParam78):
                    enumParam = enumParam78;
                case Active(enumParam79):
                    enumParam = enumParam79;
                case Talisman(enumParam80):
                    enumParam = enumParam80;
                case BagItem(enumParam81):
                    enumParam = enumParam81;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam82):
                    enumParam = enumParam82;
                case PreciousLoot(enumParam83):
                    enumParam = enumParam83;
                case Meta(enumParam84):
                    enumParam = enumParam84;
                case Perk(enumParam85):
                    enumParam = enumParam85;
                case Skin(enumParam86):
                    enumParam = enumParam86;
                case Head(enumParam87):
                    enumParam = enumParam87;
                case Aspect(enumParam88):
                    enumParam = enumParam88;
                case BossRushStatueUnlock(enumParam89):
                    enumParam = enumParam89;
            }
            item._itemData = dataItem2.byId.get(enumParam);
        }
        var value: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var magnet: en.inter.Magnet = new en.inter.Magnet(level3, cx2, cy2, 24.0 * cast(item._itemData.props.distance, Float), Std.int(value), this.item);
        magnet.init();
        if (this.item.hasAffix("Echo")) {
            magnet.onExplode = function() {
        var enumParam: String;
        var level2: pr.Level = this._level;
        var arg0Cx: Int = this.cx;
        var arg0Cy: Int = this.cy;
        var arg0Item: tool.InventItem = this.item;
        if (arg0Item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = arg0Item.kind;
            switch (kind2) {
                case Weapon(enumParam74):
                    enumParam = enumParam74;
                case Active(enumParam75):
                    enumParam = enumParam75;
                case Talisman(enumParam76):
                    enumParam = enumParam76;
                case BagItem(enumParam77):
                    enumParam = enumParam77;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam78):
                    enumParam = enumParam78;
                case PreciousLoot(enumParam79):
                    enumParam = enumParam79;
                case Meta(enumParam80):
                    enumParam = enumParam80;
                case Perk(enumParam81):
                    enumParam = enumParam81;
                case Skin(enumParam82):
                    enumParam = enumParam82;
                case Head(enumParam83):
                    enumParam = enumParam83;
                case Aspect(enumParam84):
                    enumParam = enumParam84;
                case BossRushStatueUnlock(enumParam85):
                    enumParam = enumParam85;
            }
            arg0Item._itemData = dataItem.byId.get(enumParam);
        }
        var value2: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var magnet2: en.inter.Magnet = new en.inter.Magnet(level2, arg0Cx, arg0Cy, 24.0 * cast(arg0Item._itemData.props.distance, Float), Std.int(value2), this.item);
        magnet2.init();
        this._level.fx.deflagration((magnet2.cx + magnet2.xr) * 24.0, (magnet2.cy + magnet2.yr) * 24.0 - magnet2.hei * 0.5, 48.0, 3265165, 10036447);
        this._level.viewport.shakeS(0.2, 0.2, 1.0);
    };
        }
        this._level.fx.deflagration((magnet.cx + magnet.xr) * 24.0, (magnet.cy + magnet.yr) * 24.0 - magnet.hei * 0.5, 48.0, 3265165, 10036447);
        this._level.viewport.shakeS(0.2, 0.2, 1.0);
    }
}
