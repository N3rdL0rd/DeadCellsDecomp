// This file has been completely decompiled.
package ui;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import steam.Api;
import ui.LevelCard;

class WorldMap {
    public static var _columnGap: Int = 525;
    public static var _baseX: Int = 150;
    public static var _rowGap: Int = 250;
    public static var _colOffsetY: Int = 125;
    public static var _bezierOffset: Int = 30;
    public static var _bezierSteps: Int = 20;

    public var curLevel: pr.Level;
    public var container: h2d.Layers;
    public var curSelect: { var column: Int; var row: Int; var special: Int; };
    public var baseSelect: { var column: Int; var row: Int; var special: Int; };
    public var lineContainer: h2d.Object;
    public var specialFrameContainer: h2d.Object;
    public var currentPathContainer: h2d.Object;
    public var dlcLock: h2d.Object;
    public var dlcLockIcon: HSprite;
    public var levels: Array<Array<LevelCard>>;
    public var levelObjects: Array<Array<h2d.Object>>;
    public var specialLevelObjects: Array<h2d.Object>;
    public var scale: Float;
    public var totalSize: { var height: Int; var width: Int; };

    public function new(curLevel: pr.Level) {
                var depth: Int;
        this.scale = 0.0;
        this.baseSelect = { column: 0, row: 0, special: -1 };
        this.curSelect = { column: 0, row: 0, special: -1 };
        this.curLevel = curLevel;
        this.totalSize = { width: 0, height: 0 };
        this.levels = new Array();
        for (level in {
        var filter = WorldMap.canLevelBeDisplayed;
        var levels: Array<Rows.LevelRow2> = ([] : Array<Rows.LevelRow2>);
        for (item in (cast (cast (Data.level.all)) : Array<Rows.LevelRow2>)) {
            if (filter(item)) {
                levels.push(item);
            }
        }
        levels;
        }) {
            depth = 0;
            try {
                depth = level.mapDepth;
            } catch (var20:Dynamic) {
                depth = level.worldDepth;
                tool.log.LogUtils.logWarning("No mapDepth for this level, probably because of a mod", cast { fileName: "src/ui/WorldMap.hx", lineNumber: 102, className: "ui.WorldMap", methodName: "new" });
            }
            if (depth >= this.levels.length) {
                this.levels.resize(depth + 1);
            }
            if (this.levels[depth] == null) {
                this.levels[depth] = new Array();
            }
            this.levels[depth].push(new LevelCard(level, Assets.levelLogos.getLevelLogo(level.id)));
        }
        this.levelObjects = new Array();
        this.specialLevelObjects = new Array();
        this.lineContainer = new h2d.Object(null);
        this.specialFrameContainer = new h2d.Object(null);
        this.currentPathContainer = new h2d.Object(null);
        this.dlcLock = new h2d.Object(null);
        var zzSmooth: Null<Bool> = null;
        var zzParent: h2d.Object = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "locked", 0);
        if (zzParent != null) {
            zzParent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.dlcLockIcon = hSprite;
        var dlcLockIconPivot: SpritePivot = this.dlcLockIcon.pivot;
        dlcLockIconPivot.centerFactorX = 0.5;
        dlcLockIconPivot.centerFactorY = 0.5;
        dlcLockIconPivot.usingFactor = true;
        dlcLockIconPivot.isUndefined = false;
        this.dlcLock.addChild(this.dlcLockIcon);
    }

    public static function canLevelBeDisplayed(level: Rows.LevelRow2): Bool {
        var hasFlag: Bool;
        if (level.group == 0) {
            var levelData: Rows.LevelRow2 = Data.level.byId.get(level.id);
            var n: Null<Int> = 2;
            var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelData.flagsProps;
            var zzShiftGen: Null<Int> = null;
            var zzShiftLoot: Null<Int> = null;
            var zzShiftGameplay: Null<Int> = null;
            var zzShiftVisual: Null<Int> = null;
            if (zzShiftGen != null) {
                hasFlag = flagsProps.genFlags & 1 << cast(zzShiftGen, Int) != 0;
            } else {
                if (zzShiftLoot != null) {
                    hasFlag = flagsProps.lootFlags & 1 << cast(zzShiftLoot, Int) != 0;
                } else {
                    if (zzShiftGameplay != null) {
                        hasFlag = flagsProps.gameplayFlags & 1 << cast(zzShiftGameplay, Int) != 0;
                    } else {
                        if (n != null) {
                            hasFlag = flagsProps.metaFlags & 1 << cast(n, Int) != 0;
                        } else {
                            hasFlag = zzShiftVisual == null || flagsProps.visualFlags & 1 << cast(zzShiftVisual, Int) != 0;
                        }
                    }
                }
            }
        } else {
            return false;
        }
        return !hasFlag;
    }

    public function get_levelLinks(): Array<{ var from: String; var to: String; }> {
        return this.curLevel.game.user.userStats.biomesTransitions;
    }

