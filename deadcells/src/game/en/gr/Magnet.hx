// This file has been completely decompiled.
package en.gr;

import tool.Cooldown.Weapon;
import en.Active;
class Magnet extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.Magnet);
    public static var __eclids: Array<Int> = [48693, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = false;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "magneticBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var32: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        var var29: Float = var4 + this.radius * this.dir;
        if (this.spr != null) {
            var32 = this.spr.y;
        } else {
            var32 = (this.cy + this.yr) * 24.0;
        }
        fx2.sparkBomb(var29, var32 - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            var var45: Float = Math.ffloor(0.05 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(364904448);
            if (get2 == null || !(var45 < get2.frames) || !false) {
                if (var45 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var45;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(364904448, var45);
                        cd2.fastCheck.set(364904448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 16593201, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.Magnet.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Magnet.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var13: String = "";
        var var2: pr.Level = this._level;
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item2.kind;
            switch (kind3) {
                case Weapon(enumParam78):
                    var13 = enumParam78;
                case Active(enumParam79):
                    var13 = enumParam79;
                case Talisman(enumParam80):
                    var13 = enumParam80;
                case BagItem(enumParam81):
                    var13 = enumParam81;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam82):
                    var13 = enumParam82;
                case PreciousLoot(enumParam83):
                    var13 = enumParam83;
                case Meta(enumParam84):
                    var13 = enumParam84;
                case Perk(enumParam85):
                    var13 = enumParam85;
                case Skin(enumParam86):
                    var13 = enumParam86;
                case Head(enumParam87):
                    var13 = enumParam87;
                case Aspect(enumParam88):
                    var13 = enumParam88;
                case BossRushStatueUnlock(enumParam89):
                    var13 = enumParam89;
            }
            item2._itemData = dataItem2.byId.get(var13);
        }
        var var50: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var magnet: en.inter.Magnet = new en.inter.Magnet(var2, cx2, cy2, 24.0 * cast(item2._itemData.props.distance, Float), Std.int(var50), this.item);
        magnet.init();
        if (this.item.hasAffix("Echo")) {
            magnet.onExplode = function() {
        var var13: String = "";
        var var1: pr.Level = this._level;
        var arg0Cx: Int = this.cx;
        var arg0Cy: Int = this.cy;
        var arg0Item: tool.InventItem = this.item;
        if (arg0Item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = arg0Item.kind;
            switch (kind2) {
                case Weapon(enumParam74):
                    var13 = enumParam74;
                case Active(enumParam75):
                    var13 = enumParam75;
                case Talisman(enumParam76):
                    var13 = enumParam76;
                case BagItem(enumParam77):
                    var13 = enumParam77;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam78):
                    var13 = enumParam78;
                case PreciousLoot(enumParam79):
                    var13 = enumParam79;
                case Meta(enumParam80):
                    var13 = enumParam80;
                case Perk(enumParam81):
                    var13 = enumParam81;
                case Skin(enumParam82):
                    var13 = enumParam82;
                case Head(enumParam83):
                    var13 = enumParam83;
                case Aspect(enumParam84):
                    var13 = enumParam84;
                case BossRushStatueUnlock(enumParam85):
                    var13 = enumParam85;
            }
            arg0Item._itemData = dataItem.byId.get(var13);
        }
        var var48: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var magnet2: en.inter.Magnet = new en.inter.Magnet(var1, arg0Cx, arg0Cy, 24.0 * cast(arg0Item._itemData.props.distance, Float), Std.int(var48), this.item);
        magnet2.init();
        this._level.fx.deflagration((magnet2.cx + magnet2.xr) * 24.0, (magnet2.cy + magnet2.yr) * 24.0 - magnet2.hei * 0.5, 48.0, 3265165, 10036447);
        this._level.viewport.shakeS(0.2, 0.2, 1.0);
    };
        }
        this._level.fx.deflagration((magnet.cx + magnet.xr) * 24.0, (magnet.cy + magnet.yr) * 24.0 - magnet.hei * 0.5, 48.0, 3265165, 10036447);
        this._level.viewport.shakeS(0.2, 0.2, 1.0);
    }
}
