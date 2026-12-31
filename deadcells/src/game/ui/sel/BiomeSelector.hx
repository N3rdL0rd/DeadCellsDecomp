// This file has been completely decompiled.
package ui.sel;

import ui.sel.GridSelector;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.FlowBox;
import ui.Text;

class BiomeSelector extends GridSelector {
    public var groups: Array<Int>;
    public var levels: Array<{ var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Rows.LevelRow2; var mobTier: Int; var name: String; var scrollUps: Int; }>;
    public var validateCb: (({ var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Rows.LevelRow2; var mobTier: Int; var name: String; var scrollUps: Int; }) -> Void);
    public var rightFlowHei: Int;
    public var rightFlowWid: Int;
    public var nameText: Text;
    public var preSelectedBiome: String;

    public function new(groups: Array<Int>, validateCb: (({ var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Rows.LevelRow2; var mobTier: Int; var name: String; var scrollUps: Int; }) -> Void), preSelectedBiome: String) {
        this.rightFlowWid = 192;
        this.rightFlowHei = 192;
        this.groups = groups;
        this.validateCb = validateCb;
        this.preSelectedBiome = preSelectedBiome;
        super();
    }

    public function get_curBiome(): { var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Rows.LevelRow2; var mobTier: Int; var name: String; var scrollUps: Int; } {
        return this.levels[super.getEntryAt(this.curX, this.curY).i];
    }

    public override function get_entryWid(): Int {
        return 80;
    }

    public override function get_entryHei(): Int {
        return 45;
    }

    public override function get_wid(): Int {
        return 3;
    }

    public override function initGrid(): Void {
        var tile: h2d.Tile;
        this.levels = ([] : Array<{ var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Rows.LevelRow2; var mobTier: Int; var name: String; var scrollUps: Int; }>);
        var dataLevels: Array<Rows.LevelRow2> = (cast Data.level.all : Array<Rows.LevelRow2>).copy();
        for (level_ in dataLevels) {
            if (this.levelIsFiltered(level_)) {
                tile = Assets.levelLogos.getLevelLogo(level_.id);
                tile.scaleToSize(this.get_entryWid(), this.get_entryHei());
                this.levels.push({ level: level_, id: level_.id, name: Lang.t.get(level_.name, null), bitmap: new h2d.Bitmap(tile, null), mobTier: Cdb.getMobTier(level_.id, pr.Game.ME.user.br_numActivated()), scrollUps: tool.DebugInventoryGen.getEstimatedScrollUps(pr.Game.ME.user, level_.id) + 3, gearLevel: level_.baseLootLevel + pr.Game.ME.user.br_getExtraLootLevel() });
            }
        }
        this.levels.sort((a, b) -> {
            var hasSeenA: Bool = pr.Game.ME.user.userStats.hasSeenLevel(a.id);
            var hasSeenB: Bool = pr.Game.ME.user.userStats.hasSeenLevel(b.id);
            if (!hasSeenB) return -1;
            if (!hasSeenA) return 1;
            var score: Int = 0;
            if (a.level.mapDepth > b.level.mapDepth) score += 10;
            if (a.level.mapDepth < b.level.mapDepth) score -= 10;
            if (a.id == "SewerShort") score += 0;
            var difficultyScoreA: Int = a.mobTier + a.scrollUps + a.gearLevel;
            var difficultyScoreB: Int = b.mobTier + b.scrollUps + b.gearLevel;
            if (difficultyScoreB < difficultyScoreA) score++;
            else if (difficultyScoreA < difficultyScoreB) score--;
            return score;
        });
        super.initEntries(this.levels.length);
        if (this.preSelectedBiome == null) {
            super.selectEntryAt(0, 0);
        } else {
            var index: Int = 0;
            var levelsLength: Int = this.levels.length;
            for (i in 0...levelsLength) {
                if (this.levels[i].id == this.preSelectedBiome) {
                    index = i;
                    break;
                }
            }
            super.disableScrollTweenOnce();
            super.selectEntry(this.entries[index], false);
        }
    }

