// This file has been completely decompiled.
package ui.sel;

import cine.UseBRDoor;
import ui.Confirmation;
import ui.sel.GridSelector;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import steam.Api;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Text;

enum __ClosureCtx_24732 {
    Ctx(arg0: Array<Dynamic>, arg1: BossSelector);
}

class BossSelector extends GridSelector {
    public var separators: Array<HSprite>;
    public var toggleSwitch: Int;
    public var bossEntry: haxe.ds.IntMap<Dynamic>;
    public var pickedBoss: Array<{ var idx: Int; var kind: String; var state: Int; }>;
    public var sectionsCallbacks: Array<((Int) -> Void)>;
    public var parentDoor: en.inter.door.BossRushDoor;

    public function new(parentDoor: en.inter.door.BossRushDoor) {
        this.toggleSwitch = 0;
        super();
        this.closeOnValidate = false;
        this.parentDoor = parentDoor;
        var var6: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(4);
        var6[0] = cast { acts: [14], label: Lang.t.get("Sélectionner", null), cond: null };
        var6[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        var6[2] = cast { acts: [15], label: Lang.t.get("Valider", null), cond: null };
        var6[3] = cast { acts: [21], label: Lang.t.get("Sélectionner/Désélectionner tout", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var6));
    }

    public override function get_wid(): Int {
        return 4;
    }

    public override function get_entryWid(): Int {
        return 70;
    }

    public override function get_entryHei(): Int {
        return 70;
    }

    public override function get_maxPixelHei(): Int {
        var var8: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var8 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var8 = hxd.Window.getInstance().get_height();
        }
        return Std.int(var8 * 0.75);
    }

    public override function initGrid(): Void {
        this.bossEntry = new haxe.ds.IntMap<Dynamic>();
        this.pickedBoss = ([] : Array<{ var idx: Int; var kind: String; var state: Int; }>);
        this.separators = ([] : Array<HSprite>);
        this.initEntries(0);
        super.disableScrollTweenOnce();
        super.selectEntry(this.entries[0]);
        this.rightFlow = FlowBox.createBoxInfo(null, 5, 5, null, null);
        this.rightFlow.set_isVertical(false);
        this.rightFlow.set_horizontalSpacing(10);
        this.rightFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.rightFlow.set_verticalAlign(h2d.FlowAlign.Middle);
        this.mainFlow.addChild(this.rightFlow);
    }

    public override function createNewSectionText(f: h2d.Flow, sectionName: String): Text {
        var text: Text = Assets.makeText(sectionName, 9147597, true, f);
        f.set_isVertical(true);
        f.set_verticalAlign(h2d.FlowAlign.Top);
        var smooth: Null<Bool> = null;
        var separator: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (f != null) {
            f.addChild(separator);
        }
        var separatorPivot: SpritePivot = separator.pivot;
        separatorPivot.centerFactorX = 0.0;
        separatorPivot.centerFactorY = 0.0;
        separatorPivot.usingFactor = true;
        separatorPivot.isUndefined = false;
        if (smooth != null) {
            separator.smooth = smooth;
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        separator.alpha = cast(v02, Float);
        this.separators.push(separator);
        f.reflow();
        f.set_verticalSpacing(Std.int(5.0 * this.get_pixelScale()));
        return text;
    }

    public override function initEntries(size: Int): Void {
        var addSectionAt2: Int;
        var cx: Int = 0;
        var cy: Int = 0;
        this.sections = ([] : Array<{ var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; }>);
        this.entries = ([] : Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }>);
        this.sectionsCallbacks = ([] : Array<((Int) -> Void)>);
        for (brData in (cast (cast (Data.bossRush.all)) : Array<{ var baseLootLevel: Int; var bosses: Array<Dynamic>; var id: String; var longModeLength: Int; var name: String; }>)) {
            addSectionAt2 = super.addSectionAt(" ", cy, brData.bosses.length);
            cy = addSectionAt2;
            this.sectionsCallbacks.push((i) -> this.pickBoss(i, null));
        }
    }

