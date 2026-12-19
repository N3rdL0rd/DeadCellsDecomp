// This file has been completely decompiled.
package ui;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;

class Bar extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var wrapperBar: h2d.Object<Dynamic>;
    public var bg: h2d.TileGroup.ScaleGrid;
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

    public function new(idPrimary: String = "cell", p: h2d.Object<Dynamic>) {
        super(p);
        this.wrapperBar = new h2d.Object<Dynamic>(this);
        this.bg = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxMain", 0, (null : libs.heaps.slib.TileFlipMode)), 3, 3, this.wrapperBar);
        var bgColor: h3d.Vector = this.bg.color;
        var var14: Int = Std.int(255.0) << 24 | 0;
        bgColor.x = (var14 >> 16 & 255) / 255.0;
        bgColor.y = (var14 >> 8 & 255) / 255.0;
        bgColor.z = (var14 & 255) / 255.0;
        bgColor.w = (var14 >>> 24) / 255.0;
        this.bg.alpha = 0.5;
        var var20: Null<Int> = 0;
        var var21: Null<Float> = cast 1;
        if (var21 == null) {
            var21 = 0.0;
        }
        if (var20 == null) {
            var20 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, idPrimary + "StartEnd", var20, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var21, Float);
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.primaryLeft = hSprite;
        this.wrapperBar.addChild(this.primaryLeft);
        var var95: Null<Int> = 0;
        var var97: Null<Float> = cast 0;
        if (var97 == null) {
            var97 = 0.0;
        }
        if (var95 == null) {
            var95 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, idPrimary + "StartEnd", var95, null);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var97, Float);
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.primaryRight = hSprite2;
        this.wrapperBar.addChild(this.primaryRight);
        var hSprite3: HSprite = new HSprite(Assets.ui, idPrimary + "Full", 0, null);
        var zzParent2: h2d.Object<Dynamic> = null;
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
        var var125: Null<Int> = 0;
        var var127: Null<Float> = cast 1;
        if (var127 == null) {
            var127 = 0.0;
        }
        if (var125 == null) {
            var125 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "lifeBossStartEnd", var125, null);
        var zzParent3: h2d.Object<Dynamic> = null;
        if (zzParent3 != null) {
            zzParent3.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var127, Float);
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.secondaryLeft = hSprite4;
        this.wrapperBar.addChild(this.secondaryLeft);
        var var141: Null<Int> = 0;
        var var143: Null<Float> = cast 0;
        if (var143 == null) {
            var143 = 0.0;
        }
        if (var141 == null) {
            var141 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "lifeBossStartEnd", var141, null);
        var zzParent4: h2d.Object<Dynamic> = null;
        if (zzParent4 != null) {
            zzParent4.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var143, Float);
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite5.smooth = zzSmooth4;
        }
        this.secondaryRight = hSprite5;
        this.wrapperBar.addChild(this.secondaryRight);
        var hSprite6: HSprite = new HSprite(Assets.ui, "lifeFullBoss", 0, null);
        var zzParent5: h2d.Object<Dynamic> = null;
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
        var var171: Null<Int> = 0;
        var var173: Null<Float> = 0.5;
        var var61: Null<Float> = 0.5;
        if (var61 == null) {
            var61 = 0.0;
        }
        if (var173 == null) {
            var173 = 0.0;
        }
        if (var171 == null) {
            var171 = 0;
        }
        var hSprite7: HSprite = new HSprite(Assets.ui, "walterWhite", var171, null);
        super.addChild(hSprite7);
        var pivot8: SpritePivot = hSprite7.pivot;
        pivot8.centerFactorX = cast(var173, Float);
        pivot8.centerFactorY = cast(var61, Float);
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
        var var20: Float = (this.innerWid - Std.int(text2.get_textWidth() * text2.scaleX)) * 0.5;
        var var21: Float = padX2 + var20;
        text3.posChanged = true;
        text3.x = var21;
        var text4: Text = this.text;
        var padY2: Int = this.padY;
        var text5: Text = this.text;
        var var35: Float = (this.innerHei - Std.int(text5.get_textHeight() * text5.scaleY)) * 0.5;
        var var36: Float = padY2 + var35;
        text4.posChanged = true;
        text4.y = var36;
    }

    public function showLock(): Void {
        this.wrapperBar.set_visible(false);
        this.icon.set_visible(true);
        var icon2: HSprite = this.icon;
        var zzLib0: Dynamic = null;
        if (zzLib0 != null) {
            if (zzLib0.pages == null || zzLib0.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (icon2.allocated && icon2.lib != null) {
                icon2.lib.removeChild(icon2);
            }
            icon2.lib = zzLib0;
            if (icon2.allocated) {
                icon2.lib.addChild(icon2);
            }
            if (icon2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = icon2.pivot;
                pivot2.centerFactorX = icon2.lib.defaultCenterX;
                pivot2.centerFactorY = icon2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (icon2.groupName != "locked") {
            icon2.groupName = "locked";
        }
        if (!icon2.destroyed && icon2.lib != null && icon2.groupName != null) {
            var lib3: SpriteLib = icon2.lib;
            var groupName2: String = icon2.groupName;
            var var17: LibGroup;
            if (groupName2 == null) {
                var17 = lib3.currentGroup;
            } else {
                var17 = lib3.groups.get(groupName2);
            }
            icon2.group = var17;
            var lib2: SpriteLib = icon2.lib;
            var groupName3: String = icon2.groupName;
            var var56: LibGroup;
            if (groupName3 == null) {
                var56 = lib2.currentGroup;
            } else {
                var56 = lib2.groups.get(groupName3);
            }
            var var22: FrameData;
            if (var56 == null) {
                var22 = null;
            } else {
                var22 = var56.frames[0];
            }
            icon2.frameData = var22;
            if (icon2.frameData == null) {
                throw 'Unknown frame: ${icon2.groupName}(${0})';
            }
            if (icon2.rawTile == null) {
                icon2.rawTile = icon2.lib.pages[icon2.frameData.page].clone();
            } else {
                icon2.rawTile.setTexture(icon2.lib.pages[icon2.frameData.page].innerTex);
            }
            if (icon2.lastPage != icon2.frameData.page && icon2.onPageChange != null) {
                icon2.onPageChange();
            }
            icon2.lastPage = icon2.frameData.page;
            icon2.setFrame(0);
        } else {
            icon2.setEmptyTexture();
        }
        var icon3: HSprite = this.icon;
        icon3.posChanged = true;
        icon3.x = this.outerWid >> 1;
        var icon4: HSprite = this.icon;
        icon4.posChanged = true;
        icon4.y = this.outerHei >> 1;
    }

    public function showUnlock(): Void {
        this.wrapperBar.set_visible(false);
        this.icon.set_visible(true);
        var icon2: HSprite = this.icon;
        var zzLib1: Dynamic = null;
        if (zzLib1 != null) {
            if (zzLib1.pages == null || zzLib1.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (icon2.allocated && icon2.lib != null) {
                icon2.lib.removeChild(icon2);
            }
            icon2.lib = zzLib1;
            if (icon2.allocated) {
                icon2.lib.addChild(icon2);
            }
            if (icon2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = icon2.pivot;
                pivot2.centerFactorX = icon2.lib.defaultCenterX;
                pivot2.centerFactorY = icon2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (icon2.groupName != "unlocked") {
            icon2.groupName = "unlocked";
        }
        if (!icon2.destroyed && icon2.lib != null && icon2.groupName != null) {
            var lib3: SpriteLib = icon2.lib;
            var groupName2: String = icon2.groupName;
            var var17: LibGroup;
            if (groupName2 == null) {
                var17 = lib3.currentGroup;
            } else {
                var17 = lib3.groups.get(groupName2);
            }
            icon2.group = var17;
            var lib2: SpriteLib = icon2.lib;
            var groupName3: String = icon2.groupName;
            var var56: LibGroup;
            if (groupName3 == null) {
                var56 = lib2.currentGroup;
            } else {
                var56 = lib2.groups.get(groupName3);
            }
            var var22: FrameData;
            if (var56 == null) {
                var22 = null;
            } else {
                var22 = var56.frames[0];
            }
            icon2.frameData = var22;
            if (icon2.frameData == null) {
                throw 'Unknown frame: ${icon2.groupName}(${0})';
            }
            if (icon2.rawTile == null) {
                icon2.rawTile = icon2.lib.pages[icon2.frameData.page].clone();
            } else {
                icon2.rawTile.setTexture(icon2.lib.pages[icon2.frameData.page].innerTex);
            }
            if (icon2.lastPage != icon2.frameData.page && icon2.onPageChange != null) {
                icon2.onPageChange();
            }
            icon2.lastPage = icon2.frameData.page;
            icon2.setFrame(0);
        } else {
            icon2.setEmptyTexture();
        }
        var icon3: HSprite = this.icon;
        icon3.posChanged = true;
        icon3.x = this.outerWid >> 1;
        var icon4: HSprite = this.icon;
        icon4.posChanged = true;
        icon4.y = this.outerHei >> 1;
    }

    public function setInnerSize(width: Int, height: Int): Void {
        this.padX = Std.int(this.get_pixelScale() * 3.0);
        this.padY = Std.int(this.get_pixelScale() * 3.0);
        this.innerWid = width;
        this.innerHei = height;
        this.outerWid = width + this.padX * 2;
        this.outerHei = height + this.padY * 2;
        var bg2: h2d.TileGroup.ScaleGrid = this.bg;
        var pixelScale2: Float = this.get_pixelScale();
        bg2.posChanged = true;
        bg2.scaleX = pixelScale2;
        bg2.posChanged = true;
        bg2.scaleY = pixelScale2;
        this.bg.set_width(Std.int(this.outerWid / this.get_pixelScale()));
        this.bg.set_height(Std.int(this.outerHei / this.get_pixelScale()));
        var primary2: HSprite = this.primary;
        primary2.posChanged = true;
        primary2.x = this.padX + this.innerWid * this.primaryPos.from;
        primary2.posChanged = true;
        primary2.y = this.padY;
        var primary4: HSprite = this.primary;
        primary4.posChanged = true;
        primary4.scaleX = this.innerWid * (this.primaryPos.to - this.primaryPos.from);
        var primary5: HSprite = this.primary;
        var innerHei2: Int = this.innerHei;
        var primary3: HSprite = this.primary;
        var var26: h2d.col.IPoint;
        if (!primary3.destroyed && primary3.lib != null && primary3.groupName != null && primary3.frameData != null) {
            var frameData2: FrameData = primary3.frameData;
            primary3.rawTile.setPosition(frameData2.x, frameData2.y);
            primary3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var26 = new h2d.col.IPoint();
            if (!primary3.pivot.isUndefined && !primary3.pivot.usingFactor) {
                var26.x = -Std.int(primary3.pivot.coordX + realX2);
                var26.y = -Std.int(primary3.pivot.coordY + realY2);
            } else {
                if (!primary3.pivot.isUndefined && primary3.pivot.usingFactor) {
                    var26.x = -Std.int(realWid2 * primary3.pivot.centerFactorX + realX2);
                    var26.y = -Std.int(realHei2 * primary3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = primary3.rawTile.width;
            var rawTileHeight: Float = primary3.rawTile.height;
            var26 = new h2d.col.IPoint();
            if (!primary3.pivot.isUndefined && !primary3.pivot.usingFactor) {
                var26.x = -Std.int(primary3.pivot.coordX);
                var26.y = -Std.int(primary3.pivot.coordY);
            } else {
                if (!primary3.pivot.isUndefined && primary3.pivot.usingFactor) {
                    var26.x = -Std.int(rawTileWidth * primary3.pivot.centerFactorX);
                    var26.y = -Std.int(rawTileHeight * primary3.pivot.centerFactorY);
                }
            }
        }
        primary3.rawTile.dx = var26.x;
        primary3.rawTile.dy = var26.y;
        primary5.posChanged = true;
        primary5.scaleY = innerHei2 / primary3.rawTile.height;
        var primaryLeft2: HSprite = this.primaryLeft;
        var pixelScale3: Float = this.get_pixelScale();
        primaryLeft2.posChanged = true;
        primaryLeft2.scaleX = pixelScale3;
        var primaryLeft3: HSprite = this.primaryLeft;
        var innerHei3: Int = this.innerHei;
        var primaryLeft4: HSprite = this.primaryLeft;
        var var187: h2d.col.IPoint;
        if (!primaryLeft4.destroyed && primaryLeft4.lib != null && primaryLeft4.groupName != null && primaryLeft4.frameData != null) {
            var frameData3: FrameData = primaryLeft4.frameData;
            primaryLeft4.rawTile.setPosition(frameData3.x, frameData3.y);
            primaryLeft4.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var187 = new h2d.col.IPoint();
            if (!primaryLeft4.pivot.isUndefined && !primaryLeft4.pivot.usingFactor) {
                var187.x = -Std.int(primaryLeft4.pivot.coordX + realX3);
                var187.y = -Std.int(primaryLeft4.pivot.coordY + realY3);
            } else {
                if (!primaryLeft4.pivot.isUndefined && primaryLeft4.pivot.usingFactor) {
                    var187.x = -Std.int(realWid3 * primaryLeft4.pivot.centerFactorX + realX3);
                    var187.y = -Std.int(realHei3 * primaryLeft4.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = primaryLeft4.rawTile.width;
            var rawTileHeight2: Float = primaryLeft4.rawTile.height;
            var187 = new h2d.col.IPoint();
            if (!primaryLeft4.pivot.isUndefined && !primaryLeft4.pivot.usingFactor) {
                var187.x = -Std.int(primaryLeft4.pivot.coordX);
                var187.y = -Std.int(primaryLeft4.pivot.coordY);
            } else {
                if (!primaryLeft4.pivot.isUndefined && primaryLeft4.pivot.usingFactor) {
                    var187.x = -Std.int(rawTileWidth2 * primaryLeft4.pivot.centerFactorX);
                    var187.y = -Std.int(rawTileHeight2 * primaryLeft4.pivot.centerFactorY);
                }
            }
        }
        primaryLeft4.rawTile.dx = var187.x;
        primaryLeft4.rawTile.dy = var187.y;
        primaryLeft3.posChanged = true;
        primaryLeft3.scaleY = innerHei3 / primaryLeft4.rawTile.height;
        var primaryLeft5: HSprite = this.primaryLeft;
        primaryLeft5.posChanged = true;
        primaryLeft5.x = this.primary.x;
        primaryLeft5.posChanged = true;
        primaryLeft5.y = this.primary.y;
        var primaryRight2: HSprite = this.primaryRight;
        var pixelScale4: Float = this.get_pixelScale();
        primaryRight2.posChanged = true;
        primaryRight2.scaleX = pixelScale4;
        var primaryRight3: HSprite = this.primaryRight;
        var innerHei4: Int = this.innerHei;
        var primaryLeft6: HSprite = this.primaryLeft;
        var var291: h2d.col.IPoint;
        if (!primaryLeft6.destroyed && primaryLeft6.lib != null && primaryLeft6.groupName != null && primaryLeft6.frameData != null) {
            var frameData4: FrameData = primaryLeft6.frameData;
            primaryLeft6.rawTile.setPosition(frameData4.x, frameData4.y);
            primaryLeft6.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var291 = new h2d.col.IPoint();
            if (!primaryLeft6.pivot.isUndefined && !primaryLeft6.pivot.usingFactor) {
                var291.x = -Std.int(primaryLeft6.pivot.coordX + realX4);
                var291.y = -Std.int(primaryLeft6.pivot.coordY + realY4);
            } else {
                if (!primaryLeft6.pivot.isUndefined && primaryLeft6.pivot.usingFactor) {
                    var291.x = -Std.int(realWid4 * primaryLeft6.pivot.centerFactorX + realX4);
                    var291.y = -Std.int(realHei4 * primaryLeft6.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = primaryLeft6.rawTile.width;
            var rawTileHeight3: Float = primaryLeft6.rawTile.height;
            var291 = new h2d.col.IPoint();
            if (!primaryLeft6.pivot.isUndefined && !primaryLeft6.pivot.usingFactor) {
                var291.x = -Std.int(primaryLeft6.pivot.coordX);
                var291.y = -Std.int(primaryLeft6.pivot.coordY);
            } else {
                if (!primaryLeft6.pivot.isUndefined && primaryLeft6.pivot.usingFactor) {
                    var291.x = -Std.int(rawTileWidth3 * primaryLeft6.pivot.centerFactorX);
                    var291.y = -Std.int(rawTileHeight3 * primaryLeft6.pivot.centerFactorY);
                }
            }
        }
        primaryLeft6.rawTile.dx = var291.x;
        primaryLeft6.rawTile.dy = var291.y;
        primaryRight3.posChanged = true;
        primaryRight3.scaleY = innerHei4 / primaryLeft6.rawTile.height;
        var primaryRight4: HSprite = this.primaryRight;
        primaryRight4.posChanged = true;
        primaryRight4.x = this.primary.x + this.primary.scaleX;
        primaryRight4.posChanged = true;
        primaryRight4.y = this.primary.y;
        var secondary2: HSprite = this.secondary;
        secondary2.posChanged = true;
        secondary2.x = this.padX + this.innerWid * this.secondaryPos.from;
        secondary2.posChanged = true;
        secondary2.y = this.padY;
        var secondary3: HSprite = this.secondary;
        secondary3.posChanged = true;
        secondary3.scaleX = this.innerWid * (this.secondaryPos.to - this.secondaryPos.from);
        var secondary4: HSprite = this.secondary;
        var innerHei5: Int = this.innerHei;
        var primary6: HSprite = this.primary;
        var var419: h2d.col.IPoint;
        if (!primary6.destroyed && primary6.lib != null && primary6.groupName != null && primary6.frameData != null) {
            var frameData5: FrameData = primary6.frameData;
            primary6.rawTile.setPosition(frameData5.x, frameData5.y);
            primary6.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var419 = new h2d.col.IPoint();
            if (!primary6.pivot.isUndefined && !primary6.pivot.usingFactor) {
                var419.x = -Std.int(primary6.pivot.coordX + realX5);
                var419.y = -Std.int(primary6.pivot.coordY + realY5);
            } else {
                if (!primary6.pivot.isUndefined && primary6.pivot.usingFactor) {
                    var419.x = -Std.int(realWid5 * primary6.pivot.centerFactorX + realX5);
                    var419.y = -Std.int(realHei5 * primary6.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = primary6.rawTile.width;
            var rawTileHeight4: Float = primary6.rawTile.height;
            var419 = new h2d.col.IPoint();
            if (!primary6.pivot.isUndefined && !primary6.pivot.usingFactor) {
                var419.x = -Std.int(primary6.pivot.coordX);
                var419.y = -Std.int(primary6.pivot.coordY);
            } else {
                if (!primary6.pivot.isUndefined && primary6.pivot.usingFactor) {
                    var419.x = -Std.int(rawTileWidth4 * primary6.pivot.centerFactorX);
                    var419.y = -Std.int(rawTileHeight4 * primary6.pivot.centerFactorY);
                }
            }
        }
        primary6.rawTile.dx = var419.x;
        primary6.rawTile.dy = var419.y;
        secondary4.posChanged = true;
        secondary4.scaleY = innerHei5 / primary6.rawTile.height;
        var secondaryLeft2: HSprite = this.secondaryLeft;
        var pixelScale5: Float = this.get_pixelScale();
        secondaryLeft2.posChanged = true;
        secondaryLeft2.scaleX = pixelScale5;
        var secondaryLeft3: HSprite = this.secondaryLeft;
        var innerHei6: Int = this.innerHei;
        var secondaryLeft4: HSprite = this.secondaryLeft;
        var var517: h2d.col.IPoint;
        if (!secondaryLeft4.destroyed && secondaryLeft4.lib != null && secondaryLeft4.groupName != null && secondaryLeft4.frameData != null) {
            var frameData6: FrameData = secondaryLeft4.frameData;
            secondaryLeft4.rawTile.setPosition(frameData6.x, frameData6.y);
            secondaryLeft4.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            var517 = new h2d.col.IPoint();
            if (!secondaryLeft4.pivot.isUndefined && !secondaryLeft4.pivot.usingFactor) {
                var517.x = -Std.int(secondaryLeft4.pivot.coordX + realX6);
                var517.y = -Std.int(secondaryLeft4.pivot.coordY + realY6);
            } else {
                if (!secondaryLeft4.pivot.isUndefined && secondaryLeft4.pivot.usingFactor) {
                    var517.x = -Std.int(realWid6 * secondaryLeft4.pivot.centerFactorX + realX6);
                    var517.y = -Std.int(realHei6 * secondaryLeft4.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = secondaryLeft4.rawTile.width;
            var rawTileHeight5: Float = secondaryLeft4.rawTile.height;
            var517 = new h2d.col.IPoint();
            if (!secondaryLeft4.pivot.isUndefined && !secondaryLeft4.pivot.usingFactor) {
                var517.x = -Std.int(secondaryLeft4.pivot.coordX);
                var517.y = -Std.int(secondaryLeft4.pivot.coordY);
            } else {
                if (!secondaryLeft4.pivot.isUndefined && secondaryLeft4.pivot.usingFactor) {
                    var517.x = -Std.int(rawTileWidth5 * secondaryLeft4.pivot.centerFactorX);
                    var517.y = -Std.int(rawTileHeight5 * secondaryLeft4.pivot.centerFactorY);
                }
            }
        }
        secondaryLeft4.rawTile.dx = var517.x;
        secondaryLeft4.rawTile.dy = var517.y;
        secondaryLeft3.posChanged = true;
        secondaryLeft3.scaleY = innerHei6 / secondaryLeft4.rawTile.height;
        var secondaryLeft5: HSprite = this.secondaryLeft;
        secondaryLeft5.posChanged = true;
        secondaryLeft5.x = this.secondary.x;
        secondaryLeft5.posChanged = true;
        secondaryLeft5.y = this.secondary.y;
        var secondaryRight2: HSprite = this.secondaryRight;
        var pixelScale6: Float = this.get_pixelScale();
        secondaryRight2.posChanged = true;
        secondaryRight2.scaleX = pixelScale6;
        var secondaryRight3: HSprite = this.secondaryRight;
        var innerHei7: Int = this.innerHei;
        var secondaryRight4: HSprite = this.secondaryRight;
        var var622: h2d.col.IPoint;
        if (!secondaryRight4.destroyed && secondaryRight4.lib != null && secondaryRight4.groupName != null && secondaryRight4.frameData != null) {
            var frameData7: FrameData = secondaryRight4.frameData;
            secondaryRight4.rawTile.setPosition(frameData7.x, frameData7.y);
            secondaryRight4.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            var622 = new h2d.col.IPoint();
            if (!secondaryRight4.pivot.isUndefined && !secondaryRight4.pivot.usingFactor) {
                var622.x = -Std.int(secondaryRight4.pivot.coordX + realX7);
                var622.y = -Std.int(secondaryRight4.pivot.coordY + realY7);
            } else {
                if (!secondaryRight4.pivot.isUndefined && secondaryRight4.pivot.usingFactor) {
                    var622.x = -Std.int(realWid7 * secondaryRight4.pivot.centerFactorX + realX7);
                    var622.y = -Std.int(realHei7 * secondaryRight4.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = secondaryRight4.rawTile.width;
            var rawTileHeight6: Float = secondaryRight4.rawTile.height;
            var622 = new h2d.col.IPoint();
            if (!secondaryRight4.pivot.isUndefined && !secondaryRight4.pivot.usingFactor) {
                var622.x = -Std.int(secondaryRight4.pivot.coordX);
                var622.y = -Std.int(secondaryRight4.pivot.coordY);
            } else {
                if (!secondaryRight4.pivot.isUndefined && secondaryRight4.pivot.usingFactor) {
                    var622.x = -Std.int(rawTileWidth6 * secondaryRight4.pivot.centerFactorX);
                    var622.y = -Std.int(rawTileHeight6 * secondaryRight4.pivot.centerFactorY);
                }
            }
        }
        secondaryRight4.rawTile.dx = var622.x;
        secondaryRight4.rawTile.dy = var622.y;
        secondaryRight3.posChanged = true;
        secondaryRight3.scaleY = innerHei7 / secondaryRight4.rawTile.height;
        var secondaryRight5: HSprite = this.secondaryRight;
        secondaryRight5.posChanged = true;
        secondaryRight5.x = this.secondary.x + this.secondary.scaleX;
        secondaryRight5.posChanged = true;
        secondaryRight5.y = this.secondary.y;
        this.text.onResize();
        var text3: Text = this.text;
        var padX2: Int = this.padX;
        var text2: Text = this.text;
        var var716: Float = (this.innerWid - Std.int(text2.get_textWidth() * text2.scaleX)) * 0.5;
        var var717: Float = padX2 + var716;
        text3.posChanged = true;
        text3.x = var717;
        var text4: Text = this.text;
        var padY2: Int = this.padY;
        var text5: Text = this.text;
        var var732: Float = (this.innerHei - Std.int(text5.get_textHeight() * text5.scaleY)) * 0.5;
        var var733: Float = padY2 + var732;
        text4.posChanged = true;
        text4.y = var733;
        var icon2: HSprite = this.icon;
        var pixelScale7: Float = Main.ME.pixelScale;
        icon2.posChanged = true;
        icon2.scaleX = pixelScale7;
        icon2.posChanged = true;
        icon2.scaleY = pixelScale7;
        var icon3: HSprite = this.icon;
        icon3.posChanged = true;
        icon3.x = this.outerWid >> 1;
        var icon4: HSprite = this.icon;
        icon4.posChanged = true;
        icon4.y = this.outerHei >> 1;
    }

    public function updatePrimary(from: Float, to: Float): Void {
        this.icon.set_visible(false);
        this.wrapperBar.set_visible(true);
        this.primaryPos = { from: from, to: to };
        var primary2: HSprite = this.primary;
        primary2.posChanged = true;
        primary2.x = this.padX + this.innerWid * from;
        var primary3: HSprite = this.primary;
        primary3.posChanged = true;
        primary3.scaleX = this.innerWid * (to - from);
        this.primaryLeft.set_visible(from == 0.0 && from < to);
        this.primaryRight.set_visible(to == 1.0 && from < to);
    }

    public function updateSecondary(from: Float, to: Float): Void {
        this.icon.set_visible(false);
        this.wrapperBar.set_visible(true);
        this.secondaryPos = { from: from, to: to };
        var secondary2: HSprite = this.secondary;
        secondary2.posChanged = true;
        secondary2.x = this.padX + this.innerWid * from;
        var secondary3: HSprite = this.secondary;
        secondary3.posChanged = true;
        secondary3.scaleX = this.innerWid * (to - from);
        this.secondaryLeft.set_visible(from == 0.0 && from < to);
        this.secondaryRight.set_visible(to == 1.0 && from < to);
    }
}
