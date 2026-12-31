// This file has been completely decompiled.
package ui;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;

class Bar extends h2d.Object {
    public var wrapperBar: h2d.Object;
    public var bg: h2d.ScaleGrid;
    public var primaryLeft: HSprite;
    public var primaryRight: HSprite;
    public var primary: HSprite;
    public var secondary: HSprite;
    public var secondaryLeft: HSprite;
    public var secondaryRight: HSprite;
    public var padX: Int;
    public var padY: Int;
    public var innerWid: Int;
    public var innerHei: Int;
    public var outerWid: Int;
    public var outerHei: Int;
    public var primaryPos: { var from: Float; var to: Float; };
    public var secondaryPos: { var from: Float; var to: Float; };
    public var text: Text;
    public var icon: HSprite;

    public function new(idPrimary: String = "cell", p: h2d.Object) {
        super(p);
        this.wrapperBar = new h2d.Object(this);
        this.bg = new h2d.ScaleGrid(Assets.ui.getTile("boxMain"), 3, 3, this.wrapperBar);
        var bgColor: h3d.Vector = this.bg.color;
        var shared255_0: Float = 255.0;
        var color: Int = Std.int(shared255_0) << 24 | 0;
        bgColor.x = (color >> 16 & 255) / shared255_0;
        bgColor.y = (color >> 8 & 255) / shared255_0;
        bgColor.z = (color & 255) / shared255_0;
        bgColor.w = (color >>> 24) / shared255_0;
        this.bg.alpha = 0.5;
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 1;
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, idPrimary + "StartEnd", n2);
        var zzParent0: h2d.Object = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.primaryLeft = hSprite;
        this.wrapperBar.addChild(this.primaryLeft);
        var n3: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 0;
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, idPrimary + "StartEnd", n3);
        var zzParent1: h2d.Object = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.primaryRight = hSprite2;
        this.wrapperBar.addChild(this.primaryRight);
        var hSprite3: HSprite = new HSprite(Assets.ui, idPrimary + "Full", 0);
        var zzParent2: h2d.Object = null;
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.primary = hSprite3;
        this.wrapperBar.addChild(this.primary);
        var n4: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 1;
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "lifeBossStartEnd", n4);
        var zzParent3: h2d.Object = null;
        if (zzParent3 != null) {
            zzParent3.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX3, Float);
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.secondaryLeft = hSprite4;
        this.wrapperBar.addChild(this.secondaryLeft);
        var n5: Null<Int> = 0;
        var centerFactorX4: Null<Float> = cast 0;
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "lifeBossStartEnd", n5);
        var zzParent4: h2d.Object = null;
        if (zzParent4 != null) {
            zzParent4.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX4, Float);
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite5.smooth = zzSmooth4;
        }
        this.secondaryRight = hSprite5;
        this.wrapperBar.addChild(this.secondaryRight);
        var hSprite6: HSprite = new HSprite(Assets.ui, "lifeFullBoss", 0);
        var zzParent5: h2d.Object = null;
        if (zzParent5 != null) {
            zzParent5.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = 0.0;
        pivot7.centerFactorY = 0.0;
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            hSprite6.smooth = zzSmooth5;
        }
        this.secondary = hSprite6;
        this.wrapperBar.addChild(this.secondary);
        this.text = new Text(this.wrapperBar, null, null);
        var n6: Null<Int> = 0;
        var centerFactorX5: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var hSprite7: HSprite = new HSprite(Assets.ui, "walterWhite", n6);
        super.addChild(hSprite7);
        var pivot8: SpritePivot = hSprite7.pivot;
        pivot8.centerFactorX = cast(centerFactorX5, Float);
        pivot8.centerFactorY = cast(centerFactorY, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            hSprite7.smooth = zzSmooth6;
        }
        this.icon = hSprite7;
        this.padX = Std.int(3.0 * this.bg.scaleX);
        this.padY = Std.int(3.0 * this.bg.scaleY);
        this.updatePrimary(0.0, 0.0);
        this.updateSecondary(0.0, 0.0);
        this.setInnerSize(200, 20);
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function setText(lstr: String): Void {
        this.text.set_text(lstr);
        this.text.onResize();
        var text3: Text = this.text;
        var padX2: Int = this.padX;
        var text2: Text = this.text;
        var value: Float = (this.innerWid - Std.int(text2.get_textWidth() * text2.scaleX)) * 0.5;
        var x: Float = padX2 + value;
        text3.x = x;
        var text4: Text = this.text;
        var padY2: Int = this.padY;
        var text5: Text = this.text;
        var value2: Float = (this.innerHei - Std.int(text5.get_textHeight() * text5.scaleY)) * 0.5;
        var y: Float = padY2 + value2;
        text4.y = y;
    }

    public function showLock(): Void {
        this.wrapperBar.set_visible(false);
        this.icon.set_visible(true);
        var icon2: HSprite = this.icon;
                icon2.set(null, "locked");
        var icon3: HSprite = this.icon;
        icon3.x = this.outerWid >> 1;
        var icon4: HSprite = this.icon;
        icon4.y = this.outerHei >> 1;
    }

    public function showUnlock(): Void {
        this.wrapperBar.set_visible(false);
        this.icon.set_visible(true);
        var icon2: HSprite = this.icon;
                icon2.set(null, "unlocked");
        var icon3: HSprite = this.icon;
        icon3.x = this.outerWid >> 1;
        var icon4: HSprite = this.icon;
        icon4.y = this.outerHei >> 1;
    }

    public function setInnerSize(width: Int, height: Int): Void { this.padX = Std.int(this.get_pixelScale() * 3.0); this.padY = Std.int(this.get_pixelScale() * 3.0); this.innerWid = width; this.innerHei = height; this.outerWid = width + this.padX * 2; this.outerHei = height + this.padY * 2; var bg2: h2d.ScaleGrid = this.bg; var pixelScale2: Float = this.get_pixelScale(); bg2.scaleX = pixelScale2; bg2.scaleY = pixelScale2; this.bg.set_width(Std.int(this.outerWid / this.get_pixelScale())); this.bg.set_height(Std.int(this.outerHei / this.get_pixelScale())); var primary2: HSprite = this.primary; primary2.x = this.padX + this.innerWid * this.primaryPos.from; primary2.y = this.padY; var primary4: HSprite = this.primary; primary4.scaleX = this.innerWid * (this.primaryPos.to - this.primaryPos.from); var primary5: HSprite = this.primary; var innerHei2: Int = this.innerHei; var primary3: HSprite = this.primary; var iPoint: h2d.col.IPoint; if (!primary3.destroyed && primary3.lib != null && primary3.groupName != null && primary3.frameData != null) { var frameData2: FrameData = primary3.frameData; primary3.rawTile.setPosition(frameData2.x, frameData2.y); primary3.rawTile.setSize(frameData2.wid, frameData2.hei); var realX2: Float = frameData2.realX; var realY2: Float = frameData2.realY; var realWid2: Float = frameData2.realWid; var realHei2: Float = frameData2.realHei; iPoint = new h2d.col.IPoint(); if (primary3.pivot.isUsingCoord()) { iPoint.x = -Std.int(primary3.pivot.coordX + realX2); iPoint.y = -Std.int(primary3.pivot.coordY + realY2); } else { if (primary3.pivot.isUsingFactor()) { iPoint.x = -Std.int(realWid2 * primary3.pivot.centerFactorX + realX2); iPoint.y = -Std.int(realHei2 * primary3.pivot.centerFactorY + realY2); } } } else { var rawTileWidth: Float = primary3.rawTile.width; var rawTileHeight: Float = primary3.rawTile.height; iPoint = new h2d.col.IPoint(); if (primary3.pivot.isUsingCoord()) { iPoint.x = -Std.int(primary3.pivot.coordX); iPoint.y = -Std.int(primary3.pivot.coordY); } else { if (primary3.pivot.isUsingFactor()) { iPoint.x = -Std.int(rawTileWidth * primary3.pivot.centerFactorX); iPoint.y = -Std.int(rawTileHeight * primary3.pivot.centerFactorY); } } } primary3.rawTile.dx = iPoint.x; primary3.rawTile.dy = iPoint.y; primary5.scaleY = innerHei2 / primary3.rawTile.height; var primaryLeft2: HSprite = this.primaryLeft; var pixelScale3: Float = this.get_pixelScale(); primaryLeft2.scaleX = pixelScale3; var primaryLeft3: HSprite = this.primaryLeft; var innerHei3: Int = this.innerHei; var primaryLeft4: HSprite = this.primaryLeft; var iPoint2: h2d.col.IPoint; if (!primaryLeft4.destroyed && primaryLeft4.lib != null && primaryLeft4.groupName != null && primaryLeft4.frameData != null) { var frameData3: FrameData = primaryLeft4.frameData; primaryLeft4.rawTile.setPosition(frameData3.x, frameData3.y); primaryLeft4.rawTile.setSize(frameData3.wid, frameData3.hei); var realX3: Float = frameData3.realX; var realY3: Float = frameData3.realY; var realWid3: Float = frameData3.realWid; var realHei3: Float = frameData3.realHei; iPoint2 = new h2d.col.IPoint(); if (primaryLeft4.pivot.isUsingCoord()) { iPoint2.x = -Std.int(primaryLeft4.pivot.coordX + realX3); iPoint2.y = -Std.int(primaryLeft4.pivot.coordY + realY3); } else { if (primaryLeft4.pivot.isUsingFactor()) { iPoint2.x = -Std.int(realWid3 * primaryLeft4.pivot.centerFactorX + realX3); iPoint2.y = -Std.int(realHei3 * primaryLeft4.pivot.centerFactorY + realY3); } } } else { var rawTileWidth2: Float = primaryLeft4.rawTile.width; var rawTileHeight2: Float = primaryLeft4.rawTile.height; iPoint2 = new h2d.col.IPoint(); if (primaryLeft4.pivot.isUsingCoord()) { iPoint2.x = -Std.int(primaryLeft4.pivot.coordX); iPoint2.y = -Std.int(primaryLeft4.pivot.coordY); } else { if (primaryLeft4.pivot.isUsingFactor()) { iPoint2.x = -Std.int(rawTileWidth2 * primaryLeft4.pivot.centerFactorX); iPoint2.y = -Std.int(rawTileHeight2 * primaryLeft4.pivot.centerFactorY); } } } primaryLeft4.rawTile.dx = iPoint2.x; primaryLeft4.rawTile.dy = iPoint2.y; primaryLeft3.scaleY = innerHei3 / primaryLeft4.rawTile.height; var primaryLeft5: HSprite = this.primaryLeft; primaryLeft5.x = this.primary.x; primaryLeft5.y = this.primary.y; var primaryRight2: HSprite = this.primaryRight; var pixelScale4: Float = this.get_pixelScale(); primaryRight2.scaleX = pixelScale4; var primaryRight3: HSprite = this.primaryRight; var innerHei4: Int = this.innerHei; var primaryLeft6: HSprite = this.primaryLeft; var iPoint3: h2d.col.IPoint; if (!primaryLeft6.destroyed && primaryLeft6.lib != null && primaryLeft6.groupName != null && primaryLeft6.frameData != null) { var frameData4: FrameData = primaryLeft6.frameData; primaryLeft6.rawTile.setPosition(frameData4.x, frameData4.y); primaryLeft6.rawTile.setSize(frameData4.wid, frameData4.hei); var realX4: Float = frameData4.realX; var realY4: Float = frameData4.realY; var realWid4: Float = frameData4.realWid; var realHei4: Float = frameData4.realHei; iPoint3 = new h2d.col.IPoint(); if (primaryLeft6.pivot.isUsingCoord()) { iPoint3.x = -Std.int(primaryLeft6.pivot.coordX + realX4); iPoint3.y = -Std.int(primaryLeft6.pivot.coordY + realY4); } else { if (primaryLeft6.pivot.isUsingFactor()) { iPoint3.x = -Std.int(realWid4 * primaryLeft6.pivot.centerFactorX + realX4); iPoint3.y = -Std.int(realHei4 * primaryLeft6.pivot.centerFactorY + realY4); } } } else { var rawTileWidth3: Float = primaryLeft6.rawTile.width; var rawTileHeight3: Float = primaryLeft6.rawTile.height; iPoint3 = new h2d.col.IPoint(); if (primaryLeft6.pivot.isUsingCoord()) { iPoint3.x = -Std.int(primaryLeft6.pivot.coordX); iPoint3.y = -Std.int(primaryLeft6.pivot.coordY); } else { if (primaryLeft6.pivot.isUsingFactor()) { iPoint3.x = -Std.int(rawTileWidth3 * primaryLeft6.pivot.centerFactorX); iPoint3.y = -Std.int(rawTileHeight3 * primaryLeft6.pivot.centerFactorY); } } } primaryLeft6.rawTile.dx = iPoint3.x; primaryLeft6.rawTile.dy = iPoint3.y; primaryRight3.scaleY = innerHei4 / primaryLeft6.rawTile.height; var primaryRight4: HSprite = this.primaryRight; primaryRight4.x = this.primary.x + this.primary.scaleX; primaryRight4.y = this.primary.y; var secondary2: HSprite = this.secondary; secondary2.x = this.padX + this.innerWid * this.secondaryPos.from; secondary2.y = this.padY; var secondary3: HSprite = this.secondary; secondary3.scaleX = this.innerWid * (this.secondaryPos.to - this.secondaryPos.from); var secondary4: HSprite = this.secondary; var innerHei5: Int = this.innerHei; var primary6: HSprite = this.primary; var iPoint4: h2d.col.IPoint; if (!primary6.destroyed && primary6.lib != null && primary6.groupName != null && primary6.frameData != null) { var frameData5: FrameData = primary6.frameData; primary6.rawTile.setPosition(frameData5.x, frameData5.y); primary6.rawTile.setSize(frameData5.wid, frameData5.hei); var realX5: Float = frameData5.realX; var realY5: Float = frameData5.realY; var realWid5: Float = frameData5.realWid; var realHei5: Float = frameData5.realHei; iPoint4 = new h2d.col.IPoint(); if (primary6.pivot.isUsingCoord()) { iPoint4.x = -Std.int(primary6.pivot.coordX + realX5); iPoint4.y = -Std.int(primary6.pivot.coordY + realY5); } else { if (primary6.pivot.isUsingFactor()) { iPoint4.x = -Std.int(realWid5 * primary6.pivot.centerFactorX + realX5); iPoint4.y = -Std.int(realHei5 * primary6.pivot.centerFactorY + realY5); } } } else { var rawTileWidth4: Float = primary6.rawTile.width; var rawTileHeight4: Float = primary6.rawTile.height; iPoint4 = new h2d.col.IPoint(); if (primary6.pivot.isUsingCoord()) { iPoint4.x = -Std.int(primary6.pivot.coordX); iPoint4.y = -Std.int(primary6.pivot.coordY); } else { if (primary6.pivot.isUsingFactor()) { iPoint4.x = -Std.int(rawTileWidth4 * primary6.pivot.centerFactorX); iPoint4.y = -Std.int(rawTileHeight4 * primary6.pivot.centerFactorY); } } } primary6.rawTile.dx = iPoint4.x; primary6.rawTile.dy = iPoint4.y; secondary4.scaleY = innerHei5 / primary6.rawTile.height; var secondaryLeft2: HSprite = this.secondaryLeft; var pixelScale5: Float = this.get_pixelScale(); secondaryLeft2.scaleX = pixelScale5; var secondaryLeft3: HSprite = this.secondaryLeft; var innerHei6: Int = this.innerHei; var secondaryLeft4: HSprite = this.secondaryLeft; var iPoint5: h2d.col.IPoint; if (!secondaryLeft4.destroyed && secondaryLeft4.lib != null && secondaryLeft4.groupName != null && secondaryLeft4.frameData != null) { var frameData6: FrameData = secondaryLeft4.frameData; secondaryLeft4.rawTile.setPosition(frameData6.x, frameData6.y); secondaryLeft4.rawTile.setSize(frameData6.wid, frameData6.hei); var realX6: Float = frameData6.realX; var realY6: Float = frameData6.realY; var realWid6: Float = frameData6.realWid; var realHei6: Float = frameData6.realHei; iPoint5 = new h2d.col.IPoint(); if (secondaryLeft4.pivot.isUsingCoord()) { iPoint5.x = -Std.int(secondaryLeft4.pivot.coordX + realX6); iPoint5.y = -Std.int(secondaryLeft4.pivot.coordY + realY6); } else { if (secondaryLeft4.pivot.isUsingFactor()) { iPoint5.x = -Std.int(realWid6 * secondaryLeft4.pivot.centerFactorX + realX6); iPoint5.y = -Std.int(realHei6 * secondaryLeft4.pivot.centerFactorY + realY6); } } } else { var rawTileWidth5: Float = secondaryLeft4.rawTile.width; var rawTileHeight5: Float = secondaryLeft4.rawTile.height; iPoint5 = new h2d.col.IPoint(); if (secondaryLeft4.pivot.isUsingCoord()) { iPoint5.x = -Std.int(secondaryLeft4.pivot.coordX); iPoint5.y = -Std.int(secondaryLeft4.pivot.coordY); } else { if (secondaryLeft4.pivot.isUsingFactor()) { iPoint5.x = -Std.int(rawTileWidth5 * secondaryLeft4.pivot.centerFactorX); iPoint5.y = -Std.int(rawTileHeight5 * secondaryLeft4.pivot.centerFactorY); } } } secondaryLeft4.rawTile.dx = iPoint5.x; secondaryLeft4.rawTile.dy = iPoint5.y; secondaryLeft3.scaleY = innerHei6 / secondaryLeft4.rawTile.height; var secondaryLeft5: HSprite = this.secondaryLeft; secondaryLeft5.x = this.secondary.x; secondaryLeft5.y = this.secondary.y; var secondaryRight2: HSprite = this.secondaryRight; var pixelScale6: Float = this.get_pixelScale(); secondaryRight2.scaleX = pixelScale6; var secondaryRight3: HSprite = this.secondaryRight; var innerHei7: Int = this.innerHei; var secondaryRight4: HSprite = this.secondaryRight; var iPoint6: h2d.col.IPoint; if (!secondaryRight4.destroyed && secondaryRight4.lib != null && secondaryRight4.groupName != null && secondaryRight4.frameData != null) { var frameData7: FrameData = secondaryRight4.frameData; secondaryRight4.rawTile.setPosition(frameData7.x, frameData7.y); secondaryRight4.rawTile.setSize(frameData7.wid, frameData7.hei); var realX7: Float = frameData7.realX; var realY7: Float = frameData7.realY; var realWid7: Float = frameData7.realWid; var realHei7: Float = frameData7.realHei; iPoint6 = new h2d.col.IPoint(); if (secondaryRight4.pivot.isUsingCoord()) { iPoint6.x = -Std.int(secondaryRight4.pivot.coordX + realX7); iPoint6.y = -Std.int(secondaryRight4.pivot.coordY + realY7); } else { if (secondaryRight4.pivot.isUsingFactor()) { iPoint6.x = -Std.int(realWid7 * secondaryRight4.pivot.centerFactorX + realX7); iPoint6.y = -Std.int(realHei7 * secondaryRight4.pivot.centerFactorY + realY7); } } } else { var rawTileWidth6: Float = secondaryRight4.rawTile.width; var rawTileHeight6: Float = secondaryRight4.rawTile.height; iPoint6 = new h2d.col.IPoint(); if (secondaryRight4.pivot.isUsingCoord()) { iPoint6.x = -Std.int(secondaryRight4.pivot.coordX); iPoint6.y = -Std.int(secondaryRight4.pivot.coordY); } else { if (secondaryRight4.pivot.isUsingFactor()) { iPoint6.x = -Std.int(rawTileWidth6 * secondaryRight4.pivot.centerFactorX); iPoint6.y = -Std.int(rawTileHeight6 * secondaryRight4.pivot.centerFactorY); } } } secondaryRight4.rawTile.dx = iPoint6.x; secondaryRight4.rawTile.dy = iPoint6.y; secondaryRight3.scaleY = innerHei7 / secondaryRight4.rawTile.height; var secondaryRight5: HSprite = this.secondaryRight; secondaryRight5.x = this.secondary.x + this.secondary.scaleX; secondaryRight5.y = this.secondary.y; this.text.onResize(); var text3: Text = this.text; var padX2: Int = this.padX; var text2: Text = this.text; var value: Float = (this.innerWid - Std.int(text2.get_textWidth() * text2.scaleX)) * 0.5; var x: Float = padX2 + value; text3.x = x; var text4: Text = this.text; var padY2: Int = this.padY; var text5: Text = this.text; var value2: Float = (this.innerHei - Std.int(text5.get_textHeight() * text5.scaleY)) * 0.5; var y: Float = padY2 + value2; text4.y = y; var icon2: HSprite = this.icon; var pixelScale7: Float = Main.ME.pixelScale; icon2.scaleX = pixelScale7; icon2.scaleY = pixelScale7; var icon3: HSprite = this.icon; icon3.x = this.outerWid >> 1; var icon4: HSprite = this.icon; icon4.y = this.outerHei >> 1; }

    public function updatePrimary(from: Float, to: Float): Void {
        this.icon.set_visible(false);
        this.wrapperBar.set_visible(true);
        this.primaryPos = { from: from, to: to };
        var primary2: HSprite = this.primary;
        primary2.x = this.padX + this.innerWid * from;
        var primary3: HSprite = this.primary;
        primary3.scaleX = this.innerWid * (to - from);
        this.primaryLeft.set_visible(from == 0.0 && from < to);
        this.primaryRight.set_visible(to == 1.0 && from < to);
    }

    public function updateSecondary(from: Float, to: Float): Void {
        this.icon.set_visible(false);
        this.wrapperBar.set_visible(true);
        this.secondaryPos = { from: from, to: to };
        var secondary2: HSprite = this.secondary;
        secondary2.x = this.padX + this.innerWid * from;
        var secondary3: HSprite = this.secondary;
        secondary3.scaleX = this.innerWid * (to - from);
        this.secondaryLeft.set_visible(from == 0.0 && from < to);
        this.secondaryRight.set_visible(to == 1.0 && from < to);
    }
}