    public function levelIsFiltered(level_: Rows.LevelRow2): Bool {
        var inGroup: Bool = false;
        for (group in this.groups) {
            if (level_.group == group) {
                inGroup = true;
                break;
            }
        }
        var flag: Bool;
        if (inGroup) {
            var n: Null<Int> = 16;
            var level_FlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = level_.flagsProps;
            var flag2: Bool;
            if (n != null) {
                flag2 = level_FlagsProps.genFlags & 1 << cast(n, Int) != 0;
            } else {
                var zzShiftLoot: Null<Int> = null;
                var zzShiftGameplay: Null<Int> = null;
                var zzShiftMeta: Null<Int> = null;
                var zzShiftVisual: Null<Int> = null;
                if (zzShiftLoot != null) {
                    flag2 = level_FlagsProps.lootFlags & 1 << cast(zzShiftLoot, Int) != 0;
                } else {
                    if (zzShiftGameplay != null) {
                        flag2 = level_FlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay, Int) != 0;
                    } else {
                        if (zzShiftMeta != null) {
                            flag2 = level_FlagsProps.metaFlags & 1 << cast(zzShiftMeta, Int) != 0;
                        } else {
                            flag2 = zzShiftVisual == null || level_FlagsProps.visualFlags & 1 << cast(zzShiftVisual, Int) != 0;
                        }
                    }
                }
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        return flag && level_.id != "Bank";
    }

    public override function initRightFlow(): Void {
        var noBg: Null<Bool> = null;
        this.rightFlow = FlowBox.createBoxValidation(null, cast 5, cast 5, noBg, null);
        this.rightFlow.set_multiline(true);
        this.rightFlow.set_verticalAlign(this.rightFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle));
        this.mainFlow.addChild(this.rightFlow);
        this.nameText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.nameText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.root.addChild(this.nameText);
    }

    public override function isEntryLocked(i: Int): Bool {
        return !pr.Game.ME.user.userStats.hasSeenLevel(this.levels[i].id);
    }

    public override function getIconBmp(i: Int, p: h2d.Object): h2d.Object {
        var bmp: h2d.Bitmap = this.levels[i].bitmap;
        if (bmp != null && bmp.parent != null) {
            bmp.parent.removeChild(bmp);
        }
        p.addChild(bmp);
        return bmp;
    }

    public override function getLockSprite(p: h2d.Object, i: Null<Int>): h2d.Object {
        var zzSmooth: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "levelLocked", 0, null);
        if (p != null) {
            p.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        return hSprite;
    }

    public override function updateRightFlow(): Void {
        this.nameText.set_text(this.isEntryLocked(super.getEntryAt(this.curX, this.curY).i)
            ? GetText.inlineL113(Lang.t, "VERROUILLÉ", null)
            : this.get_curBiome().name);
        this.updateTextsPosition();
    }

    public function get_globalRightFlow(): h2d.col.Point {
        return Main.ME.localToGlobal(this.rightFlow);
    }

    public function get_globalRightFlowCenterX(): Float {
        return this.get_globalRightFlow().x + this.rightFlow.get_outerWidth() / 2.0;
    }

    public function get_globalRightFlowCenterY(): Float {
        return this.get_globalRightFlow().y + this.rightFlow.get_outerHeight() / 2.0;
    }

    public function resizeText(t: Text): Void {
        t.onResize();
        t.maxWidthWanted = this.rightFlow.get_innerWidth() - Std.int(this.get_pixelScale() * 10.0);
        t.onResize();
    }

    public function centerText(t: Text, yOffset: Float): Void {
        var x: Float = this.get_globalRightFlowCenterX() - Std.int(t.get_textWidth() * t.scaleX) / 2.0;
        var y: Float = this.get_globalRightFlow().y + Std.int(this.get_pixelScale() * yOffset);
        t.x = x;
        t.y = y;
    }

    public function updateTextsPosition(resize: Bool = false): Void {
        if (resize) {
            this.resizeText(this.nameText);
        }
        this.centerText(this.nameText, 10.0);
    }

    public override function getTitleText(): String {
        return GetText.inlineL113(Lang.t, "Levels", null);
    }

    public override function onResize(): Void {
        super.onResize();
        var rightFlowWid: Float = this.rightFlowWid;
        this.rightFlow.set_minWidth(this.rightFlow.set_maxWidth(Std.int(this.get_pixelScale() * rightFlowWid)));
        var rightFlowHei: Float = this.rightFlowHei;
        this.rightFlow.set_minHeight(this.rightFlow.set_maxHeight(Std.int(this.get_pixelScale() * rightFlowHei)));
        this.rightFlow.reflow();
        this.mainFlow.reflow();
        var mainFlow: h2d.Flow = this.mainFlow;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = customStageWidth / 2.0 - this.mainFlow.get_outerWidth() / 2.0;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var y: Float = customStageHeight / 2.0 - this.mainFlow.get_outerHeight() / 2.0;
        mainFlow.x = x;
        mainFlow.y = y;
        this.updateTextsPosition(true);
    }

    public override function onValidate(): Void {
        if (!super.getEntryAt(this.curX, this.curY).isLocked) {
            this.validateCb(this.get_curBiome());
        }
        super.onValidate();
    }
}
