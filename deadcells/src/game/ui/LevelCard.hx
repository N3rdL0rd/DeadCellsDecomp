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

    public function new(level: Rows.LevelRow2, levelLogoTile: h2d.Tile) {
        this.level = level;
        this.id = level.id;
        this.name = level.name;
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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var zzParent: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var frame: HSprite = new HSprite(Assets.ui, frameName, n);
        if (zzParent != null) {
            zzParent.addChild(frame);
        }
        var framePivot: SpritePivot = frame.pivot;
        framePivot.centerFactorX = cast(centerFactorX, Float);
        framePivot.centerFactorY = cast(centerFactorY, Float);
        framePivot.usingFactor = true;
        framePivot.isUndefined = false;
        if (zzSmooth != null) {
            frame.smooth = zzSmooth;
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
        var cardMaxWidth: Int = LevelCard.CARD_MAX_WIDTH;
        var cardMaxHeight: Int = LevelCard.CARD_MAX_HEIGHT;
        this.levelLogoBitmap.tile.setSize(((width < cardMaxWidth ? width : cardMaxWidth)), (height < cardMaxHeight ? height : cardMaxHeight));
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
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            bgColor.x = (color >> 16 & 255) / 255.0;
            bgColor.y = (color >> 8 & 255) / 255.0;
            bgColor.z = (color & 255) / 255.0;
            bgColor.w = (color >>> 24) / 255.0;
            bg.alpha = 0.5;
            bg.scaleX = width;
            bg.scaleY = height;
            levelCard.addChild(bg);
            var logo: h2d.Bitmap = this.getLevelLogo();
            if (logo != null) {
                var scaleX: Float;
                scaleX = 2.0 * scale;
                logo.scaleX = scaleX;
                logo.scaleY = scaleX;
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
            var greyFilter: h2d.filter.ColorMatrix = new h2d.filter.ColorMatrix(m);
            m = new h3d.Matrix();
            m.identity();
            m.colorSaturate(-1.0);
            m.colorContrast(0.5);
            m._41 += 0.03137254901960784;
            m._42 += 0.1411764705882353;
            m._43 += 0.38823529411764707;
            var blueFilter: h2d.filter.ColorMatrix = new h2d.filter.ColorMatrix(m);
            frame.set_filter(greyFilter);
            this.levelLogoBitmap.set_filter(blueFilter);
        } else {
            if (showTitle) {
                var n2: Null<Int>;
                n2 = 0;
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
                if (n2 == null) {
                    n2 = 0;
                }
                var nameBg: HSprite;
                var zzSmooth2: Null<Bool> = null;
                nameBg = new HSprite(Assets.ui, "worldMapFrameRamp", n2);
                var zzParent2: h2d.Object = null;
                if (zzParent2 != null) {
                    zzParent2.addChild(nameBg);
                }
                var nameBgPivot: SpritePivot;
                nameBgPivot = nameBg.pivot;
                nameBgPivot.centerFactorX = cast(centerFactorX, Float);
                nameBgPivot.centerFactorY = cast(centerFactorY, Float);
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
                    var scaleX2: Float;
                    scaleX2 = levelName.scaleX * (width * 0.9 / Std.int((levelName.get_textWidth() * levelName.scaleX)));
                    levelName.scaleX = scaleX2;
                    levelName.scaleY = scaleX2;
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