    public function getCurrentPath(): Array<String> {
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId: haxe.ds.StringMap<Dynamic>;
        var list: Array<{ var id: String; var t: Float; }> = ([] : Array<{ var id: String; var t: Float; }>);
        for (item in this.curLevel.game.data.gameTimePerLevel) {
            dataLevel = Data.level;
            byId = dataLevel.byId;
            if ((cast dataLevel.byId.get(item.id) : Rows.LevelRow2).group == 0) {
                list.push(item);
            }
        }
        var completePath: Array<String> = ([] : Array<String>);
        for (item2 in list) {
            completePath.push(item2.id);
        }
        if (this.curLevel.map.infos.group == 0) {
            completePath.push(this.curLevel.map.id);
        }
        return completePath;
    }

    public function get_bannerWidth(): Int {
        return Std.int(LevelCard.CARD_MAX_WIDTH * this.scale);
    }

    public function get_bannerHeight(): Int {
        return Std.int(LevelCard.CARD_MAX_HEIGHT * this.scale);
    }

    public function get_columnGap(): Int {
        return Std.int(WorldMap._columnGap * this.scale);
    }

    public function get_baseX(): Int {
        return Std.int(WorldMap._baseX * this.scale);
    }

    public function get_rowGap(): Int {
        return Std.int(WorldMap._rowGap * this.scale);
    }

    public function get_colOffsetY(): Int {
        return Std.int(WorldMap._colOffsetY * this.scale);
    }

    public function get_bezierOffset(): Int {
        return Std.int(WorldMap._bezierOffset * this.scale);
    }

    public function get_bezierSteps(): Int {
        return Std.int(WorldMap._bezierSteps * this.scale);
    }

