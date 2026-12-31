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
        var var3: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String;
        super.initStats();
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam35):
                        var9 = enumParam35;
                    case Active(enumParam36):
                        var9 = enumParam36;
                    case Talisman(enumParam37):
                        var9 = enumParam37;
                    case BagItem(enumParam38):
                        var9 = enumParam38;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam39):
                        var9 = enumParam39;
                    case PreciousLoot(enumParam40):
                        var9 = enumParam40;
                    case Meta(enumParam41):
                        var9 = enumParam41;
                    case Perk(enumParam42):
                        var9 = enumParam42;
                    case Skin(enumParam43):
                        var9 = enumParam43;
                    case Head(enumParam44):
                        var9 = enumParam44;
                    case Aspect(enumParam45):
                        var9 = enumParam45;
                    case BossRushStatueUnlock(enumParam46):
                        var9 = enumParam46;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var3 = (cast item3._itemData);
        }
        this.shootCdS = cast(var3.props.effectCD, Float) + Math.random() * 0.03;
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
