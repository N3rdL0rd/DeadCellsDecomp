// This file has been completely decompiled.
package ui;

import achievements.EAchievement;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.ExtractWhite;
import ui.Text;

class LevelCard {
    public static var CARD_MAX_WIDTH: Int = 320;
    public static var CARD_MAX_HEIGHT: Int = 180;

    public var level: Rows.LevelRow2;
    public var id: String;
    public var name: String;
    public var levelLogoBitmap: h2d.Bitmap;

    public function new(level_: Rows.LevelRow2, levelLogoTile: h2d.Tile) {
        this.level = level_;
        this.id = level_.id;
        this.name = level_.name;
        this.levelLogoBitmap = new h2d.Bitmap(levelLogoTile, null);
    }

    public static function scaleFrame(frame: HSprite, width: Int, height: Int): Void {
        frame.scaleX = width / 80.0;
        frame.scaleY = height / 45.0;
    }

    public function getFrame(width: Int, height: Int, locked: Bool): HSprite {
        var frameName: String;
        if (this.level.dlc != null) {
            frameName = "worldMapFrameDLC";
            if (this.level.dlc == "Purple") {
                frameName = frameName + "_purple";
            }
        } else {
            if (this.level.id == "Bank") {
                frameName = "worldMapFrameBank";
            } else {
                if (locked) {
                    frameName = "worldMapFrameHide";
                } else {
                    frameName = "worldMapFrameDefault";
                }
            }
        }
        var var11: Null<Int> = 0;
        var var13: Null<Float> = 0.5;
        var var14: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var zzParent0: h2d.Object = null;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var11 == null) {
            var11 = 0;
        }
        var frame: HSprite = new HSprite(Assets.ui, frameName, var11);
        if (zzParent0 != null) {
            zzParent0.addChild(frame);
        }
        var framePivot: SpritePivot = frame.pivot;
        framePivot.centerFactorX = cast(var13, Float);
        framePivot.centerFactorY = cast(var14, Float);
        framePivot.usingFactor = true;
        framePivot.isUndefined = false;
        if (zzSmooth0 != null) {
            frame.smooth = zzSmooth0;
        }
        frame.x = width * 0.5;
        frame.y = height * 0.5;
        var levelDlc: String = this.level.dlc;
        if (levelDlc != null) {
            switch (levelDlc) {
                case "FatalFalls":
                    frame.setFrame(2);
                case "RiseOfTheGiant":
                case "TheBadSeed":
                    frame.setFrame(1);
                case "TheQueenAndTheSea":
                    frame.setFrame(3);
            }
        }
        LevelCard.scaleFrame(frame, width, height);
        return frame;
    }

    public function getLevelCardObject(width: Int, height: Int, scale: Float, locked: Bool, showTitle: Bool): h2d.Object {
        inline function setX(o: Text, v: Float): Void {
            o.x = v;
        }
        inline function setY(o: Text, v: Float): Void {
            o.y = v;
        }
        var levelCard: h2d.Object = new h2d.Object(null);
        var var9: Int = LevelCard.CARD_MAX_WIDTH;
        var var11: Int = LevelCard.CARD_MAX_HEIGHT;
        this.levelLogoBitmap.tile.setSize(((width < var9 ? width : var9)), (height < var11 ? height : var11));
        levelCard.addChild(this.levelLogoBitmap);
        if (locked) {
            var zzSmooth1: Null<Bool> = null;
            var zzParent1: h2d.Object = null;
            var bg: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            if (zzParent1 != null) {
                zzParent1.addChild(bg);
            }
            var bgPivot: SpritePivot = bg.pivot;
            bgPivot.centerFactorX = 0.0;
            bgPivot.centerFactorY = 0.0;
            bgPivot.usingFactor = true;
            bgPivot.isUndefined = false;
            if (zzSmooth1 != null) {
                bg.smooth = zzSmooth1;
            }
            var bgPivot2: SpritePivot = bg.pivot;
            bgPivot2.centerFactorX = 0.5;
            bgPivot2.centerFactorY = 0.5;
            bgPivot2.usingFactor = true;
            bgPivot2.isUndefined = false;
            var bgColor: h3d.Vector = bg.color;
            var var30: Null<Float> = 1.0;
            if (var30 == null) {
                var30 = 1.0;
            }
            var var15: Int = Std.int(cast(var30, Float) * 255.0) << 24 | 0;
            bgColor.x = (var15 >> 16 & 255) / 255.0;
            bgColor.y = (var15 >> 8 & 255) / 255.0;
            bgColor.z = (var15 & 255) / 255.0;
            bgColor.w = (var15 >>> 24) / 255.0;
            bg.alpha = 0.5;
            bg.scaleX = width;
            bg.scaleY = height;
            levelCard.addChild(bg);
            var logo: h2d.Bitmap = this.getLevelLogo();
            if (logo != null) {
                var var95: Float;
                var95 = 2.0 * scale;
                logo.scaleX = var95;
                logo.scaleY = var95;
                logo.x = width * 0.5;
                logo.y = height * 0.5;
                levelCard.addChild(logo);
            }
        }
        var frame: HSprite = this.getFrame(width, height, locked);
        if (locked) {
            var m: h3d.Matrix = new h3d.Matrix();
            m.identity();
            m.colorSaturate(-1.0);
            var lockedFilter: h2d.filter.ColorMatrix = new h2d.filter.ColorMatrix(m);
            m = new h3d.Matrix();
            m.identity();
            m.colorSaturate(-1.0);
            m.colorContrast(0.5);
            m._41 += 0.03137254901960784;
            m._42 += 0.1411764705882353;
            m._43 += 0.38823529411764707;
            var logoFilter: h2d.filter.ColorMatrix = new h2d.filter.ColorMatrix(m);
            frame.set_filter(lockedFilter);
            this.levelLogoBitmap.set_filter(logoFilter);
        } else {
            if (showTitle) {
                var var39: Null<Int>;
                var39 = 0;
                var var121: Null<Float>;
                var121 = 0.5;
                var var123: Null<Float>;
                var123 = 0.5;
                if (var123 == null) {
                    var123 = 0.0;
                }
                if (var121 == null) {
                    var121 = 0.0;
                }
                if (var39 == null) {
                    var39 = 0;
                }
                var nameBg: HSprite;
                var zzSmooth2: Null<Bool> = null;
                nameBg = new HSprite(Assets.ui, "worldMapFrameRamp", var39);
                var zzParent2: h2d.Object = null;
                if (zzParent2 != null) {
                    zzParent2.addChild(nameBg);
                }
                var nameBgPivot: SpritePivot;
                nameBgPivot = nameBg.pivot;
                nameBgPivot.centerFactorX = cast(var121, Float);
                nameBgPivot.centerFactorY = cast(var123, Float);
                nameBgPivot.usingFactor = true;
                nameBgPivot.isUndefined = false;
                if (zzSmooth2 != null) {
                    nameBg.smooth = zzSmooth2;
                }
                LevelCard.scaleFrame(nameBg, width, height);
                nameBg.x = width * 0.5;
                nameBg.y = height * 0.5;
                levelCard.addChild(nameBg);
                var levelName: Text;
                levelName = Assets.makeText(Lang.t.get(this.name, null), null, null, null);
                levelName.set_textAlign(h2d.Text.Align.MultilineCenter);
                levelName.maxWidthWanted = width * 0.7;
                levelName.onResize();
                if (Std.int(levelName.get_textWidth() * levelName.scaleX) > width * 0.9) {
                    var var171: Float;
                    var171 = levelName.scaleX * (width * 0.9 / Std.int((levelName.get_textWidth() * levelName.scaleX)));
                    levelName.scaleX = var171;
                    levelName.scaleY = var171;
                }
                setX(levelName, width * 0.5 - Std.int((levelName.get_textWidth() * levelName.scaleX)) * 0.5);
                setY(levelName, height * 0.75 - Std.int((levelName.get_textHeight() * levelName.scaleY)) * 0.5);
                levelCard.addChild(levelName);
            }
        }
        levelCard.addChild(frame);
        return levelCard;
    }

    public function getLevelLogo(): h2d.Bitmap {
        var achievement_id: EAchievement = Achievements.getAchievementIDfromLevelID(this.id);
        if (achievement_id == null) {
            return null;
        }
        var tile: h2d.Tile = Assets.achievements.getTile(Std.string(achievement_id));
        tile.dx = -Std.int(0.5 * tile.width);
        tile.dy = -Std.int(0.5 * tile.height);
        var bmp: h2d.Bitmap = new h2d.Bitmap(tile, null);
        bmp.set_filter(new h2d.filter.Shader(new ExtractWhite(), "texture"));
        return bmp;
    }
}
