// This file has been completely decompiled.
package en.loot;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.SpritePivot;
import ui.icon.Icon;

class PreciousItem extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem): en.loot.PreciousItem {
        var e: en.loot.PreciousItem = new en.loot.PreciousItem(lvl, x, y, i);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [16024, 35645, 38538];

    public var item: tool.InventItem;
    public var icon: Icon;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        var cdInst: tool.Cooldown.CdInst;
        super(lvl, x, y);
        this.item = i;
        this.magnetDist = cast 8;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        this.floating = false;
        this.tailColor = 16749082;
        this.needSightToMagnet = true;
        this.detectsWater = false;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        super.lockFor(0.6 + Math.random() * 0.20000000000000007);
        var cd2: tool.Cooldown = this.cd;
        var var49: Float = Math.ffloor((0.2 + Math.random() * 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(455081984);
        if (get2 == null || !(var49 < get2.frames) || !false) {
            if (var49 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var49;
                } else {
                    cdInst = new tool.Cooldown.CdInst(455081984, var49);
                    cd2.fastCheck.set(455081984, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.PreciousItem);

    public override function initGfx(): Void {
        var var14: String = "";
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam42):
                var14 = enumParam42;
            case Active(enumParam43):
                var14 = enumParam43;
            case Talisman(enumParam44):
                var14 = enumParam44;
            case BagItem(enumParam45):
                var14 = enumParam45;
            case __D_Passive:
                var14 = null;
            case Consumable(enumParam46):
                var14 = enumParam46;
            case PreciousLoot(enumParam47):
                var14 = enumParam47;
            case Meta(enumParam48):
                var14 = enumParam48;
            case Perk(enumParam49):
                var14 = enumParam49;
            case Skin(enumParam50):
                var14 = enumParam50;
            case Head(enumParam51):
                var14 = enumParam51;
            case Aspect(enumParam52):
                var14 = enumParam52;
            case BossRushStatueUnlock(enumParam53):
                var14 = enumParam53;
        }
        this.icon = Icon.createItemIcon(var14, null);
        this.icon.setCenterRatio(0.5, cast 1);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var26: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        icon2.x = var4;
        icon2.posChanged = true;
        if (this.spr != null) {
            var26 = this.spr.y;
        } else {
            var26 = (this.cy + this.yr) * 24.0;
        }
        icon2.y = var26;
        if (!this.cd.fastCheck.exists(455081984)) {
            var cd2: tool.Cooldown = this.cd;
            var var45: Float = Math.ffloor((0.2 + Math.random() * 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(455081984);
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
                        cdInst = new tool.Cooldown.CdInst(455081984, var45);
                        cd2.fastCheck.set(455081984, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this._level.fx.moneyShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
    }

    public override function pickUp(h: en.Hero): Void {
        var var79: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var21: String = "";
        var var107: Int;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var143: CdInst;
        super.pickUp(h);
        this._level.fx.pickUpMoney((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var item2: tool.InventItem = this.item;
        var kind2: tool.InventItemKind = item2.kind;
        switch (kind2) {
            case PreciousLoot(_):
                if (item2._itemData == null) {
                    dataItem = Data.item;
                    kind3 = item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam161):
                            var21 = enumParam161;
                        case Active(enumParam162):
                            var21 = enumParam162;
                        case Talisman(enumParam163):
                            var21 = enumParam163;
                        case BagItem(enumParam164):
                            var21 = enumParam164;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam165):
                            var21 = enumParam165;
                        case PreciousLoot(enumParam166):
                            var21 = enumParam166;
                        case Meta(enumParam167):
                            var21 = enumParam167;
                        case Perk(enumParam168):
                            var21 = enumParam168;
                        case Skin(enumParam169):
                            var21 = enumParam169;
                        case Head(enumParam170):
                            var21 = enumParam170;
                        case Aspect(enumParam171):
                            var21 = enumParam171;
                        case BossRushStatueUnlock(enumParam172):
                            var21 = enumParam172;
                    }
                    item2._itemData = dataItem.byId.get(var21);
                }
                var79 = Const.prettifyPrice(cast(item2._itemData.props.power, Float));
            default:
                var79 = 0;
        }
        h.addMoney(var79);
        var item3: tool.InventItem = this.item;
        var kind5: tool.InventItemKind = item3.kind;
        switch (kind5) {
            case PreciousLoot(_):
                if (item3._itemData == null) {
                    dataItem2 = Data.item;
                    kind4 = item3.kind;
                    switch (kind4) {
                        case Weapon(enumParam173):
                            var21 = enumParam173;
                        case Active(enumParam174):
                            var21 = enumParam174;
                        case Talisman(enumParam175):
                            var21 = enumParam175;
                        case BagItem(enumParam176):
                            var21 = enumParam176;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam177):
                            var21 = enumParam177;
                        case PreciousLoot(enumParam178):
                            var21 = enumParam178;
                        case Meta(enumParam179):
                            var21 = enumParam179;
                        case Perk(enumParam180):
                            var21 = enumParam180;
                        case Skin(enumParam181):
                            var21 = enumParam181;
                        case Head(enumParam182):
                            var21 = enumParam182;
                        case Aspect(enumParam183):
                            var21 = enumParam183;
                        case BossRushStatueUnlock(enumParam184):
                            var21 = enumParam184;
                    }
                    item3._itemData = dataItem2.byId.get(var21);
                }
                var107 = Const.prettifyPrice(cast(item3._itemData.props.power, Float));
            default:
                var107 = 0;
        }
        super.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: var107 }), 16760576);
        if (!this._level.cd.fastCheck.exists(134217728)) {
            var cd2: Cooldown = this._level.cd;
            var var123: Float = Math.ffloor(0.05 * this._level.cd.baseFps * 1000.0) / 1000.0;
            var var36: CdInst = cd2._getCdObject(134217728);
            if (var36 == null || !(var123 < var36.frames) || !false) {
                if (var123 <= 0.0) {
                    if (var36 != null) {
                        cd2.cdList.remove(var36);
                        var36.frames = 0.0;
                        var36.cb = null;
                        cd2.fastCheck.remove(var36.k);
                    }
                } else {
                    cd2.fastCheck.set(134217728, true);
                    if (var36 != null) {
                        var36.frames = var123;
                    } else {
                        cd2.cdList.push(new CdInst(134217728, var123));
                    }
                }
                if (null != null) {
                    if (var123 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var143 = cd2._getCdObject(134217728);
                        if (var143 == null) {
                            throw 'cannot bind onComplete(${134217728}): cooldown ${134217728} isn\'t running';
                        }
                        var143.cb = null;
                    }
                }
            }
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/inter/gold_1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.PreciousItem.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.PreciousItem.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.loot.PreciousItem.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }
}
