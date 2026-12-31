// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.NewItemDesc;
import ui.Process;
import ui.SynergyUIHandler;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_24240;
import libs.Cooldown.__ClosureCtx_24242;

class ReplaceItem extends Process {
    public static var tArrow: Float = 1.0;

    public var controller: tool.Controller.ControllerAccess;
    public var wrapper: h2d.Layers;
    public var fb: FlowBox;
    public var selection: h2d.ScaleGrid;
    public var source: Entity;
    public var item: tool.InventItem;
    public var iiLeft: tool.InventItem;
    public var iiRight: tool.InventItem;
    public var endCb: ((Bool) -> Void);
    public var niDesc: NewItemDesc;
    public var liDesc: NewItemDesc;
    public var riDesc: NewItemDesc;
    public var curDesc: NewItemDesc;
    public var liInter: h2d.Interactive;
    public var riInter: h2d.Interactive;
    public var line: HSprite;
    public var redCross: HSprite;
    public var redCrossBis: HSprite;
    public var arrowDown: HSprite;
    public var arrowLeft: HSprite;
    public var arrowRight: HSprite;
    public var backpackIco: h2d.Tile;
    public var showUIonDispose: Bool;
    public var closing: Bool;

    public function new(source: Entity, item: tool.InventItem, cb: ((Bool) -> Void)) {
        var enumParam: String;
        var equippedWeaponOn: tool.InventItem;
        var equippedWeaponOn2: tool.InventItem;
        var customStageHeight: Int;

        this.showUIonDispose = true;
        super(Main.ME);
        this.source = source;
        this.item = item;
        this.endCb = cb;
        this.closing = false;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        pr.Game.ME.hud.hide(null);
        pr.Game.ME.modalPause();
        this.controller = Boot.ME.controller.createAccess("replaceItem", true);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 2, cast 2);
        this.root.addChild(this.fb);
        this.wrapper = new h2d.Layers(this.fb);
        var zzSmooth0: Null<Bool> = null;
        var wrapper2: h2d.Object = this.wrapper;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.line.alpha = cast(v02, Float);
        if (item._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item.kind) {
                case Weapon(enumParam501):
                    enumParam = enumParam501;
                case Active(enumParam502):
                    enumParam = enumParam502;
                case Talisman(enumParam503):
                    enumParam = enumParam503;
                case BagItem(enumParam504):
                    enumParam = enumParam504;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam505):
                    enumParam = enumParam505;
                case PreciousLoot(enumParam506):
                    enumParam = enumParam506;
                case Meta(enumParam507):
                    enumParam = enumParam507;
                case Perk(enumParam508):
                    enumParam = enumParam508;
                case Skin(enumParam509):
                    enumParam = enumParam509;
                case Head(enumParam510):
                    enumParam = enumParam510;
                case Aspect(enumParam511):
                    enumParam = enumParam511;
                case BossRushStatueUnlock(enumParam512):
                    enumParam = enumParam512;
            }
            item._itemData = dataItem2.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = (cast item._itemData);
        if (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) {
            equippedWeaponOn = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        } else {
            equippedWeaponOn = pr.Game.ME.hero.inventory.getActiveOn(1);
        }
        this.iiLeft = equippedWeaponOn;
        if (item._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item.kind) {
                case Weapon(enumParam513):
                    enumParam = enumParam513;
                case Active(enumParam514):
                    enumParam = enumParam514;
                case Talisman(enumParam515):
                    enumParam = enumParam515;
                case BagItem(enumParam516):
                    enumParam = enumParam516;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam517):
                    enumParam = enumParam517;
                case PreciousLoot(enumParam518):
                    enumParam = enumParam518;
                case Meta(enumParam519):
                    enumParam = enumParam519;
                case Perk(enumParam520):
                    enumParam = enumParam520;
                case Skin(enumParam521):
                    enumParam = enumParam521;
                case Head(enumParam522):
                    enumParam = enumParam522;
                case Aspect(enumParam523):
                    enumParam = enumParam523;
                case BossRushStatueUnlock(enumParam524):
                    enumParam = enumParam524;
            }
            item._itemData = dataItem3.byId.get(enumParam);
        }
        var itemData2: Rows.ItemRow2 = (cast item._itemData);
        if (itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) {
            equippedWeaponOn2 = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        } else {
            equippedWeaponOn2 = pr.Game.ME.hero.inventory.getActiveOn(0);
        }
        this.iiRight = equippedWeaponOn2;
        this.niDesc = new NewItemDesc(this, item, this.wrapper, true);
        this.liDesc = new NewItemDesc(this, this.iiLeft, this.wrapper);
        this.riDesc = new NewItemDesc(this, this.iiRight, this.wrapper);
        this.liInter = new h2d.Interactive(0.0, 0.0, this.wrapper, null);
        this.liInter.onMove = function(e: hxd.Event) {
        if (this.curDesc != this.liDesc) {
            this.select(this.liDesc, false);
        }
    };
        this.liInter.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.select(this.liDesc, true);
            if (!this.cd.fastCheck.exists(33554432)) {
                this.onValidate();
            }
        }
    };
        this.riInter = new h2d.Interactive(0.0, 0.0, this.wrapper, null);
        this.riInter.onMove = function(e: hxd.Event) {
        if (this.curDesc != this.riDesc) {
            this.select(this.riDesc, false);
        }
    };
        this.riInter.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.select(this.riDesc, true);
            if (!this.cd.fastCheck.exists(33554432)) {
                this.onValidate();
            }
        }
    };
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var wrapper3: h2d.Object = this.wrapper;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite6: HSprite = new HSprite(Assets.ui, "redCross", 0);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite6);
        }
        var pivot3: SpritePivot = hSprite6.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite6.smooth = zzSmooth1;
        }
        this.redCross = hSprite6;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var zzSmooth2: Null<Bool> = null;
        var wrapper4: h2d.Object = this.wrapper;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "redCross", 0);
        if (wrapper4 != null) {
            wrapper4.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(centerFactorX2, Float);
        pivot4.centerFactorY = cast(centerFactorY2, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.redCrossBis = hSprite2;
        this.selection = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.wrapper.addChild(this.selection);
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        var zzSmooth3: Null<Bool> = null;
        var wrapper5: h2d.Object = this.wrapper;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowDown", 0);
        if (wrapper5 != null) {
            wrapper5.addChild(hSprite3);
        }
        var pivot5: SpritePivot = hSprite3.pivot;
        pivot5.centerFactorX = cast(centerFactorX3, Float);
        pivot5.centerFactorY = cast(centerFactorY3, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite3.smooth = zzSmooth3;
        }
        this.arrowDown = hSprite3;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.5;
        var zzSmooth4: Null<Bool> = null;
        var wrapper6: h2d.Object = this.wrapper;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (wrapper6 != null) {
            wrapper6.addChild(hSprite4);
        }
        var pivot6: SpritePivot = hSprite4.pivot;
        pivot6.centerFactorX = cast(centerFactorX4, Float);
        pivot6.centerFactorY = cast(centerFactorY4, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite4.smooth = zzSmooth4;
        }
        this.arrowLeft = hSprite4;
        var centerFactorX5: Null<Float> = 0.5;
        var centerFactorY5: Null<Float> = 0.5;
        var zzSmooth5: Null<Bool> = null;
        var wrapper7: h2d.Object = this.wrapper;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (wrapper7 != null) {
            wrapper7.addChild(hSprite5);
        }
        var pivot7: SpritePivot = hSprite5.pivot;
        pivot7.centerFactorX = cast(centerFactorX5, Float);
        pivot7.centerFactorY = cast(centerFactorY5, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (zzSmooth5 != null) {
            hSprite5.smooth = zzSmooth5;
        }
        this.arrowRight = hSprite5;
        this.backpackIco = Assets.ui.getTile("btnBackpack");
        var backpackIco: h2d.Tile = this.backpackIco;
        backpackIco.dx = -Std.int(0.0 * backpackIco.width);
        backpackIco.dy = -Std.int(0.0 * backpackIco.height);
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack");
        backpackTile.dx = -Std.int(0.0 * backpackTile.width);
        backpackTile.dy = -Std.int(0.0 * backpackTile.height);
        var info: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = { acts: [10, 12, 26, 27], label: Lang.t.get("Défiler", null), cond: function(): Bool {
        var equippedWeaponOn: Bool;
        var arg0LiDesc: NewItemDesc = this.liDesc;
        if (!((arg0LiDesc.scrollableMask == null ? false : arg0LiDesc.scrollableContentHeight > arg0LiDesc.scrollableMask.height))) {
            var arg0RiDesc: NewItemDesc = this.riDesc;
            if (arg0RiDesc.scrollableMask == null) {
                equippedWeaponOn = false;
            } else {
                equippedWeaponOn = arg0RiDesc.scrollableContentHeight > arg0RiDesc.scrollableMask.height;
            }
        } else {
            equippedWeaponOn = true;
        }
        if (!equippedWeaponOn) {
            var arg0NiDesc: NewItemDesc = this.niDesc;
            if (arg0NiDesc.scrollableMask == null) {
                return false;
            }
            return arg0NiDesc.scrollableContentHeight > arg0NiDesc.scrollableMask.height;
        }
        return true;
    } };
        var info2: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); } = { acts: [21], label: Lang.t.get("Garder en réserve", null), cond: function(): Bool {
        var enumParam2: String;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item.kind) {
                case Weapon(enumParam36):
                    enumParam2 = enumParam36;
                case Active(enumParam37):
                    enumParam2 = enumParam37;
                case Talisman(enumParam38):
                    enumParam2 = enumParam38;
                case BagItem(enumParam39):
                    enumParam2 = enumParam39;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam40):
                    enumParam2 = enumParam40;
                case PreciousLoot(enumParam41):
                    enumParam2 = enumParam41;
                case Meta(enumParam42):
                    enumParam2 = enumParam42;
                case Perk(enumParam43):
                    enumParam2 = enumParam43;
                case Skin(enumParam44):
                    enumParam2 = enumParam44;
                case Head(enumParam45):
                    enumParam2 = enumParam45;
                case Aspect(enumParam46):
                    enumParam2 = enumParam46;
                case BossRushStatueUnlock(enumParam47):
                    enumParam2 = enumParam47;
            }
            item._itemData = dataItem.byId.get(enumParam2);
        }
        var itemData3: Rows.ItemRow2 = (cast item._itemData);
        return (itemData3.group == 4 || itemData3.group == 5 || itemData3.group == 6) && pr.Game.ME.hero.inventory.canPutInBackpack(item);
    }, onAdd: (cLbl) -> cLbl.addCustomIconAt(1, this.backpackIco) };
        if (item._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item.kind) {
                case Weapon(enumParam525):
                    enumParam = enumParam525;
                case Active(enumParam526):
                    enumParam = enumParam526;
                case Talisman(enumParam527):
                    enumParam = enumParam527;
                case BagItem(enumParam528):
                    enumParam = enumParam528;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam529):
                    enumParam = enumParam529;
                case PreciousLoot(enumParam530):
                    enumParam = enumParam530;
                case Meta(enumParam531):
                    enumParam = enumParam531;
                case Perk(enumParam532):
                    enumParam = enumParam532;
                case Skin(enumParam533):
                    enumParam = enumParam533;
                case Head(enumParam534):
                    enumParam = enumParam534;
                case Aspect(enumParam535):
                    enumParam = enumParam535;
                case BossRushStatueUnlock(enumParam536):
                    enumParam = enumParam536;
            }
            item._itemData = dataItem4.byId.get(enumParam);
        }
        var itemData4: Rows.ItemRow2 = (cast item._itemData);

        super.createControlLabel(cast ([(cast info : { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }), info2, { acts: [(itemData4.group != 4 && itemData4.group != 5 && itemData4.group != 6 ? 21 : 20)], label: Lang.t.get("Inverser", null), cond: (null : (Void -> Bool)) }, { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curDesc != null }, { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
        this.curDesc = null;
        this.onResize();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight = hxd.Window.getInstance().get_height();
        }
        fb2.y -= customStageHeight;
        this.fControlLabel.alpha = 0.0;

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function onValidate(): Void {
        this.cd._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        this.select(this.curDesc, true);
        this.item.posID = this.curDesc.ii.posID;
        var i: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(this.curDesc.ii);
        (new en.inter.ItemDrop(this.source._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, false, false)).init();
        this.endCb(true);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        SynergyUIHandler.resetIncludedAndExcluded();
        this.closing = true;
        this.cd._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(cd2: Dynamic): Void { this.fControlLabel.alpha = cast(cd2, Float); }, null, 0.0, null, 100.0);
        this.tw.create_(function(): Dynamic { return this.fb.y; }, function(cd2: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(cd2, Float);
    }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
        if (pr.Game.ME != null) {
            pr.Game.ME.resume();
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        this.endCb(false);
    }

    public function onSwap(): Void {
        var layoutKey: String;
        var enumParam: String;
        var liDesc: NewItemDesc;
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        var leftIsSelected: Bool = this.curDesc == this.liDesc;
        var xLeft: Float = this.liDesc.x;
        var xRight: Float = this.riDesc.x;
        var t: NewItemDesc = this.liDesc;
        this.liDesc = this.riDesc;
        this.riDesc = t;
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.liDesc.x; }, function(_setV: Dynamic) {
        var arg0LiDesc: NewItemDesc = this.liDesc;
        arg0LiDesc.x = cast(_setV, Float);
    }, null, xLeft, null, 200.0);
        _tween = this.tw.create_(function(): Dynamic { return this.riDesc.x; }, function(_setV: Dynamic) {
        var arg0RiDesc: NewItemDesc = this.riDesc;
        arg0RiDesc.x = cast(_setV, Float);
    }, null, xRight, null, 200.0);
        var heroInventory: tool.Inventory = pr.Game.ME.hero.inventory;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(enumParam182):
                    enumParam = enumParam182;
                case Active(enumParam183):
                    enumParam = enumParam183;
                case Talisman(enumParam184):
                    enumParam = enumParam184;
                case BagItem(enumParam185):
                    enumParam = enumParam185;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam186):
                    enumParam = enumParam186;
                case PreciousLoot(enumParam187):
                    enumParam = enumParam187;
                case Meta(enumParam188):
                    enumParam = enumParam188;
                case Perk(enumParam189):
                    enumParam = enumParam189;
                case Skin(enumParam190):
                    enumParam = enumParam190;
                case Head(enumParam191):
                    enumParam = enumParam191;
                case Aspect(enumParam192):
                    enumParam = enumParam192;
                case BossRushStatueUnlock(enumParam193):
                    enumParam = enumParam193;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = (cast item._itemData);
        heroInventory.swapItems(itemData.group == 4 || itemData.group == 5 || itemData.group == 6);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_switch_weapon.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        if (this.curDesc != null) {
            if (leftIsSelected) {
                liDesc = this.liDesc;
            } else {
                liDesc = this.riDesc;
            }
            this.curDesc = liDesc;
            var tw4: Tweenie = this.tw;
            var value: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            layoutKey = "ts_speedCursor";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return this.liDesc.alpha; }, function(_setV: Dynamic): Void { this.liDesc.alpha = cast(_setV, Float); }, null, value, cast(v02, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var value2: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            layoutKey = "ts_speedCursor";
            var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return this.riDesc.alpha; }, function(_setV: Dynamic): Void { this.riDesc.alpha = cast(_setV, Float); }, null, value2, cast(v03, Float) * 1000.0);
        }
    }

    public function select(newDesc: NewItemDesc, instant: Bool): Void {
                var enumParam: String;
        var fn: (Void -> Float);
        var offDesc: NewItemDesc;
        var prevDesc: NewItemDesc = this.curDesc;
        this.curDesc = newDesc;
        if (this.curDesc != null) {
            SynergyUIHandler.setExcludedItems([this.curDesc.ii]);
            this.resizeDescs();
        }
        if (this.curDesc != null && prevDesc != this.curDesc) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        if (this.curDesc == null) {
            var nextSelX: Float = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).x;
            var nextSelY: Float = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).y;
            var selection3: h2d.ScaleGrid = this.selection;
            var selX: Float = (nextSelX - Std.int(this.get_pixelScale() * 4.0));
            var selY: Float = (nextSelY - Std.int(this.get_pixelScale() * 4.0));
            selection3.x = selX;
            selection3.y = selY;
            this.selection.set_width(Std.int((this.niDesc.wid + (Std.int(this.get_pixelScale() * 7.0))) / this.get_pixelScale()));
            this.selection.set_height(Std.int((this.niDesc.hei + (Std.int(this.get_pixelScale() * 7.0))) / this.get_pixelScale()));
            this.redCross.set_visible(false);
            this.redCrossBis.set_visible(false);
            this.arrowDown.set_visible(false);
            this.riDesc.alpha = this.liDesc.alpha = 1.0;
            return;
        }
        this.arrowLeft.set_visible(this.arrowRight.set_visible(false));
        this.fControlLabel.reflow();
        this.selection.set_visible(true);
        this.redCross.set_visible(true);
        this.arrowDown.set_visible(true);
        var nextSelX: Float = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).x;
        var nextSelY: Float = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).y;
        var selection5: h2d.ScaleGrid = this.selection;
        var selX2: Float = (nextSelX - Std.int(this.get_pixelScale() * 4.0));
        var selY2: Float = (nextSelY - Std.int(this.get_pixelScale() * 4.0));
        selection5.x = selX2;
        selection5.y = selY2;
        this.selection.set_width(Std.int((this.curDesc.wid + (Std.int(this.get_pixelScale() * 7.0))) / this.get_pixelScale()));
        this.selection.set_height(Std.int((this.curDesc.hei + (Std.int(this.get_pixelScale() * 7.0))) / this.get_pixelScale()));
        if (instant) {
            var niDesc: NewItemDesc = this.niDesc;
            niDesc.x = this.curDesc.x;
            this.riDesc.alpha = this.liDesc.alpha = 0.5;
            if (this.riDesc != this.curDesc) {
                this.riDesc.alpha = 1.0;
            }
            if (this.liDesc != this.curDesc) {
                this.liDesc.alpha = 1.0;
            }
        } else {
            var tw1 = this.tw;
            var to1: Float = this.curDesc.x;
            var key: String;
            key = "ts_speedCursor";
            var v1: Null<Float> = (cast Data.gui.byId.get(key) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v1 == null) {
                throw "Castle - GUI : there is no float value for " + key;
            }
            tw1.create_(function(): Dynamic { return this.niDesc.x; }, function(_setV: Dynamic): Void {
                var nd: NewItemDesc = this.niDesc;
                nd.x = cast(_setV, Float);
            }, null, to1, null, v1 * 1000.0);
            var tw2 = this.tw;
            var to2: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            key = "ts_speedCursor";
            var v2: Null<Float> = (cast Data.gui.byId.get(key) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v2 == null) {
                throw "Castle - GUI : there is no float value for " + key;
            }
            tw2.create_(function(): Dynamic { return this.liDesc.alpha; }, function(_setV: Dynamic): Void { this.liDesc.alpha = cast(_setV, Float); }, null, to2, null, v2 * 1000.0);
            var tw3 = this.tw;
            var to3: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            key = "ts_speedCursor";
            var v3: Null<Float> = (cast Data.gui.byId.get(key) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v3 == null) {
                throw "Castle - GUI : there is no float value for " + key;
            }
            tw3.create_(function(): Dynamic { return this.riDesc.alpha; }, function(_setV: Dynamic): Void { this.riDesc.alpha = cast(_setV, Float); }, null, to3, null, v3 * 1000.0);
            }
        var redCross: HSprite = this.redCross;
        redCross.x = this.curDesc.x + (this.curDesc.wid >> 1);
        redCross.y = this.curDesc.y + (this.curDesc.hei >> 1);
        var curDescIi: tool.InventItem = this.curDesc.ii;
        if (curDescIi._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (curDescIi.kind) {
                case Weapon(enumParam336):
                    enumParam = enumParam336;
                case Active(enumParam337):
                    enumParam = enumParam337;
                case Talisman(enumParam338):
                    enumParam = enumParam338;
                case BagItem(enumParam339):
                    enumParam = enumParam339;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam340):
                    enumParam = enumParam340;
                case PreciousLoot(enumParam341):
                    enumParam = enumParam341;
                case Meta(enumParam342):
                    enumParam = enumParam342;
                case Perk(enumParam343):
                    enumParam = enumParam343;
                case Skin(enumParam344):
                    enumParam = enumParam344;
                case Head(enumParam345):
                    enumParam = enumParam345;
                case Aspect(enumParam346):
                    enumParam = enumParam346;
                case BossRushStatueUnlock(enumParam347):
                    enumParam = enumParam347;
            }
            curDescIi._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = (cast curDescIi._itemData);
        if ((itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && (curDescIi.hasTag("DualWeaponBase") || curDescIi.hasTag("DualWeaponOffhand"))) {
            this.redCrossBis.set_visible(true);
            if (this.curDesc == this.liDesc) {
                offDesc = this.riDesc;
            } else {
                offDesc = this.liDesc;
            }
            var redCrossBis: HSprite = this.redCrossBis;
            redCrossBis.x = offDesc.x + (offDesc.wid >> 1);
            redCrossBis.y = offDesc.y + (offDesc.hei >> 1);
        }
        this.showArrow();
    }

    public function showArrow(): Void {
        if (this.curDesc == null) {
            return;
        }
        var cd2: Cooldown = this.cd;
        cd2._setCd(197132288, ReplaceItem.tArrow * this.cd.baseFps, false, null);
        var m: Int = 15;
        var arrowDown: HSprite = this.arrowDown;
        arrowDown.x = this.curDesc.x + this.curDesc.wid * 0.5;
        var tw2: Tweenie = this.tw;
        var n: Int = (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m);
        var n2: Int = this.fb.get_innerHeight() >> 1;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.arrowDown.y; }, function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.y = cast(_setV, Float);
    }, (n : Float), n2 + Std.int(this.get_pixelScale() * m), TType.TLinear, ReplaceItem.tArrow * 1000.0);
        var tw3: Tweenie = this.tw;
        _tween = tw3.create_(function(): Dynamic { return this.arrowDown.alpha; }, function(_setV: Dynamic) {
        this.arrowDown.alpha = cast(_setV, Float);
    }, cast 0, 1.0, TType.TLinear, ReplaceItem.tArrow * 1000.0);
    }

    public function noValidationFeedback(): Void {
        var self = this;
        var cd2: Cooldown = this.cd;
        var value: Float = 0.5 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(201326592)) {
            flag = true;
        } else {
            cd2._setCd(201326592, value, false, null);
            flag = false;
        }
        if (flag) {
            return;
        }
        for (i in 0...3) {
            this.delayer.addS(null, function() {
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var circleLeft: HSprite = new HSprite(Assets.fx, "fxHalo", 0);
        var zzParent0: h2d.Object = null;
        if (zzParent0 != null) {
            zzParent0.addChild(circleLeft);
        }
        var circleLeftPivot: SpritePivot = circleLeft.pivot;
        circleLeftPivot.centerFactorX = cast(centerFactorX, Float);
        circleLeftPivot.centerFactorY = cast(centerFactorY, Float);
        circleLeftPivot.usingFactor = true;
        circleLeftPivot.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            circleLeft.smooth = zzSmooth6;
        }
        circleLeft.scaleX = 0.0;
        circleLeft.scaleY = 0.0;
        var arg0Wrapper: h2d.Layers = self.wrapper;
        arg0Wrapper.addChildAt(circleLeft, (self.wrapper.getChildIndex(self.arrowLeft) - 1));
        var arrowLeftX: Float = self.arrowLeft.x;
        var arrowLeftY: Float = self.arrowLeft.y;
        circleLeft.x = arrowLeftX;
        circleLeft.y = arrowLeftY;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var circleRight: HSprite = new HSprite(Assets.fx, "fxHalo", 0);
        var zzParent1: h2d.Object = null;
        if (zzParent1 != null) {
            zzParent1.addChild(circleRight);
        }
        var circleRightPivot: SpritePivot = circleRight.pivot;
        circleRightPivot.centerFactorX = cast(centerFactorX2, Float);
        circleRightPivot.centerFactorY = cast(centerFactorY2, Float);
        circleRightPivot.usingFactor = true;
        circleRightPivot.isUndefined = false;
        var zzSmooth7: Null<Bool> = null;
        if (zzSmooth7 != null) {
            circleRight.smooth = zzSmooth7;
        }
        circleRight.scaleX = 0.0;
        circleRight.scaleY = 0.0;
        var arg0Wrapper2: h2d.Layers = self.wrapper;
        arg0Wrapper2.addChildAt(circleRight, (self.wrapper.getChildIndex(self.arrowLeft) - 1));
        var arrowRightX: Float = self.arrowRight.x;
        var arrowRightY: Float = self.arrowRight.y;
        circleRight.x = arrowRightX;
        circleRight.y = arrowRightY;
        self.createChildProcess(function(process: Pkg_libs_Process): Void {
            var centerFactorX: HSprite = circleLeft;
            centerFactorX.alpha -= 0.075 * self.tmod;
            var circleRight2: HSprite = circleRight;
            circleRight2.alpha -= 0.075 * self.tmod;
            var circleLeft2: HSprite = circleLeft;
            var centerFactorY2: Float = circleLeft2.scaleX + 0.1 * self.tmod;
            circleLeft2.scaleX = centerFactorY2;
            var circleLeft3: HSprite = circleLeft;
            var scaleY: Float = circleLeft3.scaleY + 0.1 * self.tmod;
            circleLeft3.scaleY = scaleY;
            var circleRight3: HSprite = circleRight;
            var scaleX: Float = circleRight3.scaleX + 0.1 * self.tmod;
            circleRight3.scaleX = scaleX;
            var circleRight4: HSprite = circleRight;
            var scaleY2: Float = circleRight4.scaleY + 0.1 * self.tmod;
            circleRight4.scaleY = scaleY2;
            var alpha2: Float = circleLeft.alpha;
            if (!(0.0 >= alpha2)) {
                var alpha3: Float = circleRight.alpha;
                if (alpha3 <= 0.0) {
                    process.destroyed = true;
                }
            } else {
                process.destroyed = true;
            }
        }, function(process: Pkg_libs_Process): Void {
            if (circleLeft != null && circleLeft.parent != null) {
                circleLeft.parent.removeChild(circleLeft);
            }
            if (circleRight != null && circleRight.parent != null) {
                circleRight.parent.removeChild(circleRight);
            }
        }, null);
    }, i * 0.15);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null && this.showUIonDispose) {
            pr.Game.ME.hud.show(null);
        }
    }

    public function resizeDescs(): Void {
        this.niDesc.onResize();
        this.riDesc.onResize();
        this.liDesc.onResize();
    }

    public override function onResize(): Void {
        inline function setPos(o: h2d.Object, x: Float, y: Float): Void {
            o.x = x;
            o.y = y;
        }
        super.onResize();
        this.fControlLabel.reflow();
        var wid: Int = Std.int(this.liDesc.wid + this.riDesc.wid + Std.int(this.get_pixelScale() * 10.0));
        var hei: Int = Std.int(this.riDesc.hei + this.niDesc.hei + Std.int(this.get_pixelScale() * 10.0));
        var line2: HSprite = this.line;
        line2.scaleX = wid;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.scaleY = pixelScale;
        var line5: HSprite = this.line;
        var line3: HSprite = this.line;
        var iPoint: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData.x, frameData.y);
            line3.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            if (line3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(line3.pivot.coordX + realX2);
                iPoint.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid * line3.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (line3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(line3.pivot.coordX);
                iPoint.y = -Std.int(line3.pivot.coordY);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = iPoint.x;
        line3.rawTile.dy = iPoint.y;
                setPos(line5, 0.0, Std.int(hei - line3.rawTile.height * this.line.scaleY) >> 1);
        var redCross: HSprite = this.redCross;
        var pixelScale2: Float = this.get_pixelScale();
        redCross.scaleX = pixelScale2;
        redCross.scaleY = pixelScale2;
        var redCrossBis: HSprite = this.redCrossBis;
        var pixelScale3: Float = this.get_pixelScale();
        redCrossBis.scaleX = pixelScale3;
        redCrossBis.scaleY = pixelScale3;
        var arrowDown: HSprite = this.arrowDown;
        var pixelScale4: Float = this.get_pixelScale();
        arrowDown.scaleX = pixelScale4;
        arrowDown.scaleY = pixelScale4;
        var arrowLeft2: HSprite = this.arrowLeft;
        var pixelScale5: Float = this.get_pixelScale();
        arrowLeft2.scaleX = pixelScale5;
        arrowLeft2.scaleY = pixelScale5;
        var arrowRight2: HSprite = this.arrowRight;
        var pixelScale6: Float = this.get_pixelScale();
        arrowRight2.scaleX = pixelScale6;
        arrowRight2.scaleY = pixelScale6;
        var arrowRight3: HSprite = this.arrowRight;
        arrowRight3.scaleX *= -1.0;
        var liDesc: NewItemDesc = this.liDesc;
        var x2: Float = (wid >> 1) - this.liDesc.wid - Std.int(this.get_pixelScale() * 2.0);
        var n: Int = Std.int(this.get_pixelScale() * 3.0);
        liDesc.x = x2;
        liDesc.y = (hei >> 1) + n;
        var riDesc: NewItemDesc = this.riDesc;
        var n2: Int = Std.int(this.get_pixelScale() * 2.0);
        riDesc.x = (wid >> 1) + n2;
        riDesc.y = this.liDesc.y;
        var niDesc: NewItemDesc = this.niDesc;
        var x3: Float = wid - this.niDesc.wid >> 1;
        var n3: Int = (hei >> 1) - this.niDesc.hei;
        var n4: Int = Std.int(this.get_pixelScale() * 3.0);
        niDesc.x = x3;
        niDesc.y = n3 - n4;
        var arrowLeft3: HSprite = this.arrowLeft;
        var x4: Float = this.niDesc.x - Std.int(this.get_pixelScale() * 30.0) + Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowLeft3.x = x4;
        arrowLeft3.y = this.niDesc.y + (this.niDesc.hei >> 1);
        var arrowRight4: HSprite = this.arrowRight;
        var x5: Float = this.niDesc.x + this.niDesc.wid + Std.int(this.get_pixelScale() * 30.0) - Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowRight4.x = x5;
        arrowRight4.y = this.niDesc.y + (this.niDesc.hei >> 1);
        var liInter: h2d.Interactive = this.liInter;
        liInter.x = this.liDesc.x;
        liInter.y = this.liDesc.y;
        this.liInter.width = this.liDesc.wid;
        this.liInter.height = this.liDesc.hei;
        var riInter: h2d.Interactive = this.riInter;
        riInter.x = this.riDesc.x;
        riInter.y = this.riDesc.y;
        this.riInter.width = this.riDesc.wid;
        this.riInter.height = this.riDesc.hei;
        var selection: h2d.ScaleGrid = this.selection;
        var pixelScale7: Float = this.get_pixelScale();
        selection.scaleX = pixelScale7;
        selection.scaleY = pixelScale7;
        this.select(this.curDesc, true);
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var x6: Float = Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - wid) >> 1;
        var y2: Int = Std.int(this.fControlLabel.y - hei) >> 1;
        fb2.x = x6;
        fb2.y = y2;
    }

    public override function update(): Void {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var fn: (Void -> Dynamic);
        var fn2: (Void -> Float);
        var fn3: ((Dynamic) -> Void);
        var fn4: ((Float) -> Void);
        var fn5: (Void -> Dynamic);
        var fn6: (Void -> Float);
        var fn7: ((Dynamic) -> Void);
        var fn8: ((Float) -> Void);
        var parent: tool.Controller;
        var n: Int;
        var flag: Bool;
        var n2: Int;
        var flag2: Bool;
        var n3: Int;
        var flag3: Bool;
        var fn9: (Void -> Dynamic);
        var fn10: (Void -> Float);
        var fn11: ((Dynamic) -> Void);
        var fn12: ((Float) -> Void);
        var fn13: (Void -> Dynamic);
        var fn14: (Void -> Float);
        var fn15: ((Dynamic) -> Void);
        var fn16: ((Float) -> Void);
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var isDown: Bool = controller7.isDown(27);
            var isDown2: Bool;
            if (!isDown) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                isDown2 = controller2.isDown(12);
            } else {
                isDown2 = true;
            }
            var flag4: Bool;
            if (!isDown2) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var n4: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller8.getCameraSticks(true);
                var rightDeadZone2: Null<Float> = controller8.rightDeadZone;
                var axisValue: Float = controller8.axisValue(31, 29, cameraSticks, rightDeadZone2, n4);
                flag4 = axisValue < 0.0;
            } else {
                flag4 = true;
            }
            if (flag4) {
                var niDesc2: NewItemDesc = this.niDesc;
                if ((((niDesc2.scrollableMask == null ? false : niDesc2.scrollableContentHeight > niDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent2: h2d.Layers = niDesc2.scrollableContent;
                    var y: Float = scrollableContent2.y - Std.int(niDesc2.get_pixelScale() * 5.0);
                    scrollableContent2.y = y;
                    var scrollableContentY: Float = niDesc2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        var scrollableContent3: h2d.Layers = niDesc2.scrollableContent;
                        scrollableContent3.y = 0.0;
                    }
                    if (((niDesc2.scrollableContent.y + niDesc2.scrollableContentHeight) : Float) < niDesc2.scrollableMask.height) {
                        var scrollableContent4: h2d.Layers = niDesc2.scrollableContent;
                        scrollableContent4.y = niDesc2.scrollableMask.height - niDesc2.scrollableContentHeight;
                    }
                }
                var liDesc2: NewItemDesc = this.liDesc;
                if ((((liDesc2.scrollableMask == null ? false : liDesc2.scrollableContentHeight > liDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent5: h2d.Layers = liDesc2.scrollableContent;
                    var y2: Float = scrollableContent5.y - Std.int(liDesc2.get_pixelScale() * 5.0);
                    scrollableContent5.y = y2;
                    var scrollableContentY2: Float = liDesc2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        var scrollableContent6: h2d.Layers = liDesc2.scrollableContent;
                        scrollableContent6.y = 0.0;
                    }
                    if (((liDesc2.scrollableContent.y + liDesc2.scrollableContentHeight) : Float) < liDesc2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers = liDesc2.scrollableContent;
                        scrollableContent7.y = liDesc2.scrollableMask.height - liDesc2.scrollableContentHeight;
                    }
                }
                var riDesc2: NewItemDesc = this.riDesc;
                if ((((riDesc2.scrollableMask == null ? false : riDesc2.scrollableContentHeight > riDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent8: h2d.Layers = riDesc2.scrollableContent;
                    var y3: Float = scrollableContent8.y - Std.int(riDesc2.get_pixelScale() * 5.0);
                    scrollableContent8.y = y3;
                    var scrollableContentY3: Float = riDesc2.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        var scrollableContent9: h2d.Layers = riDesc2.scrollableContent;
                        scrollableContent9.y = 0.0;
                    }
                    if (((riDesc2.scrollableContent.y + riDesc2.scrollableContentHeight) : Float) < riDesc2.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers = riDesc2.scrollableContent;
                        scrollableContent10.y = riDesc2.scrollableMask.height - riDesc2.scrollableContentHeight;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var isDown3: Bool = controller9.isDown(26);
            var isDown4: Bool;
            if (!isDown3) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                isDown4 = controller3.isDown(10);
            } else {
                isDown4 = true;
            }
            var flag5: Bool;
            if (!isDown4) {
                var controller10: tool.Controller.ControllerAccess = this.controller;
                var n5: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller10.getCameraSticks(true);
                var rightDeadZone3: Null<Float> = controller10.rightDeadZone;
                var axisValue2: Float = controller10.axisValue(31, 29, cameraSticks2, rightDeadZone3, n5);
                flag5 = axisValue2 > 0.0;
            } else {
                flag5 = true;
            }
            if (flag5) {
                var niDesc3: NewItemDesc = this.niDesc;
                if ((((niDesc3.scrollableMask == null ? false : niDesc3.scrollableContentHeight > niDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent11: h2d.Layers = niDesc3.scrollableContent;
                    var y4: Float = scrollableContent11.y + Std.int(niDesc3.get_pixelScale() * 5.0);
                    scrollableContent11.y = y4;
                    var scrollableContentY4: Float = niDesc3.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        var scrollableContent12: h2d.Layers = niDesc3.scrollableContent;
                        scrollableContent12.y = 0.0;
                    }
                    if (((niDesc3.scrollableContent.y + niDesc3.scrollableContentHeight) : Float) < niDesc3.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers = niDesc3.scrollableContent;
                        scrollableContent13.y = niDesc3.scrollableMask.height - niDesc3.scrollableContentHeight;
                    }
                }
                var liDesc3: NewItemDesc = this.liDesc;
                if ((((liDesc3.scrollableMask == null ? false : liDesc3.scrollableContentHeight > liDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent14: h2d.Layers = liDesc3.scrollableContent;
                    var y5: Float = scrollableContent14.y + Std.int(liDesc3.get_pixelScale() * 5.0);
                    scrollableContent14.y = y5;
                    var scrollableContentY5: Float = liDesc3.scrollableContent.y;
                    if (scrollableContentY5 > 0.0) {
                        var scrollableContent15: h2d.Layers = liDesc3.scrollableContent;
                        scrollableContent15.y = 0.0;
                    }
                    if (((liDesc3.scrollableContent.y + liDesc3.scrollableContentHeight) : Float) < liDesc3.scrollableMask.height) {
                        var scrollableContent16: h2d.Layers = liDesc3.scrollableContent;
                        scrollableContent16.y = liDesc3.scrollableMask.height - liDesc3.scrollableContentHeight;
                    }
                }
                var riDesc3: NewItemDesc = this.riDesc;
                if ((((riDesc3.scrollableMask == null ? false : riDesc3.scrollableContentHeight > riDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent17: h2d.Layers = riDesc3.scrollableContent;
                    var y6: Float = scrollableContent17.y + Std.int(riDesc3.get_pixelScale() * 5.0);
                    scrollableContent17.y = y6;
                    var scrollableContentY6: Float = riDesc3.scrollableContent.y;
                    if (scrollableContentY6 > 0.0) {
                        var scrollableContent18: h2d.Layers = riDesc3.scrollableContent;
                        scrollableContent18.y = 0.0;
                    }
                    if (((riDesc3.scrollableContent.y + riDesc3.scrollableContentHeight) : Float) < riDesc3.scrollableMask.height) {
                        var scrollableContent19: h2d.Layers = riDesc3.scrollableContent;
                        scrollableContent19.y = riDesc3.scrollableMask.height - riDesc3.scrollableContentHeight;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var isPressedDir: Bool = controller11.isPressedDir(11);
            var isPressedDir2: Bool;
            if (!isPressedDir) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                isPressedDir2 = controller4.isPressedDir(13);
            } else {
                isPressedDir2 = true;
            }
            if (isPressedDir2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                if (this.curDesc == null) {
                    var controller12: tool.Controller.ControllerAccess = this.controller;
                    var liDesc: NewItemDesc = (controller12.isPressedDir(11) ? this.liDesc : this.riDesc);
                    this.select(liDesc, false);
                } else {
                    if (this.curDesc == this.liDesc && this.controller.isPressedDir(13)) {
                        this.select(this.riDesc, false);
                    } else {
                        var isPressedDir3: Bool;
                        if (this.curDesc == this.riDesc) {
                            var controller14: tool.Controller.ControllerAccess = this.controller;
                            isPressedDir3 = controller14.isPressedDir(11);
                        } else {
                            isPressedDir3 = false;
                        }
                        if (isPressedDir3) {
                            this.select(this.liDesc, false);
                        }
                    }
                }
            } else {
                var controller15: tool.Controller.ControllerAccess = this.controller;
                if (controller15.isPressed(14)) {
                    if (this.curDesc != null) {
                        this.onValidate();
                    } else {
                        this.noValidationFeedback();
                    }
                } else {
                    var controller5: tool.Controller.ControllerAccess = this.controller;
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var enumParam:String;
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam2099):
                                enumParam = enumParam2099;
                            case Active(enumParam2100):
                                enumParam = enumParam2100;
                            case Talisman(enumParam2101):
                                enumParam = enumParam2101;
                            case BagItem(enumParam2102):
                                enumParam = enumParam2102;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam2103):
                                enumParam = enumParam2103;
                            case PreciousLoot(enumParam2104):
                                enumParam = enumParam2104;
                            case Meta(enumParam2105):
                                enumParam = enumParam2105;
                            case Perk(enumParam2106):
                                enumParam = enumParam2106;
                            case Skin(enumParam2107):
                                enumParam = enumParam2107;
                            case Head(enumParam2108):
                                enumParam = enumParam2108;
                            case Aspect(enumParam2109):
                                enumParam = enumParam2109;
                            case BossRushStatueUnlock(enumParam2110):
                                enumParam = enumParam2110;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item3._itemData);
                    if (controller5.isPressed((itemData.group != 4 && itemData.group != 5 && itemData.group != 6 ? 21 : 20))) {
                        this.onSwap();
                    } else {
                        var item4: tool.InventItem = this.item;
                        if (item4._itemData == null) {
                            var enumParam:String;
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind3: tool.InventItemKind = item4.kind;
                            switch (kind3) {
                                case Weapon(enumParam2111):
                                    enumParam = enumParam2111;
                                case Active(enumParam2112):
                                    enumParam = enumParam2112;
                                case Talisman(enumParam2113):
                                    enumParam = enumParam2113;
                                case BagItem(enumParam2114):
                                    enumParam = enumParam2114;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam2115):
                                    enumParam = enumParam2115;
                                case PreciousLoot(enumParam2116):
                                    enumParam = enumParam2116;
                                case Meta(enumParam2117):
                                    enumParam = enumParam2117;
                                case Perk(enumParam2118):
                                    enumParam = enumParam2118;
                                case Skin(enumParam2119):
                                    enumParam = enumParam2119;
                                case Head(enumParam2120):
                                    enumParam = enumParam2120;
                                case Aspect(enumParam2121):
                                    enumParam = enumParam2121;
                                case BossRushStatueUnlock(enumParam2122):
                                    enumParam = enumParam2122;
                            }
                            item4._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData2 = (cast item4._itemData);
                        var isPressed: Bool;
                        if (itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) {
                            var controller6: tool.Controller.ControllerAccess = this.controller;
                            isPressed = controller6.isPressed(21);
                        } else {
                            isPressed = false;
                        }
                        if (isPressed) {
                            if (pr.Game.ME.hero.inventory.canPutInBackpack(this.item)) {
                                this.showUIonDispose = false;
                                SynergyUIHandler.resetIncludedAndExcluded();
                                this.closing = true;
                                var cd2: Cooldown = this.cd;
                                cd2._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                                var tw2: Tweenie = this.tw;
                                tw2.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(alpha: Dynamic): Void { this.fControlLabel.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);
                                var tw3: Tweenie = this.tw;
                                tw3.create_(function(): Dynamic { return this.fb.y; }, function(alpha: Dynamic) {
                                    var arg0Fb: FlowBox = this.fb;
                                    arg0Fb.y = cast(alpha, Float);
                                }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
                                if (pr.Game.ME != null) {
                                    pr.Game.ME.resume();
                                }
                                if (this.controller != null) {
                                    this.controller.dispose();
                                }
                                this.controller = null;
                                this.endCb(false);
                                tool.log.LogUtils.logInformation('Call ReplaceSingleItem, from:{${Std.string(this.source)}}, i:{${Std.string(this.item)}}, old:{${Std.string(pr.Game.ME.hero.inventory.getBackpackWeapon())}}', cast { fileName: "src/ui/ReplaceItem.hx", lineNumber: 433, className: "ui.ReplaceItem", methodName: "update" });
                                new ReplaceSingleItem(this.source, this.item, pr.Game.ME.hero.inventory.getBackpackWeapon(), this.endCb, true);
                                return;
                            }
                        } else {
                            var controller16: tool.Controller.ControllerAccess = this.controller;
                            if (((controller16.isPressed(16)) : Bool)) {
                                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                                SynergyUIHandler.resetIncludedAndExcluded();
                                this.closing = true;
                                var cd3: Cooldown = this.cd;
                                cd3._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                                var tw4: Tweenie = this.tw;
                                tw4.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(alpha: Dynamic): Void { this.fControlLabel.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);
                                var tw5: Tweenie = this.tw;
                                tw5.create_(function(): Dynamic { return this.fb.y; }, function(alpha: Dynamic) {
                                    var arg0Fb: FlowBox = this.fb;
                                    arg0Fb.y = cast(alpha, Float);
                                }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
                                if (pr.Game.ME != null) {
                                    pr.Game.ME.resume();
                                }
                                if (this.controller != null) {
                                    this.controller.dispose();
                                }
                                this.controller = null;
                                this.endCb(false);
                            }
                        }
                    }
                }
            }
        }
        if (!this.cd.fastCheck.exists(197132288)) {
            this.showArrow();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selection.alpha = 0.8 + value2;
        var arrowLeft: HSprite = this.arrowLeft;
        var x: Float = this.niDesc.x - Std.int(this.get_pixelScale() * 50.0) + Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowLeft.x = x;
        arrowLeft.y = this.niDesc.y + (this.niDesc.hei >> 1);
        var arrowRight: HSprite = this.arrowRight;
        var x2: Float = this.niDesc.x + this.niDesc.wid + Std.int(this.get_pixelScale() * 50.0) - Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowRight.x = x2;
        arrowRight.y = this.niDesc.y + (this.niDesc.hei >> 1);
    }
}
