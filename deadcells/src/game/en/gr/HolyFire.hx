// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Cooldown.Weapon;
import en.Active;

class HolyFire extends Entity {
    @:generated public static var __eclids: Array<Int> = [50492, 38538];

    @:s public var item: tool.InventItem;
    public var tickRate: Float;

    public function new(parent: Entity, item: tool.InventItem, lvl: pr.Level, px: Float, py: Float) {
        super(lvl, Std.int(px * 0.041666666666666664), Std.int(py * 0.041666666666666664));
        this.item = item;
        this.parent = parent;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        this.hei = cast(itemInf.props.height, Float) * 24.0;
        this.radius = cast(itemInf.props.width, Float) * 24.0;
        super.setPosPixel(px, py);
        super.set_team(parent._team);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(52428800, cast(itemInf.props.duration, Float) * this.cd.baseFps, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/purpleDLC_HolyWater_Loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null).holdWhile(() -> this.destroyed == false, true, (null : Null<(hxd.snd.Channel) -> Void>));
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        this.tickRate = cast(itemInf.props.tick, Float);
        super.createLight(1129841, 2.0, cast(itemInf.props.height, Float) * 1.5, 0.75);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        super.initSprite(Assets.fx, "fxHolyWaterFireStart", 0.5, 0.75, null, null, null, null);
        this.spr.get_anim().play("fxHolyWaterFireStart", null, null).play("fxHolyWaterFireLoop", 99999, true);
        this.spr.blendMode = h2d.BlendMode.Add;
        super.set_sprAlpha(0.5);
        var endDuration: Float = (this.spr.lib.groups.get("fxHolyWaterFireEnd") : LibGroup).anim.length / 30.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1872756736, (cast(itemInf.props.duration, Float) - endDuration) * this.cd.baseFps, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "endAnim") {
            this.spr.get_anim().play("fxHolyWaterFireEnd", null, null);
            this.tickRate = 99999.0;
        } else {
            if (k == "destroy") {
                super.destroy();
            }
        }
    }

    public override function fixedUpdate(): Void {
        var eCd: tool.Cooldown;
        var value: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var flag: Bool;
        var dotDmg: Float;
        super.fixedUpdate();
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        var area: tool.Area = new tool.Area(this.radius, this.hei);
        area.setRelativePos(this, 0.0, 0.0);
        if (area != null && ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(area, null);
        }
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterByArea(area);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        for (e in targets) {
            eCd = e.cd;
            value = cast(itemInf.props.duration2, Float) * e.cd.baseFps;
            fastCheck = eCd.fastCheck;
            if (eCd.fastCheck.exists(-1870659584)) {
                flag = true;
            } else {
                eCd._setF(-1870659584, value, false);
                flag = false;
            }
            if (!flag) {
                dotDmg = (cast this.parent : en.Hero).getDoTValue(this.item, itemInf.props.dps2, e, null);
                e.setAffectS(88, cast(itemInf.props.duration2, Float), dotDmg, null);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(-1868562432, this.tickRate * this.cd.baseFps, false)) {
            this._level.fx.holyFire((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.hei);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.HolyFire.__eclids;
    }
}