    public override function addEntryAt(i: Int, cx: Int, cy: Int, sectionIdx: Int = 0): { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; } {
        var bossesTierData: { var baseLootLevel: Int; var bosses: Array<Dynamic>; var id: String; var longModeLength: Int; var name: String; } = (cast (Data.bossRush.all))[this.getSectionIndex(i)];
        var bossIndex: Int = i - this.sections[this.getSectionIndex(i)].firstIndex;
        this.bossEntry.set(i, bossesTierData.bosses[bossIndex]);
        var entry: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; } = super.addEntryAt(i, cx, cy, sectionIdx);
        return entry;
    }

    public function pickBoss(i: Int, state: Null<Int>): Void {
        this._pickBoss(i, state);
        this.updateOrderList();
        this.updateItemBackground(this.getSectionIndex(i), i - this.sections[this.getSectionIndex(i)].firstIndex, cast(this.getSelectedState(i), Int), true);
    }

    public function _pickBoss(i: Int, state: Null<Int>): Void {
        var var30: Int;
        var var41: Int;
        var bossId: String = (this.bossEntry.get(i) : Data.BossRush_bosses).boss.id;
        var filteredPickedBoss: Array<{ var idx: Int; var kind: String; var state: Int; }> = ([] : Array<{ var idx: Int; var kind: String; var state: Int; }>);
        for (var17 in this.pickedBoss) {
            if (var17.kind == bossId) {
                filteredPickedBoss.push(var17);
            }
        }
        if (filteredPickedBoss.length > 0) {
            var entry: { var idx: Int; var kind: String; var state: Int; } = filteredPickedBoss[0];
            if (state != null) {
                var30 = cast(state, Int);
            } else {
                if (entry.state + 1 > 2) {
                    var30 = 0;
                } else {
                    var30 = entry.state + 1;
                }
            }
            entry.state = var30;
            if (entry.state == 0) {
                this.pickedBoss.remove(entry);
            }
        } else {
            var pickedBoss2: Array<{ var idx: Int; var kind: String; var state: Int; }> = cast this.pickedBoss;
            var var40: { var idx: Int; var kind: String; var state: Int; } = cast {};
            var40.kind = bossId;
            if (state != null) {
                var41 = cast(state, Int);
            } else {
                var41 = 1;
            }
            var40.state = var41;
            var40.idx = i;
            pickedBoss2.push(var40);
        }
    }

    public function addOrderListSection(lastSection: h2d.Flow): FlowBox {
        if (lastSection != null) {
            var arrow: HSprite = new HSprite(Assets.ui, "listArrowROff", 0, null);
            var zzParent0: h2d.Object<Dynamic> = null;
            if (zzParent0 != null) {
                zzParent0.addChild(arrow);
            }
            var arrowPivot: SpritePivot = arrow.pivot;
            arrowPivot.centerFactorX = 0.0;
            arrowPivot.centerFactorY = 0.0;
            arrowPivot.usingFactor = true;
            arrowPivot.isUndefined = false;
            var zzSmooth0: Null<Bool> = null;
            if (zzSmooth0 != null) {
                arrow.smooth = zzSmooth0;
            }
            var var27: Float = 0.3 * this.get_pixelScale();
            arrow.posChanged = true;
            arrow.scaleX = var27;
            arrow.posChanged = true;
            arrow.scaleY = var27;
            this.rightFlow.addChild(arrow);
        }
        var newSection: FlowBox = FlowBox.createBoxInfo(null, 3, 3, null, null);
        newSection.set_isVertical(true);
        newSection.set_verticalSpacing(10);
        newSection.set_horizontalAlign(h2d.FlowAlign.Middle);
        newSection.set_verticalAlign(h2d.FlowAlign.Middle);
        this.rightFlow.addChild(newSection);
        return newSection;
    }

    public function updateOrderList(): Void {
        var var6: ((Dynamic, Dynamic) -> Int);
        var entryIndex: Int;
        var addOrderListSection2: FlowBox;
        var arrow: HSprite;
        var arrowPivot: SpritePivot;
        var var50: Float;
        var spr: HSprite;
        var var57: Float;
        var sprFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var38: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var sprRawTile: h2d.Tile;
        var sprRawTile2: h2d.Tile;
        var sprRawTile3: h2d.Tile;
        var var134: Float;
        if (this.rightFlow == null) {
            return;
        }
        this.rightFlow.removeChildren();
        var pickedBoss2: Array<{ var idx: Int; var kind: String; var state: Int; }> = cast this.pickedBoss;
        var var5: (({ var idx: Int; var kind: String; var state: Int; }, { var idx: Int; var kind: String; var state: Int; }) -> Int) = (a, b) -> this.getSectionIndex(a.idx) - this.getSectionIndex(b.idx);
        var6 = var5;
        pickedBoss2.sort(var6);
        var curSectionIndex: Int = -1;
        var curSection: h2d.Flow = null;
        for (entry in this.pickedBoss) {
            if (entry.state <= 0) {
                continue;
            }
            entryIndex = this.getSectionIndex(entry.idx);
            if (entryIndex != curSectionIndex) {
                addOrderListSection2 = this.addOrderListSection(curSection);
                curSection = addOrderListSection2;
                curSectionIndex = entryIndex;
            } else {
                arrow = new HSprite(Assets.ui, "listArrowDownOff", 0, null);
                var zzParent1: h2d.Object<Dynamic> = null;
                if (zzParent1 != null) {
                    zzParent1.addChild(arrow);
                }
                arrowPivot = arrow.pivot;
                arrowPivot.centerFactorX = 0.0;
                arrowPivot.centerFactorY = 0.0;
                arrowPivot.usingFactor = true;
                arrowPivot.isUndefined = false;
                var zzSmooth1: Null<Bool> = null;
                if (zzSmooth1 != null) {
                    arrow.smooth = zzSmooth1;
                }
                var50 = 0.3 * this.get_pixelScale();
                arrow.posChanged = true;
                arrow.scaleX = var50;
                arrow.posChanged = true;
                arrow.scaleY = var50;
                curSection.addChild(arrow);
            }
            spr = this.getBossSpr(entry.idx, entry.state == 2);
            var57 = 20.0 * this.get_pixelScale();
            if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
                sprFrameData = spr.frameData;
                spr.rawTile.setPosition(sprFrameData.x, sprFrameData.y);
                spr.rawTile.setSize(sprFrameData.wid, sprFrameData.hei);
                realX2 = sprFrameData.realX;
                realY2 = sprFrameData.realY;
                realWid2 = sprFrameData.realWid;
                realHei2 = sprFrameData.realHei;
                var38 = new h2d.col.IPoint();
                if (!spr.pivot.isUndefined && !spr.pivot.usingFactor) {
                    var38.x = -Std.int(spr.pivot.coordX + realX2);
                    var38.y = -Std.int(spr.pivot.coordY + realY2);
                } else {
                    if (!spr.pivot.isUndefined && spr.pivot.usingFactor) {
                        var38.x = -Std.int(realWid2 * spr.pivot.centerFactorX + realX2);
                        var38.y = -Std.int(realHei2 * spr.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = spr.rawTile.width;
                rawTileHeight = spr.rawTile.height;
                var38 = new h2d.col.IPoint();
                if (!spr.pivot.isUndefined && !spr.pivot.usingFactor) {
                    var38.x = -Std.int(spr.pivot.coordX);
                    var38.y = -Std.int(spr.pivot.coordY);
                } else {
                    if (!spr.pivot.isUndefined && spr.pivot.usingFactor) {
                        var38.x = -Std.int(rawTileWidth * spr.pivot.centerFactorX);
                        var38.y = -Std.int(rawTileHeight * spr.pivot.centerFactorY);
                    }
                }
            }
            sprRawTile = spr.rawTile;
            spr.rawTile.dx = var38.x;
            sprRawTile2 = spr.rawTile;
            spr.rawTile.dy = var38.y;
            sprRawTile3 = spr.rawTile;
            var134 = var57 / spr.rawTile.width;
            spr.posChanged = true;
            spr.scaleX = var134;
            spr.posChanged = true;
            spr.scaleY = var134;
            curSection.addChild(spr);
        }
    }

    public function getSectionIndex(index: Int): Int {
        var section: { var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; };
        var sectionsLength: Int = this.sections.length;
        for (i in 0...sectionsLength) {
            section = this.sections[i];
            if (index >= section.firstIndex) {
                if (i + 1 >= this.sections.length) {
                    return i;
                }
                if (index < this.sections[i + 1].firstIndex) {
                    return i;
                }
            }
        }
        return 1;
    }

    public function getBossSpr(i: Int, modified: Bool = false): HSprite {
        var boss: HSprite = new HSprite(Assets.ui, 'iconBRCustom${(this.bossEntry.get(i) : Data.BossRush_bosses).boss.id}${(modified ? "_shiny" : "")}', 0, null);
        var zzParent2: h2d.Object<Dynamic> = null;
        if (zzParent2 != null) {
            zzParent2.addChild(boss);
        }
        var bossPivot: SpritePivot = boss.pivot;
        bossPivot.centerFactorX = 0.0;
        bossPivot.centerFactorY = 0.0;
        bossPivot.usingFactor = true;
        bossPivot.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            boss.smooth = zzSmooth2;
        }
        boss.name = "bossSpr";
        return boss;
    }

    public function setBossSpr(bossSpr: HSprite, i: Int, modified: Bool = false): Void {
        var bossSprPivot: SpritePivot;
        var var59: LibGroup;
        var var62: LibGroup;
        var var65: FrameData;
        var var39: String = 'iconBRCustom${(this.bossEntry.get(i) : Data.BossRush_bosses).boss.id}${(modified ? "_shiny" : "")}';
        var zzLib0: Dynamic = null;
        if (zzLib0 != null) {
            if (zzLib0.pages == null || zzLib0.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var39 == null) {
                bossSpr.groupName = null;
                bossSpr.group = null;
                bossSpr.frameData = null;
            }
            if (bossSpr.allocated && bossSpr.lib != null) {
                bossSpr.lib.removeChild(bossSpr);
            }
            bossSpr.lib = zzLib0;
            if (bossSpr.allocated) {
                bossSpr.lib.addChild(bossSpr);
            }
            if (bossSpr.pivot.isUndefined) {
                bossSprPivot = bossSpr.pivot;
                bossSprPivot.centerFactorX = bossSpr.lib.defaultCenterX;
                bossSprPivot.centerFactorY = bossSpr.lib.defaultCenterY;
                bossSprPivot.usingFactor = true;
                bossSprPivot.isUndefined = false;
            }
        }
        if (var39 != null && var39 != bossSpr.groupName) {
            bossSpr.groupName = var39;
        }
        if (!bossSpr.destroyed && bossSpr.lib != null && bossSpr.groupName != null) {
            var bossSprLib2: SpriteLib = bossSpr.lib;
            var bossSprGroupName: String = bossSpr.groupName;
            if (bossSprGroupName == null) {
                var59 = bossSprLib2.currentGroup;
            } else {
                var59 = bossSprLib2.groups.get(bossSprGroupName);
            }
            bossSpr.group = var59;
            var bossSprLib: SpriteLib = bossSpr.lib;
            var bossSprGroupName2: String = bossSpr.groupName;
            if (bossSprGroupName2 == null) {
                var62 = bossSprLib.currentGroup;
            } else {
                var62 = bossSprLib.groups.get(bossSprGroupName2);
            }
            if (var62 == null) {
                var65 = null;
            } else {
                var65 = var62.frames[0];
            }
            bossSpr.frameData = var65;
            if (bossSpr.frameData == null) {
                throw 'Unknown frame: ${bossSpr.groupName}(${0})';
            }
            if (bossSpr.rawTile == null) {
                bossSpr.rawTile = bossSpr.lib.pages[bossSpr.frameData.page].clone();
            } else {
                bossSpr.rawTile.setTexture(bossSpr.lib.pages[bossSpr.frameData.page].innerTex);
            }
            if (bossSpr.lastPage != bossSpr.frameData.page && bossSpr.onPageChange != null) {
                bossSpr.onPageChange();
            }
            bossSpr.lastPage = bossSpr.frameData.page;
            bossSpr.setFrame(0);
        } else {
            bossSpr.setEmptyTexture();
        }
    }

    public override function getIconBmp(i: Int, p: h2d.Object<Dynamic>): h2d.Object<Dynamic> {
        var layer: h2d.Layers = new h2d.Layers(p);
        var bgBorder: HSprite = new HSprite(Assets.ui, "iconBRCustomFrame", 0, null);
        var zzParent3: h2d.Object<Dynamic> = null;
        if (zzParent3 != null) {
            zzParent3.addChild(bgBorder);
        }
        var bgBorderPivot: SpritePivot = bgBorder.pivot;
        bgBorderPivot.centerFactorX = 0.0;
        bgBorderPivot.centerFactorY = 0.0;
        bgBorderPivot.usingFactor = true;
        bgBorderPivot.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            bgBorder.smooth = zzSmooth3;
        }
        bgBorder.name = "bgBorder";
        layer.addChildAt(bgBorder, 2);
        var sectionIndex: Int = this.getSectionIndex(i);
        if (sectionIndex >= 0) {
            var boss: HSprite = this.getBossSpr(i);
            layer.addChildAt(boss, 1);
        }
        var bg: HSprite = new HSprite(Assets.ui, "iconBRCustomBack", 0, null);
        var zzParent4: h2d.Object<Dynamic> = null;
        if (zzParent4 != null) {
            zzParent4.addChild(bg);
        }
        var bgPivot: SpritePivot = bg.pivot;
        bgPivot.centerFactorX = 0.0;
        bgPivot.centerFactorY = 0.0;
        bgPivot.usingFactor = true;
        bgPivot.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            bg.smooth = zzSmooth4;
        }
        bg.name = "bg";
        layer.addChildAt(bg, 0);
        this.updateBackground(bg, bgBorder, cast(this.getSelectedState(i), Int), false);
        return layer;
    }

    public override function getLockSprite(p: h2d.Object<Dynamic>, i: Null<Int>): h2d.Object<Dynamic> {
        var layer: h2d.Layers = new h2d.Layers(p);
        var boss: HSprite = this.getBossSpr(cast(i, Int));
        var bossColor: h3d.Vector = boss.color;
        var var12: Null<Float> = 1.0;
        if (var12 == null) {
            var12 = 1.0;
        }
        var var7: Int = Std.int(cast(var12, Float) * 255.0) << 24 | 0;
        bossColor.x = (var7 >> 16 & 255) / 255.0;
        bossColor.y = (var7 >> 8 & 255) / 255.0;
        bossColor.z = (var7 & 255) / 255.0;
        bossColor.w = (var7 >>> 24) / 255.0;
        layer.addChildAt(boss, 1);
        var lock: HSprite = new HSprite(Assets.ui, "locked", 0, null);
        var zzParent5: h2d.Object<Dynamic> = null;
        if (zzParent5 != null) {
            zzParent5.addChild(lock);
        }
        var lockPivot: SpritePivot = lock.pivot;
        lockPivot.centerFactorX = 0.0;
        lockPivot.centerFactorY = 0.0;
        lockPivot.usingFactor = true;
        lockPivot.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            lock.smooth = zzSmooth5;
        }
        layer.addChildAt(lock, 2);
        return layer;
    }

    public override function beforeUpdateSelection(): Void {
        if (super.getEntryAt(this.curX, this.curY) == null) {
            return;
        }
        var i: Int = super.getEntryAt(this.curX, this.curY).i;
        this.updateItemBackground(this.getSectionIndex(i), i - this.sections[this.getSectionIndex(i)].firstIndex, cast(this.getSelectedState(i), Int), false);
    }

    public override function updateSelection(scroll: Bool = true): Void {
        super.updateSelection(scroll);
        if (super.getEntryAt(this.curX, this.curY) == null) {
            return;
        }
        var i: Int = super.getEntryAt(this.curX, this.curY).i;
        this.updateItemBackground(this.getSectionIndex(i), i - this.sections[this.getSectionIndex(i)].firstIndex, cast(this.getSelectedState(i), Int), true);
    }

    public function updateItemBackground(sectionIndex: Int, itemIndex: Int, state: Int, hasCursor: Bool): Void {
        var index: Int = this.sections[sectionIndex].firstIndex + itemIndex;
        var bossSpr: h2d.Object<Dynamic> = this.entries[index].f.getObjectByName("bossSpr");
        var bgObject: h2d.Object<Dynamic> = this.entries[index].f.getObjectByName("bg");
        var bgBorderObject: h2d.Object<Dynamic> = this.entries[index].f.getObjectByName("bgBorder");
        if (Std.is(bgObject, HSprite)) {
            var bgSpr: HSprite = (cast bgObject : HSprite);
            var bgFrontSpr: HSprite = (cast bgBorderObject : HSprite);
            this.updateBackground(bgSpr, bgFrontSpr, state, hasCursor);
        }
        if (Std.is(bossSpr, HSprite)) {
            this.setBossSpr((cast bossSpr : HSprite), index, state == 2);
        }
    }

    public function updateBackground(bgSpr: HSprite, bgFrontSpr: HSprite, state: Int, hasCursor: Bool): Void {
        var var21: h2d.col.IPoint;
        var var111: h2d.col.IPoint;
        var bgSprPivot: SpritePivot;
        var var191: LibGroup;
        var var193: LibGroup;
        var var196: FrameData;
        var bgFrontSprPivot: SpritePivot;
        var var259: LibGroup;
        var var264: LibGroup;
        var var267: FrameData;
        var bgGroup: String = "iconBRCustomBack";
        var bgFrontGroup: String = "iconBRCustomFrame";
        if (state > 0) {
            bgFrontGroup = bgFrontGroup + "Selected";
        }
        if (state > 1) {
            bgFrontGroup = bgFrontGroup + "Mod";
        }
        if (hasCursor) {
            bgGroup = bgGroup + "Highlight";
        }
        var entryWid: Int = this.get_entryWid();
        if (!bgFrontSpr.destroyed && bgFrontSpr.lib != null && bgFrontSpr.groupName != null && bgFrontSpr.frameData != null) {
            var bgFrontSprFrameData: FrameData = bgFrontSpr.frameData;
            bgFrontSpr.rawTile.setPosition(bgFrontSprFrameData.x, bgFrontSprFrameData.y);
            bgFrontSpr.rawTile.setSize(bgFrontSprFrameData.wid, bgFrontSprFrameData.hei);
            var realX2: Float = bgFrontSprFrameData.realX;
            var realY2: Float = bgFrontSprFrameData.realY;
            var realWid2: Float = bgFrontSprFrameData.realWid;
            var realHei2: Float = bgFrontSprFrameData.realHei;
            var21 = new h2d.col.IPoint();
            if (!bgFrontSpr.pivot.isUndefined && !bgFrontSpr.pivot.usingFactor) {
                var21.x = -Std.int(bgFrontSpr.pivot.coordX + realX2);
                var21.y = -Std.int(bgFrontSpr.pivot.coordY + realY2);
            } else {
                if (!bgFrontSpr.pivot.isUndefined && bgFrontSpr.pivot.usingFactor) {
                    var21.x = -Std.int(realWid2 * bgFrontSpr.pivot.centerFactorX + realX2);
                    var21.y = -Std.int(realHei2 * bgFrontSpr.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bgFrontSpr.rawTile.width;
            var rawTileHeight: Float = bgFrontSpr.rawTile.height;
            var21 = new h2d.col.IPoint();
            if (!bgFrontSpr.pivot.isUndefined && !bgFrontSpr.pivot.usingFactor) {
                var21.x = -Std.int(bgFrontSpr.pivot.coordX);
                var21.y = -Std.int(bgFrontSpr.pivot.coordY);
            } else {
                if (!bgFrontSpr.pivot.isUndefined && bgFrontSpr.pivot.usingFactor) {
                    var21.x = -Std.int(rawTileWidth * bgFrontSpr.pivot.centerFactorX);
                    var21.y = -Std.int(rawTileHeight * bgFrontSpr.pivot.centerFactorY);
                }
            }
        }
        bgFrontSpr.rawTile.dx = var21.x;
        bgFrontSpr.rawTile.dy = var21.y;
        bgFrontSpr.posChanged = true;
        bgSpr.posChanged = true;
        var var9: Int = bgFrontSpr.rawTile.width;
        bgSpr.scaleX = bgFrontSpr.scaleX = entryWid / var9;
        var entryHei: Int = this.get_entryHei();
        if (!bgFrontSpr.destroyed && bgFrontSpr.lib != null && bgFrontSpr.groupName != null && bgFrontSpr.frameData != null) {
            var bgFrontSprFrameData2: FrameData = bgFrontSpr.frameData;
            bgFrontSpr.rawTile.setPosition(bgFrontSprFrameData2.x, bgFrontSprFrameData2.y);
            bgFrontSpr.rawTile.setSize(bgFrontSprFrameData2.wid, bgFrontSprFrameData2.hei);
            var realX3: Float = bgFrontSprFrameData2.realX;
            var realY3: Float = bgFrontSprFrameData2.realY;
            var realWid3: Float = bgFrontSprFrameData2.realWid;
            var realHei3: Float = bgFrontSprFrameData2.realHei;
            var111 = new h2d.col.IPoint();
            if (!bgFrontSpr.pivot.isUndefined && !bgFrontSpr.pivot.usingFactor) {
                var111.x = -Std.int(bgFrontSpr.pivot.coordX + realX3);
                var111.y = -Std.int(bgFrontSpr.pivot.coordY + realY3);
            } else {
                if (!bgFrontSpr.pivot.isUndefined && bgFrontSpr.pivot.usingFactor) {
                    var111.x = -Std.int(realWid3 * bgFrontSpr.pivot.centerFactorX + realX3);
                    var111.y = -Std.int(realHei3 * bgFrontSpr.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bgFrontSpr.rawTile.width;
            var rawTileHeight2: Float = bgFrontSpr.rawTile.height;
            var111 = new h2d.col.IPoint();
            if (!bgFrontSpr.pivot.isUndefined && !bgFrontSpr.pivot.usingFactor) {
                var111.x = -Std.int(bgFrontSpr.pivot.coordX);
                var111.y = -Std.int(bgFrontSpr.pivot.coordY);
            } else {
                if (!bgFrontSpr.pivot.isUndefined && bgFrontSpr.pivot.usingFactor) {
                    var111.x = -Std.int(rawTileWidth2 * bgFrontSpr.pivot.centerFactorX);
                    var111.y = -Std.int(rawTileHeight2 * bgFrontSpr.pivot.centerFactorY);
                }
            }
        }
        bgFrontSpr.rawTile.dx = var111.x;
        bgFrontSpr.rawTile.dy = var111.y;
        bgFrontSpr.posChanged = true;
        bgSpr.posChanged = true;
        var9 = bgFrontSpr.rawTile.height;
        bgSpr.scaleY = bgFrontSpr.scaleY = entryHei / var9;
        var zzLib1: Dynamic = null;
        if (zzLib1 != null) {
            if (zzLib1.pages == null || zzLib1.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bgGroup == null) {
                bgSpr.groupName = null;
                bgSpr.group = null;
                bgSpr.frameData = null;
            }
            if (bgSpr.allocated && bgSpr.lib != null) {
                bgSpr.lib.removeChild(bgSpr);
            }
            bgSpr.lib = zzLib1;
            if (bgSpr.allocated) {
                bgSpr.lib.addChild(bgSpr);
            }
            if (bgSpr.pivot.isUndefined) {
                bgSprPivot = bgSpr.pivot;
                bgSprPivot.centerFactorX = bgSpr.lib.defaultCenterX;
                bgSprPivot.centerFactorY = bgSpr.lib.defaultCenterY;
                bgSprPivot.usingFactor = true;
                bgSprPivot.isUndefined = false;
            }
        }
        if (bgGroup != null && bgGroup != bgSpr.groupName) {
            bgSpr.groupName = bgGroup;
        }
        if (!bgSpr.destroyed && bgSpr.lib != null && bgSpr.groupName != null) {
            var bgSprLib2: SpriteLib = bgSpr.lib;
            var bgSprGroupName: String = bgSpr.groupName;
            if (bgSprGroupName == null) {
                var191 = bgSprLib2.currentGroup;
            } else {
                var191 = bgSprLib2.groups.get(bgSprGroupName);
            }
            bgSpr.group = var191;
            var bgSprLib: SpriteLib = bgSpr.lib;
            var bgSprGroupName2: String = bgSpr.groupName;
            if (bgSprGroupName2 == null) {
                var193 = bgSprLib.currentGroup;
            } else {
                var193 = bgSprLib.groups.get(bgSprGroupName2);
            }
            if (var193 == null) {
                var196 = null;
            } else {
                var196 = var193.frames[0];
            }
            bgSpr.frameData = var196;
            if (bgSpr.frameData == null) {
                throw 'Unknown frame: ${bgSpr.groupName}(${0})';
            }
            if (bgSpr.rawTile == null) {
                bgSpr.rawTile = bgSpr.lib.pages[bgSpr.frameData.page].clone();
            } else {
                bgSpr.rawTile.setTexture(bgSpr.lib.pages[bgSpr.frameData.page].innerTex);
            }
            if (bgSpr.lastPage != bgSpr.frameData.page && bgSpr.onPageChange != null) {
                bgSpr.onPageChange();
            }
            bgSpr.lastPage = bgSpr.frameData.page;
            bgSpr.setFrame(0);
        } else {
            bgSpr.setEmptyTexture();
        }
        var zzLib2: Dynamic = null;
        if (zzLib2 != null) {
            if (zzLib2.pages == null || zzLib2.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bgFrontGroup == null) {
                bgFrontSpr.groupName = null;
                bgFrontSpr.group = null;
                bgFrontSpr.frameData = null;
            }
            if (bgFrontSpr.allocated && bgFrontSpr.lib != null) {
                bgFrontSpr.lib.removeChild(bgFrontSpr);
            }
            bgFrontSpr.lib = zzLib2;
            if (bgFrontSpr.allocated) {
                bgFrontSpr.lib.addChild(bgFrontSpr);
            }
            if (bgFrontSpr.pivot.isUndefined) {
                bgFrontSprPivot = bgFrontSpr.pivot;
                bgFrontSprPivot.centerFactorX = bgFrontSpr.lib.defaultCenterX;
                bgFrontSprPivot.centerFactorY = bgFrontSpr.lib.defaultCenterY;
                bgFrontSprPivot.usingFactor = true;
                bgFrontSprPivot.isUndefined = false;
            }
        }
        if (bgFrontGroup != null && bgFrontGroup != bgFrontSpr.groupName) {
            bgFrontSpr.groupName = bgFrontGroup;
        }
        if (!bgFrontSpr.destroyed && bgFrontSpr.lib != null && bgFrontSpr.groupName != null) {
            var bgFrontSprLib: SpriteLib = bgFrontSpr.lib;
            var bgFrontSprGroupName: String = bgFrontSpr.groupName;
            if (bgFrontSprGroupName == null) {
                var259 = bgFrontSprLib.currentGroup;
            } else {
                var259 = bgFrontSprLib.groups.get(bgFrontSprGroupName);
            }
            bgFrontSpr.group = var259;
            var bgFrontSprLib2: SpriteLib = bgFrontSpr.lib;
            var bgFrontSprGroupName2: String = bgFrontSpr.groupName;
            if (bgFrontSprGroupName2 == null) {
                var264 = bgFrontSprLib2.currentGroup;
            } else {
                var264 = bgFrontSprLib2.groups.get(bgFrontSprGroupName2);
            }
            if (var264 == null) {
                var267 = null;
            } else {
                var267 = var264.frames[0];
            }
            bgFrontSpr.frameData = var267;
            if (bgFrontSpr.frameData == null) {
                throw 'Unknown frame: ${bgFrontSpr.groupName}(${0})';
            }
            if (bgFrontSpr.rawTile == null) {
                bgFrontSpr.rawTile = bgFrontSpr.lib.pages[bgFrontSpr.frameData.page].clone();
            } else {
                bgFrontSpr.rawTile.setTexture(bgFrontSpr.lib.pages[bgFrontSpr.frameData.page].innerTex);
            }
            if (bgFrontSpr.lastPage != bgFrontSpr.frameData.page && bgFrontSpr.onPageChange != null) {
                bgFrontSpr.onPageChange();
            }
            bgFrontSpr.lastPage = bgFrontSpr.frameData.page;
            bgFrontSpr.setFrame(0);
        } else {
            bgFrontSpr.setEmptyTexture();
        }
    }

    public function getSelectedState(index: Int): Null<Int> {
        var var26: { var idx: Int; var kind: String; var state: Int; };
        var filteredPickedBoss: Array<{ var idx: Int; var kind: String; var state: Int; }> = ([] : Array<{ var idx: Int; var kind: String; var state: Int; }>);
        for (var10 in this.pickedBoss) {
            if (var10.kind == (this.bossEntry.get(index) : Data.BossRush_bosses).boss.id) {
                filteredPickedBoss.push(var10);
            }
        }
        if (filteredPickedBoss.length > 0) {
            var26 = filteredPickedBoss[0];
        } else {
            return null;
        }
        return var26.state;
    }

    public override function isEntryLocked(i: Int): Bool {
        var var10: Bool;
        var var4: Int;
        var var12: Int;
        var enumFromCdbId2: tool.DLCId;
        var var69: Bool;
        var var70: Int;
        var var71: Int;
        var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; } = this.bossEntry.get(i);
        var dlc2: String = (bossData : Data.BossRush_bosses).boss.dlc;
        if (dlc2 != null) {
            var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc2);
            var10 = tool.DLC.installMaskCacheDirty;
            if (var10) {
                var4 = 0;
                var12 = 1;
                for (var19 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var19))) {
                        var4 = var4 | var12;
                    }
                    var12 = var12 << 1;
                }
                tool.DLC.installMask = var4;
                var10 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (enumFromCdbId) {
                case RiseOfTheGiant:
                    var10 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    var10 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    var10 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    var10 = tool.DLC.installMask & 8 != 0;
                case Purple:
                    var10 = tool.DLC.installMask & 16 != 0;
            }
        } else {
            var10 = true;
        }
        if (var10) {
            var dlc3: String = (bossData : Data.BossRush_bosses).level.dlc;
            if (dlc3 != null) {
                enumFromCdbId2 = tool.DLC.getEnumFromCdbId(dlc3);
                var69 = tool.DLC.installMaskCacheDirty;
                if (var69) {
                    var70 = 0;
                    var71 = 1;
                    for (var78 in Type.allEnums(tool.DLCId)) {
                        if (Api.isDlcInstalled(tool.DLC.getSteamId(var78))) {
                            var70 = var70 | var71;
                        }
                        var71 = var71 << 1;
                    }
                    tool.DLC.installMask = var70;
                    var69 = false;
                    tool.DLC.installMaskCacheDirty = false;
                }
                switch (enumFromCdbId2) {
                    case RiseOfTheGiant:
                        var69 = tool.DLC.installMask & 1 != 0;
                    case BadSeed:
                        var69 = tool.DLC.installMask & 2 != 0;
                    case FatalFalls:
                        var69 = tool.DLC.installMask & 4 != 0;
                    case TheQueenAndTheSea:
                        var69 = tool.DLC.installMask & 8 != 0;
                    case Purple:
                        var69 = tool.DLC.installMask & 16 != 0;
                }
            } else {
                var69 = true;
            }
        } else {
            var69 = false;
        }
        if (!var69) {
            return true;
        }
        return pr.Game.ME.user.userStats.getReachedBiomeCount(bossData.level) <= 0;
    }

    public override function onResize(): Void {
        var var22: Int;
        var pixelScale: Float;
        super.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var22 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var22 = hxd.Window.getInstance().get_width();
        }
        var var23: Float = var22 * 0.5;
        var totalWidth: Int = Std.int(var23);
        for (s in this.separators) {
            s.posChanged = true;
            s.scaleX = totalWidth;
            pixelScale = this.get_pixelScale();
            s.posChanged = true;
            s.scaleY = pixelScale;
        }
        this.updateOrderList();
        var hei: Int = this.get_maxPixelHei();
        this.rightFlow.set_minHeight(this.rightFlow.set_maxHeight(Std.int(hei / 2)));
        this.rightFlow.set_minWidth(this.rightFlow.set_maxWidth(Std.int(this.get_pixelScale() * 112.0)));
        this.rightFlow.reflow();
    }

    public function toggleAll(): Void {
        var var26: Int;
        if (this.toggleSwitch + 1 > 2) {
            var26 = 0;
        } else {
            var26 = this.toggleSwitch + 1;
        }
        this.toggleSwitch = var26;
        var entriesLength: Int = this.entries.length;
        for (i in 0...entriesLength) {
            if (this.isEntryLocked(i)) {
                continue;
            }
            this._pickBoss(i, this.toggleSwitch);
            this.updateItemBackground(this.getSectionIndex(i), i - this.sections[this.getSectionIndex(i)].firstIndex, cast(this.getSelectedState(i), Int), false);
        }
        this.updateOrderList();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/fx_bossrush_statue.wav", hxd.res.Sound) : hxd.res.Sound), null);
    }

    public override function postUpdate(): Void {
        var parent2: tool.Controller;
        var var50: Int;
        var var58: Bool;
        var var62: Int;
        var var17: Bool;
        var var74: Int;
        var var19: Bool;
        var var84: Bool;
        var parent3: tool.Controller;
        var var131: Int;
        var var141: Bool;
        var var145: Int;
        var var155: Bool;
        var var159: Int;
        var var20: Bool;
        var var169: Bool;
        super.postUpdate();
        if (this.controller != null) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent2 = controller2.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[21]) && !parent2.padIsPressed(parent2.get_bindings().padB[21]) && !parent2.padIsPressed(parent2.get_bindings().padC[21])) {
                    var50 = parent2.get_bindings().primary[21];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var50 >= 0) {
                        var58 = hxd.Key.isPressed(var50);
                    } else {
                        var58 = false;
                    }
                    if (!var58) {
                        var62 = parent2.get_bindings().secondary[21];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var62 >= 0) {
                            var17 = hxd.Key.isPressed(var62);
                        } else {
                            var17 = false;
                        }
                    } else {
                        var17 = true;
                    }
                    if (!var17) {
                        var74 = parent2.get_bindings().third[21];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var74 >= 0) {
                            var19 = hxd.Key.isPressed(var74);
                        } else {
                            var19 = false;
                        }
                        var84 = var19;
                    } else {
                        var84 = true;
                    }
                } else {
                    var84 = true;
                }
            } else {
                var84 = false;
            }
        } else {
            var84 = false;
        }
        if (var84) {
            this.toggleAll();
        }
        if (this.controller != null) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent3 = controller3.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[15]) && !parent3.padIsPressed(parent3.get_bindings().padB[15]) && !parent3.padIsPressed(parent3.get_bindings().padC[15])) {
                    var131 = parent3.get_bindings().primary[15];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var131 >= 0) {
                        var141 = hxd.Key.isPressed(var131);
                    } else {
                        var141 = false;
                    }
                    if (!var141) {
                        var145 = parent3.get_bindings().secondary[15];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var145 >= 0) {
                            var155 = hxd.Key.isPressed(var145);
                        } else {
                            var155 = false;
                        }
                    } else {
                        var155 = true;
                    }
                    if (!var155) {
                        var159 = parent3.get_bindings().third[15];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var159 >= 0) {
                            var20 = hxd.Key.isPressed(var159);
                        } else {
                            var20 = false;
                        }
                        var169 = var20;
                    } else {
                        var169 = true;
                    }
                } else {
                    var169 = true;
                }
            } else {
                var169 = false;
            }
        } else {
            var169 = false;
        }
        if (var169) {
            this.confirm();
        }
    }

    public override function onValidate(): Void {
        var section: { var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; };
        super.onValidate();
        if (super.getEntryAt(this.curX, this.curY).isLocked) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
            return;
        }
        if (super.getEntryAt(this.curX, this.curY) != null) {
            var index: Int = super.getEntryAt(this.curX, this.curY).i;
            var sectionsLength: Int = this.sections.length;
            for (i in 0...sectionsLength) {
                section = this.sections[i];
                if (index >= section.firstIndex) {
                    if (i + 1 < this.sections.length) {
                        if (index < this.sections[i + 1].firstIndex) {
                            this.sectionsCallbacks[i](index);
                            break;
                        }
                    } else {
                        this.sectionsCallbacks[i](index);
                        break;
                    }
                }
            }
        }
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/fx_bossrush_statue.wav", hxd.res.Sound) : hxd.res.Sound), null);
    }

    public function confirm(): Void {
        var sectionIndex: Int;
        var entryState: Int;
        var get2: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; };
        var choosedBosses: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }> = ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }>);
        for (entry in this.pickedBoss) {
            if (entry.state > 0) {
                sectionIndex = this.getSectionIndex(entry.idx);
                entryState = entry.state;
                get2 = this.bossEntry.get(entry.idx);
                choosedBosses.push({ tier: sectionIndex, state: entryState, bossData: get2 });
            }
        }
        if (choosedBosses.length == 0) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
            return;
        }
        new Confirmation(this, GetText.inlineL113(Lang.t, "U34_CONFIRM_BR_CUSTOM", null), (__anon_37870).bind(__ClosureCtx_24732.Ctx(choosedBosses, this)), __anon_37873, null, null, null);
    }

    public override function getTitleText(): String {
        return Lang.t.untranslated("");
    }

    public static function __anon_37870(choosedBosses: __ClosureCtx_24732): Void {
        (switch (choosedBosses) { case __ClosureCtx_24732.Ctx(_, __param): __param; }).close();
        Audio.ME.stopMusic(cast 1);
        (new UseBRDoor(pr.Game.ME.hero, (switch (choosedBosses) { case __ClosureCtx_24732.Ctx(_, __param): __param; }).parentDoor, __anon_37871)).onDisposeCb = function() {
        Main.ME.writeSave();
        tool.log.LogUtils.logInformation("Launch boss rush from door custom", cast { fileName: "src/ui/sel/BossSelector.hx", lineNumber: 389, className: "ui.sel.BossSelector", methodName: "confirm" });
        Main.ME.launchGame(LaunchMode.NewBossRushGame(pr.Game.ME.data.cgData != null, tool.bossRush.BossRushModeLength.Short, tool.bossRush.BossRushModeDifficulty.Simple, cast (switch (choosedBosses) { case __ClosureCtx_24732.Ctx(__param, _): __param; })), null, null);
    };
    }

    public static function __anon_37871(): Void {
    }

    public static function __anon_37873(): Void {
    }
}
