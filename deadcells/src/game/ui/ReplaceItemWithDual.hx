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
import libs.Cooldown.__ClosureCtx_24242;
import libs.Cooldown.__ClosureCtx_24252;

class ReplaceItemWithDual extends Process {
    public static var tArrow: Float = 1.0;

    public var controller: tool.Controller.ControllerAccess;
    public var wrapper: h2d.Layers;
    public var fb: FlowBox;
    public var selection: h2d.ScaleGrid;
    public var source: Entity;
    public var item: tool.InventItem;
    public var iiBis: tool.InventItem;
    public var iiLeft: tool.InventItem;
    public var iiRight: tool.InventItem;
    public var endCb: ((Bool) -> Void);
    public var niDesc: NewItemDesc;
    public var niBisDesc: NewItemDesc;
    public var liDesc: NewItemDesc;
    public var riDesc: NewItemDesc;
    public var curDesc: NewItemDesc;
    public var liInter: h2d.Interactive;
    public var riInter: h2d.Interactive;
    public var line: HSprite;
    public var redCross: HSprite;
    public var redCrossBis: HSprite;
    public var arrowDown: HSprite;
    public var arrowDownBis: HSprite;
    public var arrowLeft: HSprite;
    public var arrowRight: HSprite;
    public var showUIonDispose: Bool;
    public var closing: Bool;

