// This file has been completely decompiled.
package ui.sel;

import ui.sel.GridSelector;
import ui.HUD;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;

class BossRushStatueSelector extends GridSelector {
    public var statue: en.deco.BossRushStatue;
    public var sectionsCallbacks: Array<((Int) -> Void)>;
    public var sectionsIconName: Array<String>;
    public var architect: en.inter.npc.Architect;

    public function new(_architect: en.inter.npc.Architect) {
        this.architect = _architect;
        this.statue = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 23410) : Array<en.deco.BossRushStatue>)[0];
        super();
        this.closeOnValidate = false;
    }

    public override function getTitleText(): String {
        return Lang.t.untranslated("");
    }

    public override function pauseGame(): Void {
        var statue2: en.deco.BossRushStatue = this.statue;
        var statue3: en.deco.BossRushStatue = this.statue;
        pr.Game.ME.curLevel.viewport.goTo((statue2.cx + statue2.xr) * 24.0 - 24.0, (statue3.cy + statue3.yr) * 24.0 + 144.0, null);
        HUD.ME.hide(null);
    }

    public override function initGrid(): Void {
        this.initEntries(0);
        super.disableScrollTweenOnce();
        super.selectEntry(this.entries[0]);
    }

    public override function onValidate(): Void {
        var section: { var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; };
        if (super.getEntryAt(this.curX, this.curY).isLocked) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
            return;
        }
        var bossRushData: tool.bossRush.BossRushData = Main.ME.user.userStats.bossRushData;
        if (super.getEntryAt(this.curX, this.curY) != null) {
            var index: Int = super.getEntryAt(this.curX, this.curY).i;
            var sectionsLength: Int = this.sections.length;
            for (i in 0...sectionsLength) {
                section = this.sections[i];
                if (index >= section.firstIndex) {
                    if (i + 1 < this.sections.length) {
                        if (index < this.sections[i + 1].firstIndex) {
                            this.sectionsCallbacks[i](index - section.firstIndex);
                            break;
                        }
                    } else {
                        this.sectionsCallbacks[i](index - section.firstIndex);
                        break;
                    }
                }
            }
        }
        if (this.statue != null) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/fx_bossrush_statue.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.statue.updateSprites();
        }
        super.onValidate();
    }

    public override function initEntries(size: Int): Void {
        var cx: Int = 0;
        var cy: Int = 0;
        this.sections = ([] : Array<{ var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; }>);
        this.entries = ([] : Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }>);
        this.sectionsCallbacks = ([] : Array<((Int) -> Void)>);
        this.sectionsIconName = ([] : Array<String>);
        var bossRushData: tool.bossRush.BossRushData = Main.ME.user.userStats.bossRushData;
        this.sectionsIconName.push("iconBRStatueBase");
        this.sectionsIconName.push("iconBRStatueCap");
        this.sectionsIconName.push("iconBRStatuePant");
        this.sectionsIconName.push("iconBRStatueSkirt");
        this.sectionsIconName.push("iconBRStatueSkull");
        this.sectionsIconName.push("iconBRStatueTop");
        this.sectionsIconName.push("iconBRStatueWeapon");
        this.sectionsIconName.push("iconBRStatueMat");
        var basementCount: Int = cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).basement : Dynamic).range[0], Int);
        cy = super.addSectionAt(GetText.inlineL113(Lang.t, "U31_STATUE_BASE_SECTION", null), cy, basementCount);
        this.sectionsCallbacks.push((this_) -> {
        this.updateItemBackground(0, bossRushData.basement, false, false);
        bossRushData.basement = this_;
        this.updateItemBackground(0, bossRushData.basement, true, true);
        return;
    });
        var capCount: Int = cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).cap : Dynamic).range[0], Int);
        cy = super.addSectionAt(GetText.inlineL113(Lang.t, "U31_STATUE_CAP", null), cy, capCount);
        this.sectionsCallbacks.push((this_) -> {
        this.updateItemBackground(1, bossRushData.cap, false, false);
        bossRushData.cap = this_;
        this.updateItemBackground(1, bossRushData.cap, true, true);
        return;
    });
        var pantCount: Int = cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).pant : Dynamic).range[0], Int);
        cy = super.addSectionAt(GetText.inlineL113(Lang.t, "U31_STATUE_PANT_SECTION", null), cy, pantCount);
        this.sectionsCallbacks.push((this_) -> {
        this.updateItemBackground(2, bossRushData.pant, false, false);
        bossRushData.pant = this_;
        this.updateItemBackground(2, bossRushData.pant, true, true);
        return;
    });
        var skirtCount: Int = cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).skirt : Dynamic).range[0], Int);
        cy = super.addSectionAt(GetText.inlineL113(Lang.t, "U31_STATUE_SKIRT_SECTION", null), cy, skirtCount);
        this.sectionsCallbacks.push((this_) -> {
        this.updateItemBackground(3, bossRushData.skirt, false, false);
        bossRushData.skirt = this_;
        this.updateItemBackground(3, bossRushData.skirt, true, true);
        return;
    });
        var skullCount: Int = cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).skull : Dynamic).range[0], Int);
        cy = super.addSectionAt(GetText.inlineL113(Lang.t, "U31_STATUE_SKULL_SECTION", null), cy, skullCount);
        this.sectionsCallbacks.push((this_) -> {
        this.updateItemBackground(4, bossRushData.skull, false, false);
        bossRushData.skull = this_;
        this.updateItemBackground(4, bossRushData.skull, true, true);
        return;
    });
        var topCount: Int = cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).top : Dynamic).range[0], Int);
        cy = super.addSectionAt(GetText.inlineL113(Lang.t, "U31_STATUE_TOP_SECTION", null), cy, topCount);
        this.sectionsCallbacks.push((this_) -> {
        this.updateItemBackground(5, bossRushData.top, false, false);
        bossRushData.top = this_;
        this.updateItemBackground(5, bossRushData.top, true, true);
        return;
    });
        var weaponCount: Int = cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).weapon : Dynamic).range[0], Int);
        cy = super.addSectionAt(GetText.inlineL113(Lang.t, "U31_STATUE_WEAPON_SECTION", null), cy, weaponCount);
        this.sectionsCallbacks.push((this_) -> {
        this.updateItemBackground(6, bossRushData.weapon, false, false);
        bossRushData.weapon = this_;
        this.updateItemBackground(6, bossRushData.weapon, true, true);
        return;
    });
        var materialCount: Int = cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).material : Dynamic).range[0], Int);
        cy = super.addSectionAt(GetText.inlineL113(Lang.t, "U31_STATUE_MATERIAL_SECTION", null), cy, materialCount);
        this.sectionsCallbacks.push((this_) -> {
        this.updateItemBackground(7, bossRushData.material, false, false);
        bossRushData.material = this_;
        this.updateItemBackground(7, bossRushData.material, true, true);
        return;
    });
    }

    public override function createNewSectionText(f: h2d.Flow, sectionName: String): Text {
        f.set_verticalAlign(h2d.FlowAlign.Top);
        return super.createNewSectionText(f, sectionName);
    }

    public function getSectionIndex(index: Int): Int {
        var sectionsLength: Int = this.sections.length;
        for (i in 0...sectionsLength) {
            var section: { var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; };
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
        return -1;
    }

    public function isSelected(index: Int): Bool {
        var sectionIndex: Int = this.getSectionIndex(index);
        if (sectionIndex == -1) {
            return false;
        }
        var itemIndex: Int = index - this.sections[sectionIndex].firstIndex;
        var bossRushData: tool.bossRush.BossRushData = Main.ME.user.userStats.bossRushData;
        switch (sectionIndex) {
            case 0:
                return bossRushData.basement == itemIndex;
            case 1:
                return bossRushData.cap == itemIndex;
            case 2:
                return bossRushData.pant == itemIndex;
            case 3:
                return bossRushData.skirt == itemIndex;
            case 4:
                return bossRushData.skull == itemIndex;
            case 5:
                return bossRushData.top == itemIndex;
            case 6:
                return bossRushData.weapon == itemIndex;
            case 7:
                return bossRushData.material == itemIndex;
            default:
                return false;
        }
    }

    public override function isEntryLocked(i: Int): Bool {
        var sectionIndex: Int = this.getSectionIndex(i);
        if (sectionIndex == -1) {
            return false;
        }
        var itemIndex: Int = i - this.sections[sectionIndex].firstIndex;
        var bossRushData: tool.bossRush.BossRushData = Main.ME.user.userStats.bossRushData;
        switch (sectionIndex) {
            case 0:
                return !bossRushData.basementUnlock[itemIndex].unlock;
            case 1:
                return !bossRushData.capUnlock[itemIndex].unlock;
            case 2:
                return !bossRushData.pantUnlock[itemIndex].unlock;
            case 3:
                return !bossRushData.skirtUnlock[itemIndex].unlock;
            case 4:
                return !bossRushData.skullUnlock[itemIndex].unlock;
            case 5:
                return !bossRushData.topUnlock[itemIndex].unlock;
            case 6:
                return !bossRushData.weaponUnlock[itemIndex].unlock;
            case 7:
                return !bossRushData.materialUnlock[itemIndex].unlock;
            default:
                return true;
        }
    }

    public override function getIconBmp(i: Int, p: h2d.Object<Dynamic>): h2d.Object<Dynamic> {
        var layer: h2d.Layers = new h2d.Layers(p);
        var sectionIndex: Int = this.getSectionIndex(i);
        if (sectionIndex >= 0) {
            var itemIndex: Int = i - this.sections[sectionIndex].firstIndex;
            var bitmap: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile(this.sectionsIconName[sectionIndex] + ("" + itemIndex), 0, 0.0, 0.0, (null : libs.heaps.slib.TileFlipMode)), null);
            layer.addChildAt(bitmap, 1);
        }
        var bgParent: h2d.Object<Dynamic> = null;
        var smooth: Null<Bool> = null;
        var bg: HSprite = new HSprite(Assets.ui, "iconBRStatueBack", 0, null);
        if (bgParent != null) {
            bgParent.addChild(bg);
        }
        var bgPivot: SpritePivot = bg.pivot;
        bgPivot.centerFactorX = 0.0;
        bgPivot.centerFactorY = 0.0;
        bgPivot.usingFactor = true;
        bgPivot.isUndefined = false;
        if (smooth != null) {
            bg.smooth = smooth;
        }
        bg.name = "bg";
        layer.addChildAt(bg, 0);
        this.updateBackground(bg, this.isSelected(i), false);
        return layer;
    }

    public override function beforeUpdateSelection(): Void {
        if (super.getEntryAt(this.curX, this.curY) == null) {
            return;
        }
        var bgObject: h2d.Object<Dynamic> = super.getEntryAt(this.curX, this.curY).f.getObjectByName("bg");
        if (Std.is(bgObject, HSprite)) {
            var bgSpr: HSprite = (cast bgObject : HSprite);
            this.updateBackground(bgSpr, this.isSelected(super.getEntryAt(this.curX, this.curY).i), false);
        }
    }

    public override function updateSelection(scroll: Bool = true): Void {
        super.updateSelection(scroll);
        if (super.getEntryAt(this.curX, this.curY) == null) {
            return;
        }
        var bgObject: h2d.Object<Dynamic> = super.getEntryAt(this.curX, this.curY).f.getObjectByName("bg");
        if (Std.is(bgObject, HSprite)) {
            var bgSpr: HSprite = (cast bgObject : HSprite);
            this.updateBackground(bgSpr, this.isSelected(super.getEntryAt(this.curX, this.curY).i), true);
        }
    }

    public function updateItemBackground(sectionIndex: Int, itemIndex: Int, selected: Bool, hasCursor: Bool): Void {
        var index: Int = this.sections[sectionIndex].firstIndex + itemIndex;
        var bgObject: h2d.Object<Dynamic> = this.entries[index].f.getObjectByName("bg");
        if (Std.is(bgObject, HSprite)) {
            var bgSpr: HSprite = (cast bgObject : HSprite);
            this.updateBackground(bgSpr, selected, hasCursor);
        }
    }

    public function updateBackground(bgSpr: HSprite, selected: Bool, hasCursor: Bool): Void {
        var bgGroup: String = "iconBRStatueBack";
        if (selected) {
            bgGroup = bgGroup + "Select";
        }
        if (hasCursor) {
            bgGroup = bgGroup + "Highlight";
        }
        var zzLib0: Dynamic = null;
        if (zzLib0 != null) {
            if (zzLib0.pages == null || zzLib0.pages.length == 0) {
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
            bgSpr.lib = zzLib0;
            if (bgSpr.allocated) {
                bgSpr.lib.addChild(bgSpr);
            }
            if (bgSpr.pivot.isUndefined) {
                var bgSprPivot: SpritePivot;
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
            var var55: LibGroup;
            if (bgSprGroupName == null) {
                var55 = bgSprLib2.currentGroup;
            } else {
                var55 = bgSprLib2.groups.get(bgSprGroupName);
            }
            bgSpr.group = var55;
            var bgSprLib: SpriteLib = bgSpr.lib;
            var bgSprGroupName2: String = bgSpr.groupName;
            var var57: LibGroup;
            if (bgSprGroupName2 == null) {
                var57 = bgSprLib.currentGroup;
            } else {
                var57 = bgSprLib.groups.get(bgSprGroupName2);
            }
            var var60: FrameData;
            if (var57 == null) {
                var60 = null;
            } else {
                var60 = var57.frames[0];
            }
            bgSpr.frameData = var60;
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
    }

    public override function setMainFlowPos(): Void {
        this.mainFlow.reflow();
        var mainFlow2: h2d.Flow = this.mainFlow;
        var var15: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var15 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var15 = hxd.Window.getInstance().get_width();
        }
        var var20: Float = var15 / 3.0 - this.mainFlow.get_outerWidth() / 2.0;
        var var25: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var25 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var25 = hxd.Window.getInstance().get_height();
        }
        var var34: Float = var25 / 2.0 - this.mainFlow.get_outerHeight() / 2.0;
        mainFlow2.posChanged = true;
        mainFlow2.x = var20;
        mainFlow2.posChanged = true;
        mainFlow2.y = var34;
    }

    public override function close(): Void {
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        if (this.architect != null) {
            this.architect.onSelectorClose();
        }
        super.close();
    }
}
