// This file has been completely decompiled.
package en.active;

import light.PointLight;
import tool.Cooldown.Weapon;
import en.Active;

class Turret extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.Turret {
        var e: en.active.Turret = new en.active.Turret(h, cx, cy, i);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [41031, 30318, 38538];

    @:s public var shootCdS: Float;
    public var areaLights: Array<PointLight> = ([] : Array<PointLight>);

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.bumpResistance = 0.6;
        this.dontStopBullets = true;
    }

    public override function initStats(): Void {
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super.initStats();
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam35):
                        enumParam = enumParam35;
                    case Active(enumParam36):
                        enumParam = enumParam36;
                    case Talisman(enumParam37):
                        enumParam = enumParam37;
                    case BagItem(enumParam38):
                        enumParam = enumParam38;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam39):
                        enumParam = enumParam39;
                    case PreciousLoot(enumParam40):
                        enumParam = enumParam40;
                    case Meta(enumParam41):
                        enumParam = enumParam41;
                    case Perk(enumParam42):
                        enumParam = enumParam42;
                    case Skin(enumParam43):
                        enumParam = enumParam43;
                    case Head(enumParam44):
                        enumParam = enumParam44;
                    case Aspect(enumParam45):
                        enumParam = enumParam45;
                    case BossRushStatueUnlock(enumParam46):
                        enumParam = enumParam46;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        this.shootCdS = cast(itemData.props.effectCD, Float) + Math.random() * 0.03;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_turret_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.areaLights) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.areaLights = null;
    }

    public function canBeGrabbedByHomunculus(): Bool {
        return false;
    }

    public function getAttackTarget(): Entity {
        return null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public function shoot(e: Entity): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(966787072)) {
            var e: Entity = this.getAttackTarget();
            if (e != null && !this.cd.fastCheck.exists(1872756736)) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(966787072, this.shootCdS * this.cd.baseFps, false);
                this.shoot(e);
            } else {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(966787072, 0.15 * this.cd.baseFps, false);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.Turret.__eclids;
    }
}