    public function new(source: Entity, firstItem: tool.InventItem, secondItem: tool.InventItem, cb: ((Bool) -> Void)) {
        var enumParam: String;
        var equippedWeaponOn: tool.InventItem;
        var equippedWeaponOn2: tool.InventItem;
        var customStageHeight: Int;

        this.showUIonDispose = true;
        super(Main.ME);
        this.source = source;
        this.item = firstItem;
        this.iiBis = secondItem;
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
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item3.kind) {
                case Weapon(enumParam537):
                    enumParam = enumParam537;
                case Active(enumParam538):
                    enumParam = enumParam538;
                case Talisman(enumParam539):
                    enumParam = enumParam539;
                case BagItem(enumParam540):
                    enumParam = enumParam540;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam541):
                    enumParam = enumParam541;
                case PreciousLoot(enumParam542):
                    enumParam = enumParam542;
                case Meta(enumParam543):
                    enumParam = enumParam543;
                case Perk(enumParam544):
                    enumParam = enumParam544;
                case Skin(enumParam545):
                    enumParam = enumParam545;
                case Head(enumParam546):
                    enumParam = enumParam546;
                case Aspect(enumParam547):
                    enumParam = enumParam547;
                case BossRushStatueUnlock(enumParam548):
                    enumParam = enumParam548;
            }
            item3._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = (cast item3._itemData);
        if (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) {
            equippedWeaponOn = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        } else {
            equippedWeaponOn = pr.Game.ME.hero.inventory.getActiveOn(1);
        }
        this.iiLeft = equippedWeaponOn;
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item4.kind) {
                case Weapon(enumParam549):
                    enumParam = enumParam549;
                case Active(enumParam550):
                    enumParam = enumParam550;
                case Talisman(enumParam551):
                    enumParam = enumParam551;
                case BagItem(enumParam552):
                    enumParam = enumParam552;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam553):
                    enumParam = enumParam553;
                case PreciousLoot(enumParam554):
                    enumParam = enumParam554;
                case Meta(enumParam555):
                    enumParam = enumParam555;
                case Perk(enumParam556):
                    enumParam = enumParam556;
                case Skin(enumParam557):
                    enumParam = enumParam557;
                case Head(enumParam558):
                    enumParam = enumParam558;
                case Aspect(enumParam559):
                    enumParam = enumParam559;
                case BossRushStatueUnlock(enumParam560):
                    enumParam = enumParam560;
            }
            item4._itemData = dataItem2.byId.get(enumParam);
        }
        var itemData2: Rows.ItemRow2 = (cast item4._itemData);
        if (itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) {
            equippedWeaponOn2 = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        } else {
            equippedWeaponOn2 = pr.Game.ME.hero.inventory.getActiveOn(0);
        }
        this.iiRight = equippedWeaponOn2;
        this.niDesc = new NewItemDesc(this, this.item, this.wrapper, true);
        this.niBisDesc = new NewItemDesc(this, this.iiBis, this.wrapper, true);
        this.liDesc = new NewItemDesc(this, this.iiLeft, this.wrapper);
        this.riDesc = new NewItemDesc(this, this.iiRight, this.wrapper);
        SynergyUIHandler.setExcludedItems([this.iiLeft, this.iiRight]);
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
        var hSprite7: HSprite = new HSprite(Assets.ui, "redCross", 0);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite7);
        }
        var pivot3: SpritePivot = hSprite7.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite7.smooth = zzSmooth1;
        }
        this.redCross = hSprite7;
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
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrowDownEmpty", 0);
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
        this.arrowDownBis = hSprite4;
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
        this.arrowLeft = hSprite5;
        var centerFactorX6: Null<Float> = 0.5;
        var centerFactorY6: Null<Float> = 0.5;
        var zzSmooth6: Null<Bool> = null;
        var wrapper8: h2d.Object = this.wrapper;
        if (centerFactorY6 == null) {
            centerFactorY6 = 0.0;
        }
        if (centerFactorX6 == null) {
            centerFactorX6 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (wrapper8 != null) {
            wrapper8.addChild(hSprite6);
        }
        var pivot8: SpritePivot = hSprite6.pivot;
        pivot8.centerFactorX = cast(centerFactorX6, Float);
        pivot8.centerFactorY = cast(centerFactorY6, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (zzSmooth6 != null) {
            hSprite6.smooth = zzSmooth6;
        }
        this.arrowRight = hSprite6;
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack");
        backpackTile.dx = -Std.int(0.0 * backpackTile.width);
        backpackTile.dy = -Std.int(0.0 * backpackTile.height);
        var info: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = { acts: [10, 12, 26, 27], label: Lang.t.get("Défiler", null), cond: function(): Bool {
        var flag: Bool;
        var item3: Bool;
        var arg0LiDesc: NewItemDesc = this.liDesc;
        if (!((arg0LiDesc.scrollableMask == null ? false : arg0LiDesc.scrollableContentHeight > arg0LiDesc.scrollableMask.height))) {
            var arg0RiDesc: NewItemDesc = this.riDesc;
            if (arg0RiDesc.scrollableMask == null) {
                flag = false;
            } else {
                flag = arg0RiDesc.scrollableContentHeight > arg0RiDesc.scrollableMask.height;
            }
        } else {
            flag = true;
        }
        if (!flag) {
            var arg0NiDesc: NewItemDesc = this.niDesc;
            if (arg0NiDesc.scrollableMask == null) {
                item3 = false;
            } else {
                item3 = arg0NiDesc.scrollableContentHeight > arg0NiDesc.scrollableMask.height;
            }
        } else {
            item3 = true;
        }
        if (!item3) {
            var arg0NiBisDesc: NewItemDesc = this.niBisDesc;
            if (arg0NiBisDesc.scrollableMask == null) {
                return false;
            }
            return arg0NiBisDesc.scrollableContentHeight > arg0NiBisDesc.scrollableMask.height;
        }
        return true;
    } };
        var info2: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); } = { acts: [11], label: Lang.t.get("Garder en réserve", null), cond: () -> pr.Game.ME.hero.inventory.canPutInBackpack(this.item) && this.curDesc == this.liDesc, onAdd: (cLbl) -> cLbl.addCustomIconAt(1, backpackTile) };
        var info3: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); } = { acts: [13], label: Lang.t.get("Garder en réserve", null), cond: () -> pr.Game.ME.hero.inventory.canPutInBackpack(this.item) && this.curDesc == this.riDesc, onAdd: (cLbl) -> cLbl.addCustomIconAt(0, backpackTile) };
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item5.kind) {
                case Weapon(enumParam561):
                    enumParam = enumParam561;
                case Active(enumParam562):
                    enumParam = enumParam562;
                case Talisman(enumParam563):
                    enumParam = enumParam563;
                case BagItem(enumParam564):
                    enumParam = enumParam564;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam565):
                    enumParam = enumParam565;
                case PreciousLoot(enumParam566):
                    enumParam = enumParam566;
                case Meta(enumParam567):
                    enumParam = enumParam567;
                case Perk(enumParam568):
                    enumParam = enumParam568;
                case Skin(enumParam569):
                    enumParam = enumParam569;
                case Head(enumParam570):
                    enumParam = enumParam570;
                case Aspect(enumParam571):
                    enumParam = enumParam571;
                case BossRushStatueUnlock(enumParam572):
                    enumParam = enumParam572;
            }
            item5._itemData = dataItem3.byId.get(enumParam);
        }
        var itemData3: Rows.ItemRow2 = (cast item5._itemData);

        super.createControlLabel(cast ([(cast info : { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }), info2, info3, { acts: [(itemData3.group != 4 && itemData3.group != 5 && itemData3.group != 6 ? 21 : 20)], label: Lang.t.get("Inverser", null), cond: (null : (Void -> Bool)) }, { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curDesc != null }, { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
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
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var curDescIi: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;

        var n: Int;
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        this.select(this.curDesc, true);
        this.item.posID = (this.curDesc == this.liDesc ? 0 : 1);
        if (this.curDesc.ii != null) {
            var i: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(this.curDesc.ii);
            (new en.inter.ItemDrop(this.source._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, false, false)).init();
        }
        var offDesc: NewItemDesc = (this.curDesc == this.riDesc ? this.liDesc : this.riDesc);
        var flag: Bool;
        if (offDesc.ii != null) {
            var rtItems = pr.Game.ME.hero.inventory.items;
            var offDescIi: tool.InventItem = offDesc.ii;
            var n2: Int = -1;
            var n3: Int = -1;
            for (rtItem in rtItems) {
                n3++;
                if (rtItem == offDescIi) {
                    n2 = n3;
                    break;
                }
            }
            flag = n2 >= 0;
        } else {
            flag = false;
        }
        if (flag) {
            var flag2: Bool;
            var flag3: Bool;
            var ioff: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(offDesc.ii);
            if (ioff != null) {
                if (ioff._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var ioffKind: tool.InventItemKind;
                    ioffKind = ioff.kind;
                    switch (ioffKind) {
                        case Weapon(enumParam244):
                            enumParam = enumParam244;
                        case Active(enumParam245):
                            enumParam = enumParam245;
                        case Talisman(enumParam246):
                            enumParam = enumParam246;
                        case BagItem(enumParam247):
                            enumParam = enumParam247;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam248):
                            enumParam = enumParam248;
                        case PreciousLoot(enumParam249):
                            enumParam = enumParam249;
                        case Meta(enumParam250):
                            enumParam = enumParam250;
                        case Perk(enumParam251):
                            enumParam = enumParam251;
                        case Skin(enumParam252):
                            enumParam = enumParam252;
                        case Head(enumParam253):
                            enumParam = enumParam253;
                        case Aspect(enumParam254):
                            enumParam = enumParam254;
                        case BossRushStatueUnlock(enumParam255):
                            enumParam = enumParam255;
                    }
                    ioff._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast ioff._itemData);
                flag2 = !((itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && (ioff.hasTag("DualWeaponBase") || ioff.hasTag("DualWeaponOffhand")));
            } else {
                flag2 = false;
            }
            if (flag2) {
                if (this.curDesc.ii != null) {
                    curDescIi = this.curDesc.ii;
                    if (curDescIi._itemData == null) {
                        dataItem2 = Data.item;
                        kind = curDescIi.kind;
                        switch (kind) {
                            case Weapon(enumParam256):
                                enumParam = enumParam256;
                            case Active(enumParam257):
                                enumParam = enumParam257;
                            case Talisman(enumParam258):
                                enumParam = enumParam258;
                            case BagItem(enumParam259):
                                enumParam = enumParam259;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam260):
                                enumParam = enumParam260;
                            case PreciousLoot(enumParam261):
                                enumParam = enumParam261;
                            case Meta(enumParam262):
                                enumParam = enumParam262;
                            case Perk(enumParam263):
                                enumParam = enumParam263;
                            case Skin(enumParam264):
                                enumParam = enumParam264;
                            case Head(enumParam265):
                                enumParam = enumParam265;
                            case Aspect(enumParam266):
                                enumParam = enumParam266;
                            case BossRushStatueUnlock(enumParam267):
                                enumParam = enumParam267;
                        }
                        curDescIi._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast curDescIi._itemData);
                    flag3 = !((itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) && (curDescIi.hasTag("DualWeaponBase") || curDescIi.hasTag("DualWeaponOffhand")));
                } else {
                    flag3 = true;
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                (new en.inter.ItemDrop(this.source._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, ioff, false, false)).init();
            }
        }
        this.endCb(true);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        SynergyUIHandler.resetIncludedAndExcluded();
        this.closing = true;
        var tw2: Tweenie = this.tw;

        tw2.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(cd2: Dynamic): Void { this.fControlLabel.alpha = cast(cd2, Float); }, null, 0.0, null, 100.0);
        var tw3: Tweenie = this.tw;

        tw3.create_(function(): Dynamic { return this.fb.y; }, function(cd2: Dynamic) {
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
        var itemLeft: tool.InventItem;
        var itemRight: tool.InventItem;
        var liDesc: NewItemDesc;
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        var leftIsSelected: Bool = this.curDesc == this.liDesc;
        var xLeft: Float = this.liDesc.x;
        var xRight: Float = this.riDesc.x;
        var t: NewItemDesc = this.liDesc;
        this.liDesc = this.riDesc;
        this.riDesc = t;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.liDesc.x; }, function(_setV: Dynamic): Void {
        var d: NewItemDesc = this.liDesc;
        d.x = cast(_setV, Float);
    }, null, xLeft, 200.0);
        var tw3: Tweenie = this.tw;
        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.riDesc.x; }, function(_setV: Dynamic): Void {
        var d: NewItemDesc = this.riDesc;
        d.x = cast(_setV, Float);
    }, null, xRight, 200.0);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam231):
                    enumParam = enumParam231;
                case Active(enumParam232):
                    enumParam = enumParam232;
                case Talisman(enumParam233):
                    enumParam = enumParam233;
                case BagItem(enumParam234):
                    enumParam = enumParam234;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam235):
                    enumParam = enumParam235;
                case PreciousLoot(enumParam236):
                    enumParam = enumParam236;
                case Meta(enumParam237):
                    enumParam = enumParam237;
                case Perk(enumParam238):
                    enumParam = enumParam238;
                case Skin(enumParam239):
                    enumParam = enumParam239;
                case Head(enumParam240):
                    enumParam = enumParam240;
                case Aspect(enumParam241):
                    enumParam = enumParam241;
                case BossRushStatueUnlock(enumParam242):
                    enumParam = enumParam242;
            }
            item3._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = (cast item3._itemData);
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            itemLeft = pr.Game.ME.hero.inventory.getActiveOn(1);
        } else {
            itemLeft = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam243):
                    enumParam = enumParam243;
                case Active(enumParam244):
                    enumParam = enumParam244;
                case Talisman(enumParam245):
                    enumParam = enumParam245;
                case BagItem(enumParam246):
                    enumParam = enumParam246;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam247):
                    enumParam = enumParam247;
                case PreciousLoot(enumParam248):
                    enumParam = enumParam248;
                case Meta(enumParam249):
                    enumParam = enumParam249;
                case Perk(enumParam250):
                    enumParam = enumParam250;
                case Skin(enumParam251):
                    enumParam = enumParam251;
                case Head(enumParam252):
                    enumParam = enumParam252;
                case Aspect(enumParam253):
                    enumParam = enumParam253;
                case BossRushStatueUnlock(enumParam254):
                    enumParam = enumParam254;
            }
            item4._itemData = dataItem2.byId.get(enumParam);
        }
        var itemData2: Rows.ItemRow2 = (cast item4._itemData);
        if (itemData2.group != 4 && itemData2.group != 5 && itemData2.group != 6) {
            itemRight = pr.Game.ME.hero.inventory.getActiveOn(0);
        } else {
            itemRight = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        }
        if (itemLeft != null) {
            itemLeft.posID = 1;
        }
        if (itemRight != null) {
            itemRight.posID = 0;
        }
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
        var layoutKey: String;
        var prevDesc: NewItemDesc = this.curDesc;
        this.curDesc = newDesc;
        if (this.curDesc != null && prevDesc != this.curDesc) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        var nextSelX: Float;
        var nextSelY: Float;
        if (this.curDesc == null) {
            nextSelX = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).x;
            nextSelY = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).y;
            var selection3: h2d.ScaleGrid = this.selection;
            var x: Float = nextSelX - Std.int(this.get_pixelScale() * 4.0);
            var y: Float = nextSelY - Std.int(this.get_pixelScale() * 4.0);
            selection3.x = x;
            selection3.y = y;
            var selection4: h2d.ScaleGrid = this.selection;
            var niDescWid: Int = this.niDesc.wid;
            var n: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale: Float = this.get_pixelScale();
            selection4.set_width(Std.int((niDescWid + n) / pixelScale));
            var selection2: h2d.ScaleGrid = this.selection;
            var niDescHei: Int = this.niDesc.hei;
            var n2: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale2: Float = this.get_pixelScale();
            selection2.set_height(Std.int((niDescHei + n2) / pixelScale2));
            this.redCross.set_visible(false);
            this.redCrossBis.set_visible(false);
            this.arrowDown.set_visible(false);
            this.arrowDownBis.set_visible(false);
            this.riDesc.alpha = this.liDesc.alpha = 1.0;
            return;
        }
        this.arrowLeft.set_visible(this.arrowRight.set_visible(false));
        this.fControlLabel.reflow();
        this.selection.set_visible(true);
        this.redCross.set_visible(true);
        this.redCrossBis.set_visible(true);
        this.arrowDown.set_visible(true);
        this.arrowDownBis.set_visible(true);
        this.niBisDesc.set_visible(true);
        nextSelX = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).x;
        nextSelY = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).y;
        var selection5: h2d.ScaleGrid = this.selection;
        var x2: Float = nextSelX - Std.int(this.get_pixelScale() * 4.0);
        var y2: Float = nextSelY - Std.int(this.get_pixelScale() * 4.0);
        selection5.x = x2;
        selection5.y = y2;
        var selection6: h2d.ScaleGrid = this.selection;
        var curDescWid: Int = this.curDesc.wid;
        var n3: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale3: Float = this.get_pixelScale();
        selection6.set_width(Std.int((curDescWid + n3) / pixelScale3));
        var selection7: h2d.ScaleGrid = this.selection;
        var curDescHei: Int = this.curDesc.hei;
        var n4: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale4: Float = this.get_pixelScale();
        selection7.set_height(Std.int((curDescHei + n4) / pixelScale4));
        var offDesc: NewItemDesc = (this.curDesc == this.liDesc ? this.riDesc : this.liDesc);
        if (instant) {
            var niDesc: NewItemDesc = this.niDesc;
            niDesc.x = this.curDesc.x;
            var niBisDesc: NewItemDesc = this.niBisDesc;
            niBisDesc.x = offDesc.x;
            this.riDesc.alpha = this.liDesc.alpha = 0.5;
            if (this.riDesc != this.curDesc) {
                this.riDesc.alpha = 1.0;
            }
            if (this.liDesc != this.curDesc) {
                this.liDesc.alpha = 1.0;
            }
        } else {
            var tw2: Tweenie = this.tw;
            var curDescX: Float = this.curDesc.x;
            layoutKey = "ts_speedCursor";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.niDesc.x; }, function(_setV: Dynamic) {
        var arg0NiDesc: NewItemDesc = this.niDesc;
        arg0NiDesc.x = cast(_setV, Float);
    }, null, curDescX, cast(v02, Float) * 1000.0);
            var tw3: Tweenie = this.tw;
            var offDescX: Float = offDesc.x;
            layoutKey = "ts_speedCursor";
            var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.niBisDesc.x; }, function(_setV: Dynamic) {
        var arg0NiBisDesc: NewItemDesc = this.niBisDesc;
        arg0NiBisDesc.x = cast(_setV, Float);
    }, null, offDescX, cast(v03, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var value: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            layoutKey = "ts_speedCursor";
            var v04: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return this.liDesc.alpha; }, function(_setV: Dynamic): Void { this.liDesc.alpha = cast(_setV, Float); }, null, value, cast(v04, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var value2: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            layoutKey = "ts_speedCursor";
            var v05: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return this.riDesc.alpha; }, function(_setV: Dynamic): Void { this.riDesc.alpha = cast(_setV, Float); }, null, value2, cast(v05, Float) * 1000.0);
        }
        var redCross: HSprite = this.redCross;
        redCross.x = this.curDesc.x + (this.curDesc.wid >> 1);
        redCross.y = this.curDesc.y + (this.curDesc.hei >> 1);
        var redCrossBis: HSprite = this.redCrossBis;
        redCrossBis.x = offDesc.x + (offDesc.wid >> 1);
        redCrossBis.y = offDesc.y + (offDesc.hei >> 1);
        this.showArrow();
    }

    public function showArrow(): Void {
        if (this.curDesc == null) {
            return;
        }
        var cd2: Cooldown = this.cd;
        cd2._setCd(197132288, ReplaceItemWithDual.tArrow * this.cd.baseFps, false, null);
        var m: Int = 15;
        var arrowDown: HSprite = this.arrowDown;
        arrowDown.x = this.curDesc.x + this.curDesc.wid * 0.5;
        this.tw.create_(function(): Dynamic { return this.arrowDown.y; }, function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.y = cast(_setV, Float);
    }, (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m), (this.fb.get_innerHeight() >> 1) + Std.int(this.get_pixelScale() * m), TType.TLinear, ReplaceItemWithDual.tArrow * 1000.0);
        this.tw.create_(function(): Dynamic { return this.arrowDown.alpha; }, function(_setV: Dynamic): Void { this.arrowDown.alpha = cast(_setV, Float); }, 0, 1.0, TType.TLinear, ReplaceItemWithDual.tArrow * 1000.0);
        var offDesc: NewItemDesc = (this.curDesc == this.liDesc ? this.riDesc : this.liDesc);
        var arrowDownBis: HSprite = this.arrowDownBis;
        arrowDownBis.x = offDesc.x + offDesc.wid * 0.5;
        this.tw.create_(function(): Dynamic { return this.arrowDownBis.y; }, function(_setV: Dynamic) {
        var arg0ArrowDownBis: HSprite = this.arrowDownBis;
        arg0ArrowDownBis.y = cast(_setV, Float);
    }, (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m), (this.fb.get_innerHeight() >> 1) + Std.int(this.get_pixelScale() * m), TType.TLinear, ReplaceItemWithDual.tArrow * 1000.0);
        this.tw.create_(function(): Dynamic { return this.arrowDownBis.alpha; }, function(_setV: Dynamic): Void { this.arrowDownBis.alpha = cast(_setV, Float); }, 0, 1.0, TType.TLinear, ReplaceItemWithDual.tArrow * 1000.0);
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
        var zzSmooth7: Null<Bool> = null;
        if (zzSmooth7 != null) {
            circleLeft.smooth = zzSmooth7;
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
        var zzSmooth8: Null<Bool> = null;
        if (zzSmooth8 != null) {
            circleRight.smooth = zzSmooth8;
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

    public override function onResize(): Void {
        inline function setPos(o: h2d.Object, x: Float, y: Float): Void {
            o.x = x;
            o.y = y;
        }
        super.onResize();
        this.fControlLabel.reflow();
        this.niDesc.onResize();
        this.niBisDesc.onResize();
        this.riDesc.onResize();
        this.liDesc.onResize();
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
        var arrowDownBis: HSprite = this.arrowDownBis;
        var pixelScale5: Float = this.get_pixelScale();
        arrowDownBis.scaleX = pixelScale5;
        arrowDownBis.scaleY = pixelScale5;
        var arrowLeft2: HSprite = this.arrowLeft;
        var pixelScale6: Float = this.get_pixelScale();
        arrowLeft2.scaleX = pixelScale6;
        arrowLeft2.scaleY = pixelScale6;
        var arrowRight2: HSprite = this.arrowRight;
        var pixelScale7: Float = this.get_pixelScale();
        arrowRight2.scaleX = pixelScale7;
        arrowRight2.scaleY = pixelScale7;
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
        var niBisDesc: NewItemDesc = this.niBisDesc;
        var x4: Float = wid - this.niDesc.wid >> 1;
        var n5: Int = (hei >> 1) - this.niDesc.hei;
        var n6: Int = Std.int(this.get_pixelScale() * 3.0);
        niBisDesc.x = x4;
        niBisDesc.y = n5 - n6;
        this.niBisDesc.set_visible(false);
        var arrowLeft3: HSprite = this.arrowLeft;
        var x5: Float = this.niDesc.x - Std.int(this.get_pixelScale() * 30.0) + Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowLeft3.x = x5;
        arrowLeft3.y = this.niDesc.y + (this.niDesc.hei >> 1);
        var arrowRight4: HSprite = this.arrowRight;
        var x6: Float = this.niDesc.x + this.niDesc.wid + Std.int(this.get_pixelScale() * 30.0) - Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowRight4.x = x6;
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
        var pixelScale8: Float = this.get_pixelScale();
        selection.scaleX = pixelScale8;
        selection.scaleY = pixelScale8;
        this.select(this.curDesc, true);
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var x7: Float = Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - wid) >> 1;
        var y2: Int = Std.int(this.fControlLabel.y - hei) >> 1;
        fb2.x = x7;
        fb2.y = y2;
    }

    public override function update(): Void {
        var itemData: Rows.ItemRow2;
        var parent5: tool.Controller;
        var n: Int;
        var flag: Bool;
        var n2: Int;
        var flag2: Bool;
        var n3: Int;
        var flag3: Bool;
        var parent6: tool.Controller;
        var n4: Int;
        var flag4: Bool;
        var n5: Int;
        var flag5: Bool;
        var n6: Int;
        var flag6: Bool;
        var fn: (Void -> Dynamic);
        var fn2: (Void -> Float);
        var fn3: ((Dynamic) -> Void);
        var fn4: ((Float) -> Void);
        var fn5: (Void -> Dynamic);
        var fn6: (Void -> Float);
        var fn7: ((Dynamic) -> Void);
        var fn8: ((Float) -> Void);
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
            var flag7: Bool;
            if (!isDown2) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var n7: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller8.getCameraSticks(true);
                var rightDeadZone2: Null<Float> = controller8.rightDeadZone;
                var axisValue: Float = controller8.axisValue(31, 29, cameraSticks, rightDeadZone2, n7);
                flag7 = axisValue < 0.0;
            } else {
                flag7 = true;
            }
            if (flag7) {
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
                var niBisDesc2: NewItemDesc = this.niBisDesc;
                if ((((niBisDesc2.scrollableMask == null ? false : niBisDesc2.scrollableContentHeight > niBisDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent5: h2d.Layers = niBisDesc2.scrollableContent;
                    var y2: Float = scrollableContent5.y - Std.int(niBisDesc2.get_pixelScale() * 5.0);
                    scrollableContent5.y = y2;
                    var scrollableContentY2: Float = niBisDesc2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        var scrollableContent6: h2d.Layers = niBisDesc2.scrollableContent;
                        scrollableContent6.y = 0.0;
                    }
                    if (((niBisDesc2.scrollableContent.y + niBisDesc2.scrollableContentHeight) : Float) < niBisDesc2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers = niBisDesc2.scrollableContent;
                        scrollableContent7.y = niBisDesc2.scrollableMask.height - niBisDesc2.scrollableContentHeight;
                    }
                }
                var liDesc2: NewItemDesc = this.liDesc;
                if ((((liDesc2.scrollableMask == null ? false : liDesc2.scrollableContentHeight > liDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent8: h2d.Layers = liDesc2.scrollableContent;
                    var y3: Float = scrollableContent8.y - Std.int(liDesc2.get_pixelScale() * 5.0);
                    scrollableContent8.y = y3;
                    var scrollableContentY3: Float = liDesc2.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        var scrollableContent9: h2d.Layers = liDesc2.scrollableContent;
                        scrollableContent9.y = 0.0;
                    }
                    if (((liDesc2.scrollableContent.y + liDesc2.scrollableContentHeight) : Float) < liDesc2.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers = liDesc2.scrollableContent;
                        scrollableContent10.y = liDesc2.scrollableMask.height - liDesc2.scrollableContentHeight;
                    }
                }
                var riDesc2: NewItemDesc = this.riDesc;
                if ((((riDesc2.scrollableMask == null ? false : riDesc2.scrollableContentHeight > riDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent11: h2d.Layers = riDesc2.scrollableContent;
                    var y4: Float = scrollableContent11.y - Std.int(riDesc2.get_pixelScale() * 5.0);
                    scrollableContent11.y = y4;
                    var scrollableContentY4: Float = riDesc2.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        var scrollableContent12: h2d.Layers = riDesc2.scrollableContent;
                        scrollableContent12.y = 0.0;
                    }
                    if (((riDesc2.scrollableContent.y + riDesc2.scrollableContentHeight) : Float) < riDesc2.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers = riDesc2.scrollableContent;
                        scrollableContent13.y = riDesc2.scrollableMask.height - riDesc2.scrollableContentHeight;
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
            var flag8: Bool;
            if (!isDown4) {
                var controller10: tool.Controller.ControllerAccess = this.controller;
                var n8: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller10.getCameraSticks(true);
                var rightDeadZone3: Null<Float> = controller10.rightDeadZone;
                var axisValue2: Float = controller10.axisValue(31, 29, cameraSticks2, rightDeadZone3, n8);
                flag8 = axisValue2 > 0.0;
            } else {
                flag8 = true;
            }
            if (flag8) {
                var niDesc3: NewItemDesc = this.niDesc;
                if ((((niDesc3.scrollableMask == null ? false : niDesc3.scrollableContentHeight > niDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent14: h2d.Layers = niDesc3.scrollableContent;
                    var y5: Float = scrollableContent14.y + Std.int(niDesc3.get_pixelScale() * 5.0);
                    scrollableContent14.y = y5;
                    var scrollableContentY5: Float = niDesc3.scrollableContent.y;
                    if (scrollableContentY5 > 0.0) {
                        var scrollableContent15: h2d.Layers = niDesc3.scrollableContent;
                        scrollableContent15.y = 0.0;
                    }
                    if (((niDesc3.scrollableContent.y + niDesc3.scrollableContentHeight) : Float) < niDesc3.scrollableMask.height) {
                        var scrollableContent16: h2d.Layers = niDesc3.scrollableContent;
                        scrollableContent16.y = niDesc3.scrollableMask.height - niDesc3.scrollableContentHeight;
                    }
                }
                var niBisDesc3: NewItemDesc = this.niBisDesc;
                if ((((niBisDesc3.scrollableMask == null ? false : niBisDesc3.scrollableContentHeight > niBisDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent17: h2d.Layers = niBisDesc3.scrollableContent;
                    var y6: Float = scrollableContent17.y + Std.int(niBisDesc3.get_pixelScale() * 5.0);
                    scrollableContent17.y = y6;
                    var scrollableContentY6: Float = niBisDesc3.scrollableContent.y;
                    if (scrollableContentY6 > 0.0) {
                        var scrollableContent18: h2d.Layers = niBisDesc3.scrollableContent;
                        scrollableContent18.y = 0.0;
                    }
                    if (((niBisDesc3.scrollableContent.y + niBisDesc3.scrollableContentHeight) : Float) < niBisDesc3.scrollableMask.height) {
                        var scrollableContent19: h2d.Layers = niBisDesc3.scrollableContent;
                        scrollableContent19.y = niBisDesc3.scrollableMask.height - niBisDesc3.scrollableContentHeight;
                    }
                }
                var liDesc3: NewItemDesc = this.liDesc;
                if ((((liDesc3.scrollableMask == null ? false : liDesc3.scrollableContentHeight > liDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent20: h2d.Layers = liDesc3.scrollableContent;
                    var y7: Float = scrollableContent20.y + Std.int(liDesc3.get_pixelScale() * 5.0);
                    scrollableContent20.y = y7;
                    var scrollableContentY7: Float = liDesc3.scrollableContent.y;
                    if (scrollableContentY7 > 0.0) {
                        var scrollableContent21: h2d.Layers = liDesc3.scrollableContent;
                        scrollableContent21.y = 0.0;
                    }
                    if (((liDesc3.scrollableContent.y + liDesc3.scrollableContentHeight) : Float) < liDesc3.scrollableMask.height) {
                        var scrollableContent22: h2d.Layers = liDesc3.scrollableContent;
                        scrollableContent22.y = liDesc3.scrollableMask.height - liDesc3.scrollableContentHeight;
                    }
                }
                var riDesc3: NewItemDesc = this.riDesc;
                if ((((riDesc3.scrollableMask == null ? false : riDesc3.scrollableContentHeight > riDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent23: h2d.Layers = riDesc3.scrollableContent;
                    var y8: Float = scrollableContent23.y + Std.int(riDesc3.get_pixelScale() * 5.0);
                    scrollableContent23.y = y8;
                    var scrollableContentY8: Float = riDesc3.scrollableContent.y;
                    if (scrollableContentY8 > 0.0) {
                        var scrollableContent24: h2d.Layers = riDesc3.scrollableContent;
                        scrollableContent24.y = 0.0;
                    }
                    if (((riDesc3.scrollableContent.y + riDesc3.scrollableContentHeight) : Float) < riDesc3.scrollableMask.height) {
                        var scrollableContent25: h2d.Layers = riDesc3.scrollableContent;
                        scrollableContent25.y = riDesc3.scrollableMask.height - riDesc3.scrollableContentHeight;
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
                var flag9: Bool;
                if (this.curDesc == null) {
                    var controller12: tool.Controller.ControllerAccess = this.controller;
                    var liDesc: NewItemDesc = (((controller12.isPressedDir(11)) : Bool) ? this.liDesc : this.riDesc);
                    this.select(liDesc, false);
                } else {
                    var isPressedDir3: Bool;
                    if (this.curDesc == this.liDesc) {
                        var controller13: tool.Controller.ControllerAccess = this.controller;
                        isPressedDir3 = controller13.isPressedDir(13);
                    } else {
                        isPressedDir3 = false;
                    }
                    if (isPressedDir3) {
                        this.select(this.riDesc, false);
                    } else {
                        var isPressedDir4: Bool;
                        if (this.curDesc == this.riDesc) {
                            var controller14: tool.Controller.ControllerAccess = this.controller;
                            isPressedDir4 = controller14.isPressedDir(11);
                        } else {
                            isPressedDir4 = false;
                        }
                        if (isPressedDir4) {
                            this.select(this.liDesc, false);
                        } else {
                            if (pr.Game.ME.hero.inventory.canPutInBackpack(this.item)) {
                                this.showUIonDispose = false;
                                SynergyUIHandler.resetIncludedAndExcluded();
                                this.closing = true;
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
                                tool.log.LogUtils.logInformation('Call ReplaceSingleItem, from:{${Std.string(this.source)}}, i:{${Std.string(this.item)}}, old:{${Std.string(pr.Game.ME.hero.inventory.getBackpackWeapon())}}', cast { fileName: "src/ui/ReplaceItemWithDual.hx", lineNumber: 444, className: "ui.ReplaceItemWithDual", methodName: "update" });
                                new ReplaceSingleItem(this.source, this.item, pr.Game.ME.hero.inventory.getBackpackWeapon(), this.endCb, true);
                                return;
                            }
                        }
                    }
                }
            } else {
                var controller15: tool.Controller.ControllerAccess = this.controller;
                var isPressed: Bool = controller15.isPressed(14);
                if (isPressed) {
                    if (this.curDesc != null) {
                        this.onValidate();
                    } else {
                        this.noValidationFeedback();
                    }
                } else {
                    var controller5: tool.Controller.ControllerAccess = this.controller;
                    var item: tool.InventItem = this.item;
                    if (item._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind: tool.InventItemKind = item.kind;
                        var enumParam: String;
                        switch (kind) {
                            case Weapon(enumParam1998):
                                enumParam = enumParam1998;
                            case Active(enumParam1999):
                                enumParam = enumParam1999;
                            case Talisman(enumParam2000):
                                enumParam = enumParam2000;
                            case BagItem(enumParam2001):
                                enumParam = enumParam2001;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam2002):
                                enumParam = enumParam2002;
                            case PreciousLoot(enumParam2003):
                                enumParam = enumParam2003;
                            case Meta(enumParam2004):
                                enumParam = enumParam2004;
                            case Perk(enumParam2005):
                                enumParam = enumParam2005;
                            case Skin(enumParam2006):
                                enumParam = enumParam2006;
                            case Head(enumParam2007):
                                enumParam = enumParam2007;
                            case Aspect(enumParam2008):
                                enumParam = enumParam2008;
                            case BossRushStatueUnlock(enumParam2009):
                                enumParam = enumParam2009;
                        }
                        item._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item._itemData);
                    var n9: Int = (itemData.group != 4 && itemData.group != 5 && itemData.group != 6 ? 21 : 20);
                    if (((controller5.isPressed(n9)) : Bool)) {
                        this.onSwap();
                    } else {
                        var controller6: tool.Controller.ControllerAccess = this.controller;
                        if (((controller6.isPressed(16)) : Bool)) {
                            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                            SynergyUIHandler.resetIncludedAndExcluded();
                            this.closing = true;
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
