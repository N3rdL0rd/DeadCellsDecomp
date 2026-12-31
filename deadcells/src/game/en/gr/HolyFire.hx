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
        var var17: String;
        super(lvl, Std.int(px * 0.041666666666666664), Std.int(py * 0.041666666666666664));
        this.item = item;
        this.parent = parent;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam110):
                    var17 = enumParam110;
                case Active(enumParam111):
                    var17 = enumParam111;
                case Talisman(enumParam112):
                    var17 = enumParam112;
                case BagItem(enumParam113):
                    var17 = enumParam113;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam114):
                    var17 = enumParam114;
                case PreciousLoot(enumParam115):
                    var17 = enumParam115;
                case Meta(enumParam116):
                    var17 = enumParam116;
                case Perk(enumParam117):
                    var17 = enumParam117;
                case Skin(enumParam118):
                    var17 = enumParam118;
                case Head(enumParam119):
                    var17 = enumParam119;
                case Aspect(enumParam120):
                    var17 = enumParam120;
                case BossRushStatueUnlock(enumParam121):
                    var17 = enumParam121;
            }
            item._itemData = dataItem.byId.get(var17);
        }
        var itemInf: Rows.ItemRow2 = (cast item._itemData);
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
        var var9: String;
        super.init();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam42):
                    var9 = enumParam42;
                case Active(enumParam43):
                    var9 = enumParam43;
                case Talisman(enumParam44):
                    var9 = enumParam44;
                case BagItem(enumParam45):
                    var9 = enumParam45;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam46):
                    var9 = enumParam46;
                case PreciousLoot(enumParam47):
                    var9 = enumParam47;
                case Meta(enumParam48):
                    var9 = enumParam48;
                case Perk(enumParam49):
                    var9 = enumParam49;
                case Skin(enumParam50):
                    var9 = enumParam50;
                case Head(enumParam51):
                    var9 = enumParam51;
                case Aspect(enumParam52):
                    var9 = enumParam52;
                case BossRushStatueUnlock(enumParam53):
                    var9 = enumParam53;
            }
            item3._itemData = dataItem.byId.get(var9);
        }
        var itemInf: Rows.ItemRow2 = (cast item3._itemData);
        this.tickRate = cast(itemInf.props.tick, Float);
        super.createLight(1129841, 2.0, cast(itemInf.props.height, Float) * 1.5, 0.75);
    }

    public override function initGfx(): Void {
        var var9: String;
        super.initGfx();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam97):
                    var9 = enumParam97;
                case Active(enumParam98):
                    var9 = enumParam98;
                case Talisman(enumParam99):
                    var9 = enumParam99;
                case BagItem(enumParam100):
                    var9 = enumParam100;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam101):
                    var9 = enumParam101;
                case PreciousLoot(enumParam102):
                    var9 = enumParam102;
                case Meta(enumParam103):
                    var9 = enumParam103;
                case Perk(enumParam104):
                    var9 = enumParam104;
                case Skin(enumParam105):
                    var9 = enumParam105;
                case Head(enumParam106):
                    var9 = enumParam106;
                case Aspect(enumParam107):
                    var9 = enumParam107;
                case BossRushStatueUnlock(enumParam108):
                    var9 = enumParam108;
            }
            item3._itemData = dataItem.byId.get(var9);
        }
        var itemInf: Rows.ItemRow2 = (cast item3._itemData);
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
        var var10: String;
        var eCd: tool.Cooldown;
        var var79: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var var39: Bool;
        var dotDmg: Float;
        super.fixedUpdate();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam110):
                    var10 = enumParam110;
                case Active(enumParam111):
                    var10 = enumParam111;
                case Talisman(enumParam112):
                    var10 = enumParam112;
                case BagItem(enumParam113):
                    var10 = enumParam113;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam114):
                    var10 = enumParam114;
                case PreciousLoot(enumParam115):
                    var10 = enumParam115;
                case Meta(enumParam116):
                    var10 = enumParam116;
                case Perk(enumParam117):
                    var10 = enumParam117;
                case Skin(enumParam118):
                    var10 = enumParam118;
                case Head(enumParam119):
                    var10 = enumParam119;
                case Aspect(enumParam120):
                    var10 = enumParam120;
                case BossRushStatueUnlock(enumParam121):
                    var10 = enumParam121;
            }
            item3._itemData = dataItem.byId.get(var10);
        }
        var itemInf: Rows.ItemRow2 = (cast item3._itemData);
        var area: tool.Area = new tool.Area(this.radius, this.hei);
        area.setRelativePos(this, 0.0, 0.0);
        if (area != null && ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(area, null);
        }
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterByArea(area);
        var var25: Array<Entity> = ([] : Array<Entity>);
        for (var32 in th.currents) {
            if (!var32.out) {
                var25.push(var32.e);
            }
        }
        var targets: Array<Entity> = var25;
        for (e in targets) {
            eCd = e.cd;
            var79 = cast(itemInf.props.duration2, Float) * e.cd.baseFps;
            fastCheck2 = eCd.fastCheck;
            if (eCd.fastCheck.exists(-1870659584)) {
                var39 = true;
            } else {
                eCd._setF(-1870659584, var79, false);
                var39 = false;
            }
            if (!var39) {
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