    public function getSelectionDLCIfLocked(): tool.DLCId {
        var selName: String = this.getSelectedLevelObject().name;
        for (levelCol in this.levels) {
            for (level in levelCol) {
                if (level.id == selName) {
                    var dlcId: String;
                    dlcId = level.level.dlc;
                    var flag: Bool;
                    if (dlcId != null) {
                        var enumFromCdbId: tool.DLCId;
                        enumFromCdbId = tool.DLC.getEnumFromCdbId(dlcId);
                        var installMaskCacheDirty: Bool;
                        installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
                        if (installMaskCacheDirty) {
                            var installMask: Int;
                            installMask = 0;
                            var n: Int;
                            n = 1;
                            for (allEnum in Type.allEnums(tool.DLCId)) {
                                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                                    installMask = installMask | n;
                                }
                                n = n << 1;
                            }
                            tool.DLC.installMask = installMask;
                            installMaskCacheDirty = false;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId) {
                            case RiseOfTheGiant:
                                installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
                        }
                        flag = !installMaskCacheDirty;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        return tool.DLC.getEnumFromCdbId(dlcId);
                    }
                    return null;
                }
            }
        }
        return null;
    }

    public function changeSelection(dir: Direction): Void {
        if (this.levelObjects.length == 0) {
            return;
        }
        var posPct: Float;
        if (this.curSelect.special != -1) {
            posPct = 1.0;
        } else {
            if (this.levelObjects[this.curSelect.column].length == 1) {
                posPct = 0.5;
            } else {
                posPct = this.curSelect.row / (this.levelObjects[this.curSelect.column].length - 1);
            }
        }
        if (dir != null) {
            switch (dir) {
                case Up:
                    if (this.curSelect.row > 0 && this.curSelect.special == -1) {
                        this.curSelect.row--;
                    }
                    this.curSelect.special = -1;
                case Down:
                    if (tool.BankTool.hasGeneratedBank() && this.curSelect.column == tool.BankTool.getBankDepth() && this.curSelect.row == this.levelObjects[this.curSelect.column].length - 1) {
                        this.curSelect.special = 0;
                    } else {
                        if (this.curSelect.row < this.levelObjects[this.curSelect.column].length - 1 && this.curSelect.special == -1) {
                            this.curSelect.row++;
                        }
                        this.curSelect.special = -1;
                    }
                case Left:
                    if (this.curSelect.column > 0) {
                        this.curSelect.column--;
                        this.curSelect.row = Math.floor(posPct * (this.levelObjects[this.curSelect.column].length - 1));
                        this.curSelect.special = -1;
                    }
                case Right:
                    if (this.curSelect.column < this.levelObjects.length - 1) {
                        this.curSelect.column++;
                        this.curSelect.row = Math.ceil(posPct * (this.levelObjects[this.curSelect.column].length - 1));
                        this.curSelect.special = -1;
                    }
            }
        }
        this.drawConnections();
        var dlcId: tool.DLCId = this.getSelectionDLCIfLocked();
        if (dlcId != null) {
            var dlcObject: h2d.Object = this.getSelectedLevelObject();
            var dlcLock2: h2d.Object = this.dlcLock;
            var x: Float = dlcObject.x + this.get_bannerWidth() * 0.5;
            dlcLock2.x = x;
            var dlcLock3: h2d.Object = this.dlcLock;
            var y: Float = dlcObject.y + this.get_bannerHeight() * 0.5;
            dlcLock3.y = y;
            this.dlcLock.set_visible(true);
        } else {
            this.dlcLock.set_visible(false);
        }
    }

    public function onValidate(): Void {
    }

    public function getObjectVpX(object: h2d.Object, curVpX: Float, containerWidth: Int): Int {
        if (object == null) {
            return Std.int(curVpX);
        }
        if (object.x < curVpX + this.get_columnGap() + this.get_baseX()) {
            return Std.int(object.x - this.get_columnGap() - this.get_baseX());
        }
        if (object.x > curVpX + containerWidth - this.get_columnGap() - this.get_baseX()) {
            return Std.int(object.x + this.get_bannerWidth() + this.get_columnGap() + this.get_baseX() - containerWidth);
        }
        return Std.int(curVpX);
    }

    public function getObjectVpY(object: h2d.Object, curVpY: Float, containerHeight: Int): Int {
        if (object == null) {
            return Std.int(curVpY);
        }
        if (object.y - this.get_rowGap() / 2.0 < curVpY - containerHeight / 2.0) {
            return Std.int(object.y + containerHeight / 2.0 - this.get_rowGap() / 2.0);
        }
        var value: Float = object.y + this.get_bannerHeight() + this.get_rowGap() / 2.0;
        if (curVpY + containerHeight / 2.0 < value) {
            return Std.int(object.y + this.get_bannerHeight() - containerHeight / 2.0 + this.get_rowGap() / 2.0);
        }
        return Std.int(curVpY);
    }

    public function isLevelVisible(id: String): Bool {
        if (this.curLevel.map.id != id && this.getCurrentPath().indexOf(id, null) == -1 && this.curLevel.game.user.userStats.getReachedBiomeCount(id) <= 0) {
            return false;
        }
        var levelData: Rows.LevelRow2 = Data.level.byId.get(id);
        var n: Null<Int> = 2;
        var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelData.flagsProps;
        var zzShiftGen: Null<Int> = null;
        var zzShiftLoot: Null<Int> = null;
        var zzShiftGameplay: Null<Int> = null;
        var zzShiftVisual: Null<Int> = null;
        var hasFlag: Bool;
        if (zzShiftGen != null) {
            hasFlag = flagsProps.genFlags & 1 << cast(zzShiftGen, Int) != 0;
        } else {
            if (zzShiftLoot != null) {
                hasFlag = flagsProps.lootFlags & 1 << cast(zzShiftLoot, Int) != 0;
            } else {
                if (zzShiftGameplay != null) {
                    hasFlag = flagsProps.gameplayFlags & 1 << cast(zzShiftGameplay, Int) != 0;
                } else {
                    if (n != null) {
                        hasFlag = flagsProps.metaFlags & 1 << cast(n, Int) != 0;
                    } else {
                        hasFlag = zzShiftVisual == null || flagsProps.visualFlags & 1 << cast(zzShiftVisual, Int) != 0;
                    }
                }
            }
        }
        return !hasFlag;
    }

    public function drawLevel(level: LevelCard, x: Int, y: Int, visible: Bool): h2d.Object {
        var levelCard: h2d.Object = level.getLevelCardObject(this.get_bannerWidth(), this.get_bannerHeight(), this.scale, !visible, true);
        if (levelCard == null) {
            return new h2d.Object(null);
        }
        levelCard.x = x;
        var y2: Float = y - this.get_bannerHeight() * 0.5;
        levelCard.y = y2;
        levelCard.name = level.id;
        this.container.addChildAt(levelCard, 2);
        var showFlame: Bool = level.id == this.curLevel.map.id;
        var showBossIcon: Bool;
        if (visible) {
            var zzShiftGen: Null<Int> = null;
            var zzShiftLoot: Null<Int> = null;
            var zzShiftGameplay: Null<Int> = null;
            var zzShiftMeta: Null<Int> = 0;
            var zzShiftVisual: Null<Int> = null;
            var levelFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = level.level.flagsProps;
            showBossIcon = zzShiftGen != null ? levelFlagsProps.genFlags & 1 << cast(zzShiftGen, Int) != 0 : zzShiftLoot != null ? levelFlagsProps.lootFlags & 1 << cast(zzShiftLoot, Int) != 0 : zzShiftGameplay != null ? levelFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay, Int) != 0 : zzShiftMeta != null ? levelFlagsProps.metaFlags & 1 << cast(zzShiftMeta, Int) != 0 : zzShiftVisual == null || levelFlagsProps.visualFlags & 1 << cast(zzShiftVisual, Int) != 0;
        } else {
            showBossIcon = false;
        }
        if (showFlame) {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var zzSmooth1: Null<Bool> = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var beheadedFlame: HSprite = new HSprite(Assets.ui, "worldMapBeheaded", n);
            var zzParent1: h2d.Object = null;
            if (zzParent1 != null) {
                zzParent1.addChild(beheadedFlame);
            }
            var beheadedFlamePivot: SpritePivot = beheadedFlame.pivot;
            beheadedFlamePivot.centerFactorX = cast(centerFactorX, Float);
            beheadedFlamePivot.centerFactorY = cast(centerFactorY, Float);
            beheadedFlamePivot.usingFactor = true;
            beheadedFlamePivot.isUndefined = false;
            if (zzSmooth1 != null) {
                beheadedFlame.smooth = zzSmooth1;
            }
            var loop: AnimManager = beheadedFlame.get_anim().play("worldMapBeheaded", null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = 0.16;
            }
            var scaleX: Float = 4.0 * this.scale;
            beheadedFlame.scaleX = scaleX;
            beheadedFlame.scaleY = scaleX;
            beheadedFlame.name = "BeheadedFlame";
            var bannerWidth: Int = this.get_bannerWidth();
            beheadedFlame.x = bannerWidth * (showBossIcon ? 0.35 : 0.5);
            var y3: Float = this.get_bannerHeight() * 0.33;
            beheadedFlame.y = y3;
            levelCard.addChild(beheadedFlame);
        }
        if (showBossIcon) {
            var n2: Null<Int> = 0;
            var centerFactorX2: Null<Float> = 0.5;
            var centerFactorY2: Null<Float> = 0.5;
            var zzSmooth2: Null<Bool> = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            var bossIcon: HSprite = new HSprite(Assets.ui, "worldMapBoss", n2);
            var zzParent2: h2d.Object = null;
            if (zzParent2 != null) {
                zzParent2.addChild(bossIcon);
            }
            var bossIconPivot: SpritePivot = bossIcon.pivot;
            bossIconPivot.centerFactorX = cast(centerFactorX2, Float);
            bossIconPivot.centerFactorY = cast(centerFactorY2, Float);
            bossIconPivot.usingFactor = true;
            bossIconPivot.isUndefined = false;
            if (zzSmooth2 != null) {
                bossIcon.smooth = zzSmooth2;
            }
            var scaleX2: Float = 3.0 * this.scale;
            bossIcon.scaleX = scaleX2;
            bossIcon.scaleY = scaleX2;
            var bannerWidth2: Int = this.get_bannerWidth();
            bossIcon.x = bannerWidth2 * (showFlame ? 0.6 : 0.5);
            var y4: Float = this.get_bannerHeight() * 0.33;
            bossIcon.y = y4;
            levelCard.addChild(bossIcon);
        }
        var tile: h2d.Tile;
        if (this.curLevel.game.data.isLevelIncentivized(level.id)) {
            var truelleData: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("ExplorationBonusIncentiveLevelRand");
            tile = Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
            this.addChildIcon(levelCard, tile);
        }
        if (this.curLevel.game.nextCursedLevels.indexOf(level.id, null) != -1) {
            var truelleData: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("CursedMobs");
            tile = Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
            this.addChildIcon(levelCard, tile);
        }
        return levelCard;
    }

    public function addChildIcon(levelCard: h2d.Object, tile: h2d.Tile): Void {
        tile.dx = -Std.int(0.5 * tile.width);
        tile.dy = -Std.int(0.5 * tile.height);
        var spr: h2d.Object = new h2d.Object(null);
        var bmp: h2d.Bitmap = new h2d.Bitmap(tile, spr);
        var scaleX: Float = 4.0 * this.scale;
        bmp.scaleX = scaleX;
        bmp.scaleY = scaleX;
        var x: Float = this.get_bannerWidth() * 0.5;
        bmp.x = x;
        var y: Float = this.get_bannerHeight() * 0.3;
        bmp.y = y;
        levelCard.addChild(bmp);
    }

    public function drawLine(x1: Float, y1: Float, x2: Float, y2: Float, container: h2d.Object, color: Int, alpha: Float): Void {
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        var zzParent: h2d.Object = null;
        if (zzParent != null) {
            zzParent.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth: Null<Bool> = null;
        if (zzSmooth != null) {
            line.smooth = zzSmooth;
        }
        line.x = x1;
        line.y = y1;
        var scaleX: Float = Math.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1));
        line.scaleX = scaleX;
        line.scaleY = 5.0;
        var rotation: Float = Math.atan2(y2 - y1, x2 - x1);
        line.rotation = rotation;
        var lineColor: h3d.Vector = line.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color2: Int = Std.int(cast(value, Float) * 255.0) << 24 | color;
        lineColor.x = (color2 >> 16 & 255) / 255.0;
        lineColor.y = (color2 >> 8 & 255) / 255.0;
        lineColor.z = (color2 & 255) / 255.0;
        lineColor.w = (color2 >>> 24) / 255.0;
        line.alpha = alpha;
        container.addChild(line);
    }

    public function drawConnection(from: h2d.Object, to: h2d.Object, container: h2d.Object, color: Int, alpha: Float): Void {
        var x1: Float = from.x + this.get_bannerWidth();
        var y1: Float = from.y + this.get_bannerHeight() * 0.5;
        var x6: Float = to.x;
        var y6: Float = to.y + this.get_bannerHeight() * 0.5;
        if (Math.abs(y1 - y6) < this.get_rowGap() * 0.1) {
            this.drawLine(x1, y1, x6, y6, container, color, alpha);
        } else {
            var verticalSectionX: Float = x6 - (this.get_columnGap() - this.get_bannerWidth()) * 0.5;
            var x3: Float = verticalSectionX;
            var x4: Float = verticalSectionX;
            x4 = verticalSectionX;
            var x2: Float = verticalSectionX - this.get_bezierOffset();
            var y3: Float = y1 + this.get_bezierOffset() * (y1 < y6 ? 1 : -1);
            var y4: Float = y6 + this.get_bezierOffset() * (y1 < y6 ? -1 : 1);
            var y5: Float = y4;
            var x5: Float = verticalSectionX + this.get_bezierOffset();
            this.drawLine(x1, y1, x2, y1, container, color, alpha);
            this.drawBezier(x2, y1, verticalSectionX, y1, verticalSectionX, y3, container, color, alpha);
            this.drawLine(verticalSectionX, y3, verticalSectionX, y4, container, color, alpha);
            this.drawBezier(verticalSectionX, y4, verticalSectionX, y6, x5, y6, container, color, alpha);
            this.drawLine(x5, y6, x6, y6, container, color, alpha);
        }
    }

    public function bezier(t: Float, a: Float, b: Float, c: Float): Float {
        return (1.0 - t) * (1.0 - t) * a + 2.0 * (1.0 - t) * t * b + t * t * c;
    }

    public function drawBezier(x1: Float, y1: Float, x2: Float, y2: Float, x3: Float, y3: Float, container: h2d.Object, color: Int, alpha: Float): Void {
        var xp: Float = x1;
        var yp: Float = y1;
        var bezierSteps: Int = this.get_bezierSteps();
        for (t in 0...bezierSteps) {
            var xn: Float;
            xn = this.bezier(t / this.get_bezierSteps(), x1, x2, x3);
            var yn: Float;
            yn = this.bezier(t / this.get_bezierSteps(), y1, y2, y3);
            this.drawLine(xp, yp, xn, yn, container, color, alpha);
            xp = xn;
            yp = yn;
        }
        this.drawLine(xp, yp, x3, y3, container, color, alpha);
    }

    public function drawBankCard(size: { var height: Int; var width: Int; }): { var height: Int; var width: Int; } {
        var bankId: String = "Bank";
        var bankCard: h2d.Object = this.container.getObjectByName(bankId);
        if (tool.BankTool.hasGeneratedBank() && bankCard != null) {
            bankCard.set_visible(true);
            var bankDepth: Int = tool.BankTool.getBankDepth();
            if (bankDepth >= this.levelObjects.length) {
                tool.log.LogUtils.logWarning("Should not generate bank at depth " + bankDepth + " : no other level discovered at that depth", cast { fileName: "src/ui/WorldMap.hx", lineNumber: 439, className: "ui.WorldMap", methodName: "drawBankCard" });
                return size;
            }
            var lastBankColumnY: Float = 0.0;
            for (levelObject in this.levelObjects[bankDepth]) {
                if (lastBankColumnY < levelObject.y) {
                    lastBankColumnY = levelObject.y;
                }
            }
            var x: Int = this.get_baseX() + this.get_columnGap() * bankDepth;
            bankCard.x = x;
            var y: Float = lastBankColumnY + this.get_rowGap();
            bankCard.y = y;
            var bankCardY: Float = bankCard.y;
            var value: Float = (size.height - this.get_rowGap()) / 2.0;
            if (value < bankCardY) {
                size.height += this.get_rowGap();
            }
            return size;
        }
        if (bankCard != null) {
            bankCard.set_visible(false);
        }
        return size;
    }

    public function drawBankConnections(curLevelName: String): Void {
        var bankId: String = "Bank";
        var bank: h2d.Object = this.container.getObjectByName(bankId);
        if (!tool.BankTool.hasGeneratedBank() || bank == null) {
            return;
        }
        var bankIsCurrent: Bool = curLevelName == bankId;
        for (levelId in tool.BankTool.getTransitionsFromBank()) {
            if (this.isLevelVisible(levelId) && (bankIsCurrent || curLevelName == levelId)) {
                var to: h2d.Object;
                to = this.container.getObjectByName(levelId);
                this.drawConnection(bank, to, this.lineContainer, 5419220, 1.0);
                var n: Null<Int>;
                n = 0;
                var centerFactorX: Null<Float>;
                centerFactorX = 0.5;
                var centerFactorY: Null<Float>;
                centerFactorY = 0.5;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                var frame: HSprite;
                frame = new HSprite(Assets.ui, "worldMapFrameHighlight", n);
                var zzParent: h2d.Object = null;
                if (zzParent != null) {
                    zzParent.addChild(frame);
                }
                var framePivot: SpritePivot;
                framePivot = frame.pivot;
                framePivot.centerFactorX = cast(centerFactorX, Float);
                framePivot.centerFactorY = cast(centerFactorY, Float);
                framePivot.usingFactor = true;
                framePivot.isUndefined = false;
                var zzSmooth: Null<Bool> = null;
                if (zzSmooth != null) {
                    frame.smooth = zzSmooth;
                }
                if (bankIsCurrent) {
                    var x: Float;
                    x = to.x + this.get_bannerWidth() * 0.5;
                    frame.x = x;
                    var y: Float;
                    y = to.y + this.get_bannerHeight() * 0.5;
                    frame.y = y;
                } else {
                    var x2: Float;
                    x2 = bank.x + this.get_bannerWidth() * 0.5;
                    frame.x = x2;
                    var y2: Float;
                    y2 = bank.y + this.get_bannerHeight() * 0.5;
                    frame.y = y2;
                }
                LevelCard.scaleFrame(frame, this.get_bannerWidth(), this.get_bannerHeight());
                this.specialFrameContainer.addChild(frame);
            }
        }
    }

    public function getSelectedLevelObject(): h2d.Object {
        if (this.levelObjects == null) {
            return null;
        }
        if (this.levelObjects[this.curSelect.column] == null) {
            return null;
        }
        if (tool.BankTool.hasGeneratedBank() && tool.BankTool.getBankDepth() == this.curSelect.column && this.curSelect.special != -1 && this.curSelect.special < this.specialLevelObjects.length) {
            return this.specialLevelObjects[this.curSelect.special];
        }
        return this.levelObjects[this.curSelect.column][this.curSelect.row];
    }

    public function linkExists(link: { var from: String; var to: String; }): Bool {
        var fromDat: Rows.LevelRow2 = Data.level.byId.get(link.from);
        for (transition in fromDat.nextLevels) {
            for (next in (cast transition : Data.Level_nextLevels).level.nextLevels) {
                if (link.to == next.level) {
                    return true;
                }
            }
        }
        return false;
    }

    public function drawConnections(): Void {
        this.lineContainer.removeChildren();
        this.specialFrameContainer.removeChildren();
        var curLevelObj: h2d.Object = this.getSelectedLevelObject();
        if (curLevelObj == null) {
            return;
        }
        var curLevelName: String = curLevelObj.name;
        for (link in this.get_levelLinks()) {
            var from: h2d.Object;
            var to: h2d.Object;
            if (!this.linkExists(link) || link.from != curLevelName && link.to != curLevelName || !this.isLevelVisible(link.from) || !this.isLevelVisible(link.to)) {
                continue;
            }
            from = this.container.getObjectByName(link.from);
            to = this.container.getObjectByName(link.to);
            this.drawConnection(from, to, this.lineContainer, 5419220, 1.0);
            var n: Null<Int>;
            n = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var frame: HSprite;
            frame = new HSprite(Assets.ui, "worldMapFrameHighlight", n);
            var zzParent5: h2d.Object = null;
            if (zzParent5 != null) {
                zzParent5.addChild(frame);
            }
            var framePivot: SpritePivot;
            framePivot = frame.pivot;
            framePivot.centerFactorX = cast(centerFactorX, Float);
            framePivot.centerFactorY = cast(centerFactorY, Float);
            framePivot.usingFactor = true;
            framePivot.isUndefined = false;
            var zzSmooth5: Null<Bool> = null;
            if (zzSmooth5 != null) {
                frame.smooth = zzSmooth5;
            }
            if (link.from == curLevelName) {
                var x: Float;
                x = to.x + this.get_bannerWidth() * 0.5;
                frame.x = x;
                var y: Float;
                y = to.y + this.get_bannerHeight() * 0.5;
                frame.y = y;
            } else {
                var x2: Float;
                x2 = from.x + this.get_bannerWidth() * 0.5;
                frame.x = x2;
                var y2: Float;
                y2 = from.y + this.get_bannerHeight() * 0.5;
                frame.y = y2;
            }
            LevelCard.scaleFrame(frame, this.get_bannerWidth(), this.get_bannerHeight());
            this.specialFrameContainer.addChild(frame);
        }
        this.drawSpecialConnections(curLevelName);
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var frame1: HSprite = new HSprite(Assets.ui, "worldMapFrameSelect", n2);
        var zzParent6: h2d.Object = null;
        if (zzParent6 != null) {
            zzParent6.addChild(frame1);
        }
        var frame1Pivot: SpritePivot = frame1.pivot;
        frame1Pivot.centerFactorX = cast(centerFactorX2, Float);
        frame1Pivot.centerFactorY = cast(centerFactorY2, Float);
        frame1Pivot.usingFactor = true;
        frame1Pivot.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            frame1.smooth = zzSmooth6;
        }
        var loop: AnimManager = frame1.get_anim().play("worldMapFrameSelect", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = 0.05;
        }
        frame1.name = "SelectionFrame";
        var level: h2d.Object = this.container.getObjectByName(curLevelName);
        var x3: Float = level.x + this.get_bannerWidth() * 0.5;
        frame1.x = x3;
        var y3: Float = level.y + this.get_bannerHeight() * 0.5;
        frame1.y = y3;
        LevelCard.scaleFrame(frame1, this.get_bannerWidth(), this.get_bannerHeight());
        this.specialFrameContainer.addChild(frame1);
    }

    public function drawSpecialConnections(curLevelName: String): Void {
        this.drawBankConnections(curLevelName);
    }

    public function drawCurrentPath(): Void {
        this.currentPathContainer.removeChildren();
        var currentPath: Array<String> = this.getCurrentPath();
        if (currentPath.length == 0) {
            return;
        }
        var from: h2d.Object = this.container.getObjectByName(currentPath[0]);
        var currentPathLength: Int = currentPath.length;
        for (i in 1...currentPathLength) {
            if (!this.isLevelVisible(currentPath[i])) {
                from = null;
            } else {
                var to: h2d.Object;
                to = this.container.getObjectByName(currentPath[i]);
                if (from != null && to != null) {
                    this.drawConnection(from, to, this.currentPathContainer, 16777215, 0.5);
                }
                from = to;
            }
        }
    }

    public function drawLevelCards(): { var height: Int; var width: Int; } {
        var colX: Int = this.get_baseX();
        var maxY: Int = 0;
        var specialLevelObjects: Array<h2d.Object> = cast this.specialLevelObjects;
        specialLevelObjects.splice(0, specialLevelObjects.length);
        for (levelCol in this.levels) {
            var objects: Array<h2d.Object>;
            objects = new Array();
            var nonSpecialLevelCount: Int;
            nonSpecialLevelCount = 0;
            var rowY: Int;
            rowY = 0;
            for (level in levelCol) {
                var visible: Bool;
                visible = this.isLevelVisible(level.id);
                var linkedToVisible: Bool;
                linkedToVisible = false;
                var flag: Bool;
                if (!visible) {
                    var n: Null<Int>;
                    n = 1;
                    var levelFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    levelFlagsProps = level.level.flagsProps;
                    var zzShiftGen1: Null<Int> = null;
                    var zzShiftLoot1: Null<Int> = null;
                    var zzShiftGameplay1: Null<Int> = null;
                    var zzShiftVisual1: Null<Int> = null;
                    var hasFlag: Bool;
                    if (zzShiftGen1 != null) {
                        hasFlag = levelFlagsProps.genFlags & 1 << cast(zzShiftGen1, Int) != 0;
                    } else {
                        if (zzShiftLoot1 != null) {
                            hasFlag = levelFlagsProps.lootFlags & 1 << cast(zzShiftLoot1, Int) != 0;
                        } else {
                            if (zzShiftGameplay1 != null) {
                                hasFlag = levelFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay1, Int) != 0;
                            } else {
                                if (n != null) {
                                    hasFlag = levelFlagsProps.metaFlags & 1 << cast(n, Int) != 0;
                                } else {
                                    hasFlag = zzShiftVisual1 == null || levelFlagsProps.visualFlags & 1 << cast(zzShiftVisual1, Int) != 0;
                                }
                            }
                        }
                    }
                    flag = !hasFlag;
                } else {
                    flag = false;
                }
                if (flag) {
                    var levels: Array<Rows.LevelRow2>;
                    levels = ([] : Array<Rows.LevelRow2>);
                    for (item in (cast (cast (Data.level.all)) : Array<Rows.LevelRow2>)) {
                        if (item.group == 0) {
                            levels.push(item);
                        }
                    }
                    for (other in levels) {
                        if (other.nextLevels == null) {
                            continue;
                        }
                        if (other.id != level.id) {
                            if (this.isLevelVisible(other.id)) {
                                for (transition in other.nextLevels) {
                                    if ((cast transition : Data.Level_nextLevels).level.nextLevels == null) {
                                        continue;
                                    }
                                    for (next in (cast transition : Data.Level_nextLevels).level.nextLevels) {
                                        if (next.level == level.id) {
                                            linkedToVisible = true;
                                            break;
                                        }
                                    }
                                }
                            }
                        } else {
                            for (transition in other.nextLevels) {
                                if ((cast transition : Data.Level_nextLevels).level.nextLevels == null) {
                                    continue;
                                }
                                for (next in (cast transition : Data.Level_nextLevels).level.nextLevels) {
                                    if (this.isLevelVisible(next.level)) {
                                        linkedToVisible = true;
                                        break;
                                    }
                                }
                            }
                        }
                    }
                    if (level.id == "Bank" && tool.BankTool.hasGeneratedBank()) {
                        linkedToVisible = true;
                    }
                }
                if (tool.DLC.levelIsPressHidden(level.level.id)) {
                    linkedToVisible = false;
                    visible = false;
                }
                if (!visible && !linkedToVisible) {
                    continue;
                }
                var levelCard: h2d.Object;
                levelCard = this.drawLevel(level, colX, rowY, visible);
                var n2: Null<Int>;
                n2 = 3;
                var levelFlagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                levelFlagsProps3 = level.level.flagsProps;
                var zzShiftGen2: Null<Int> = null;
                var zzShiftLoot2: Null<Int> = null;
                var zzShiftGameplay2: Null<Int> = null;
                var zzShiftVisual2: Null<Int> = null;
                var hasFlag: Bool;
                if (zzShiftGen2 != null) {
                    hasFlag = levelFlagsProps3.genFlags & 1 << cast(zzShiftGen2, Int) != 0;
                } else {
                    if (zzShiftLoot2 != null) {
                        hasFlag = levelFlagsProps3.lootFlags & 1 << cast(zzShiftLoot2, Int) != 0;
                    } else {
                        if (zzShiftGameplay2 != null) {
                            hasFlag = levelFlagsProps3.gameplayFlags & 1 << cast(zzShiftGameplay2, Int) != 0;
                        } else {
                            if (n2 != null) {
                                hasFlag = levelFlagsProps3.metaFlags & 1 << cast(n2, Int) != 0;
                            } else {
                                hasFlag = zzShiftVisual2 == null || levelFlagsProps3.visualFlags & 1 << cast(zzShiftVisual2, Int) != 0;
                            }
                        }
                    }
                }
                if (hasFlag) {
                    this.specialLevelObjects.push(levelCard);
                } else {
                    rowY += this.get_rowGap();
                    nonSpecialLevelCount++;
                    objects.push(levelCard);
                }
                if (level.id == this.curLevel.map.id) {
                    this.curSelect.column = this.levelObjects.length;
                    this.curSelect.row = objects.length - 1;
                    var n3: Null<Int>;
                    n3 = 3;
                    var levelFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    levelFlagsProps2 = level.level.flagsProps;
                    var zzShiftGen3: Null<Int> = null;
                    var zzShiftLoot3: Null<Int> = null;
                    var zzShiftGameplay3: Null<Int> = null;
                    var zzShiftVisual3: Null<Int> = null;
                    var hasFlag: Bool;
                    if (zzShiftGen3 != null) {
                        hasFlag = levelFlagsProps2.genFlags & 1 << cast(zzShiftGen3, Int) != 0;
                    } else {
                        if (zzShiftLoot3 != null) {
                            hasFlag = levelFlagsProps2.lootFlags & 1 << cast(zzShiftLoot3, Int) != 0;
                        } else {
                            if (zzShiftGameplay3 != null) {
                                hasFlag = levelFlagsProps2.gameplayFlags & 1 << cast(zzShiftGameplay3, Int) != 0;
                            } else {
                                if (n3 != null) {
                                    hasFlag = levelFlagsProps2.metaFlags & 1 << cast(n3, Int) != 0;
                                } else {
                                    hasFlag = zzShiftVisual3 == null || levelFlagsProps2.visualFlags & 1 << cast(zzShiftVisual3, Int) != 0;
                                }
                            }
                        }
                    }
                    if (hasFlag) {
                        this.curSelect.special = this.specialLevelObjects.length - 1;
                    }
                    this.baseSelect.column = this.curSelect.column;
                    this.baseSelect.row = this.curSelect.row;
                    this.baseSelect.special = this.curSelect.special;
                }
            }
            if (maxY < rowY) {
                maxY = rowY;
            }
            if (objects.length > 0) {
                for (object in objects) {
                    var offsetY: Int;
                    offsetY = Std.int(this.get_rowGap() * (nonSpecialLevelCount - 1) * 0.5);
                    if (object.name == "PrisonDepths") {
                        var y: Float;
                        y = -this.get_bannerHeight() * 0.5;
                        object.y = y;
                        offsetY = this.get_colOffsetY() * 2;
                    } else {
                        if (object.name == "PrisonCorrupt") {
                            var y2: Float;
                            y2 = 2 * this.get_rowGap() - this.get_bannerHeight() * 0.5;
                            object.y = y2;
                            offsetY = this.get_colOffsetY() * 2;
                        } else {
                            if (object.name == "Astrolab") {
                                var y3: Float;
                                y3 = -this.get_bannerHeight() * 0.5;
                                object.y = y3;
                                offsetY = this.get_colOffsetY();
                            }
                        }
                    }
                    object.y -= offsetY;
                }
                this.levelObjects.push(objects);
                colX += this.get_columnGap();
            }
        }
        var size: { var height: Int; var width: Int; } = { width: colX + this.get_bannerWidth() + this.get_baseX() - this.get_columnGap(), height: maxY + this.get_rowGap() };
        size = this.drawSpecialCards(size);
        return size;
    }

    public function drawSpecialCards(size: { var height: Int; var width: Int; }): { var height: Int; var width: Int; } {
        size = this.drawBankCard(size);
        return size;
    }

    public function draw(container: h2d.Layers, innerWidth: Int, force: Bool = false): { var height: Int; var width: Int; } {
        var newscale: Float = innerWidth / 2176.0;
        if (force || this.scale != newscale || this.container != container) {
            container.removeChildren();
            for (col in this.levelObjects) {
                col.splice(0, col.length);
            }
            var levelObjects = this.levelObjects;
            levelObjects.splice(0, levelObjects.length);
            this.container = container;
            this.scale = newscale;
            this.totalSize = this.drawLevelCards();
            container.addChildAt(this.currentPathContainer, 1);
            this.drawCurrentPath();
            container.addChildAt(this.lineContainer, 2);
            container.addChildAt(this.specialFrameContainer, 3);
            this.drawConnections();
            var dlcLockIcon: HSprite = this.dlcLockIcon;
            var scaleX: Float = this.scale * 4.0;
            dlcLockIcon.scaleX = scaleX;
            dlcLockIcon.scaleY = scaleX;
            container.addChildAt(this.dlcLock, 2);
            this.dlcLock.set_visible(false);
        }
        return this.totalSize;
    }
}
