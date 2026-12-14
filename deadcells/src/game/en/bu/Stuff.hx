// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class Stuff extends en.Bullet {
    public static var __eclids: Array<Int> = [7617, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Stuff);

    public var rotationSpeed: Float;
    public var color: Int;
    public var ang: Float;
    public var stunTime: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int, stunTime: Float) {
        this.stunTime = 0.0;
        this.ang = 0.0;
        this.rotationSpeed = 0.0;
        super(from, atk, ang, spd, null);
        this.ang = ang;
        this.stunTime = stunTime;
        this.color = c;
        this.radius = 6.0;
        this.maxDist = 360.0;
        this.rotationSpeed = (0.1 + Math.random() * 0.01999999999999999) * (Std.random(2) * 2 - 1);
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var17: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var66: LibGroup;
        var var22: FrameData;
        var spr3: HSprite;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var136: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var141: LibGroup;
        var var144: FrameData;
        var spr4: HSprite;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var221: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var226: LibGroup;
        var var229: FrameData;
        var spr5: HSprite;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName8: String;
        var var306: LibGroup;
        var lib9: SpriteLib;
        var groupName9: String;
        var var311: LibGroup;
        var var314: FrameData;
        var spr6: HSprite;
        var pivot6: SpritePivot;
        var lib10: SpriteLib;
        var groupName10: String;
        var var391: LibGroup;
        var lib11: SpriteLib;
        var groupName11: String;
        var var396: LibGroup;
        var var399: FrameData;
        var spr7: HSprite;
        var pivot7: SpritePivot;
        var lib12: SpriteLib;
        var groupName12: String;
        var var476: LibGroup;
        var lib13: SpriteLib;
        var groupName13: String;
        var var481: LibGroup;
        var var484: FrameData;
        var spr8: HSprite;
        var pivot8: SpritePivot;
        var lib14: SpriteLib;
        var groupName14: String;
        var var561: LibGroup;
        var lib15: SpriteLib;
        var groupName15: String;
        var var566: LibGroup;
        var var569: FrameData;
        var spr9: HSprite;
        var pivot9: SpritePivot;
        var lib16: SpriteLib;
        var groupName16: String;
        var var646: LibGroup;
        var lib17: SpriteLib;
        var groupName17: String;
        var var651: LibGroup;
        var var654: FrameData;
        var spr10: HSprite;
        var pivot10: SpritePivot;
        var lib18: SpriteLib;
        var groupName18: String;
        var var731: LibGroup;
        var lib19: SpriteLib;
        var groupName19: String;
        var var736: LibGroup;
        var var739: FrameData;
        var spr11: HSprite;
        var pivot11: SpritePivot;
        var lib20: SpriteLib;
        var groupName20: String;
        var var816: LibGroup;
        var lib21: SpriteLib;
        var groupName21: String;
        var var821: LibGroup;
        var var824: FrameData;
        super.initGfx();
        var randP: Int = Std.random(3);
        if (Std.random(101) == 1) {
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (spr2.groupName != "thrown_items_gun") {
                spr2.groupName = "thrown_items_gun";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var17 = lib3.currentGroup;
                } else {
                    var17 = lib3.groups.get(groupName2);
                }
                spr2.group = var17;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var66 = lib2.currentGroup;
                } else {
                    var66 = lib2.groups.get(groupName3);
                }
                if (var66 == null) {
                    var22 = null;
                } else {
                    var22 = var66.frames[0];
                }
                spr2.frameData = var22;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}(${0})';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(0);
            } else {
                spr2.setEmptyTexture();
            }
        } else {
            var propsBiomeType: Int = this._level.map.infos.props.biomeType;
            switch (propsBiomeType) {
                case 1:
                    switch (randP) {
                        case 0:
                            spr7 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr7.allocated && spr7.lib != null) {
                                    spr7.lib.removeChild(spr7);
                                }
                                spr7.lib = null;
                                if (spr7.allocated) {
                                    spr7.lib.addChild(spr7);
                                }
                                if (spr7.pivot.isUndefined) {
                                    pivot7 = spr7.pivot;
                                    pivot7.centerFactorX = spr7.lib.defaultCenterX;
                                    pivot7.centerFactorY = spr7.lib.defaultCenterY;
                                    pivot7.usingFactor = true;
                                    pivot7.isUndefined = false;
                                }
                            }
                            if (spr7.groupName != "thrown_items_statue") {
                                spr7.groupName = "thrown_items_statue";
                            }
                            if (!spr7.destroyed && spr7.lib != null && spr7.groupName != null) {
                                lib12 = spr7.lib;
                                groupName12 = spr7.groupName;
                                if (groupName12 == null) {
                                    var476 = lib12.currentGroup;
                                } else {
                                    var476 = lib12.groups.get(groupName12);
                                }
                                spr7.group = var476;
                                lib13 = spr7.lib;
                                groupName13 = spr7.groupName;
                                if (groupName13 == null) {
                                    var481 = lib13.currentGroup;
                                } else {
                                    var481 = lib13.groups.get(groupName13);
                                }
                                if (var481 == null) {
                                    var484 = null;
                                } else {
                                    var484 = var481.frames[0];
                                }
                                spr7.frameData = var484;
                                if (spr7.frameData == null) {
                                    throw 'Unknown frame: ${spr7.groupName}(${0})';
                                }
                                if (spr7.rawTile == null) {
                                    spr7.rawTile = spr7.lib.pages[spr7.frameData.page].clone();
                                } else {
                                    spr7.rawTile.setTexture(spr7.lib.pages[spr7.frameData.page].innerTex);
                                }
                                if (spr7.lastPage != spr7.frameData.page && spr7.onPageChange != null) {
                                    spr7.onPageChange();
                                }
                                spr7.lastPage = spr7.frameData.page;
                                spr7.setFrame(0);
                            } else {
                                spr7.setEmptyTexture();
                            }
                        case 1:
                            spr8 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr8.allocated && spr8.lib != null) {
                                    spr8.lib.removeChild(spr8);
                                }
                                spr8.lib = null;
                                if (spr8.allocated) {
                                    spr8.lib.addChild(spr8);
                                }
                                if (spr8.pivot.isUndefined) {
                                    pivot8 = spr8.pivot;
                                    pivot8.centerFactorX = spr8.lib.defaultCenterX;
                                    pivot8.centerFactorY = spr8.lib.defaultCenterY;
                                    pivot8.usingFactor = true;
                                    pivot8.isUndefined = false;
                                }
                            }
                            if (spr8.groupName != "thrown_items_knife") {
                                spr8.groupName = "thrown_items_knife";
                            }
                            if (!spr8.destroyed && spr8.lib != null && spr8.groupName != null) {
                                lib14 = spr8.lib;
                                groupName14 = spr8.groupName;
                                if (groupName14 == null) {
                                    var561 = lib14.currentGroup;
                                } else {
                                    var561 = lib14.groups.get(groupName14);
                                }
                                spr8.group = var561;
                                lib15 = spr8.lib;
                                groupName15 = spr8.groupName;
                                if (groupName15 == null) {
                                    var566 = lib15.currentGroup;
                                } else {
                                    var566 = lib15.groups.get(groupName15);
                                }
                                if (var566 == null) {
                                    var569 = null;
                                } else {
                                    var569 = var566.frames[0];
                                }
                                spr8.frameData = var569;
                                if (spr8.frameData == null) {
                                    throw 'Unknown frame: ${spr8.groupName}(${0})';
                                }
                                if (spr8.rawTile == null) {
                                    spr8.rawTile = spr8.lib.pages[spr8.frameData.page].clone();
                                } else {
                                    spr8.rawTile.setTexture(spr8.lib.pages[spr8.frameData.page].innerTex);
                                }
                                if (spr8.lastPage != spr8.frameData.page && spr8.onPageChange != null) {
                                    spr8.onPageChange();
                                }
                                spr8.lastPage = spr8.frameData.page;
                                spr8.setFrame(0);
                            } else {
                                spr8.setEmptyTexture();
                            }
                        default:
                            spr6 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr6.allocated && spr6.lib != null) {
                                    spr6.lib.removeChild(spr6);
                                }
                                spr6.lib = null;
                                if (spr6.allocated) {
                                    spr6.lib.addChild(spr6);
                                }
                                if (spr6.pivot.isUndefined) {
                                    pivot6 = spr6.pivot;
                                    pivot6.centerFactorX = spr6.lib.defaultCenterX;
                                    pivot6.centerFactorY = spr6.lib.defaultCenterY;
                                    pivot6.usingFactor = true;
                                    pivot6.isUndefined = false;
                                }
                            }
                            if (spr6.groupName != "thrown_items_butcherknife") {
                                spr6.groupName = "thrown_items_butcherknife";
                            }
                            if (!spr6.destroyed && spr6.lib != null && spr6.groupName != null) {
                                lib10 = spr6.lib;
                                groupName10 = spr6.groupName;
                                if (groupName10 == null) {
                                    var391 = lib10.currentGroup;
                                } else {
                                    var391 = lib10.groups.get(groupName10);
                                }
                                spr6.group = var391;
                                lib11 = spr6.lib;
                                groupName11 = spr6.groupName;
                                if (groupName11 == null) {
                                    var396 = lib11.currentGroup;
                                } else {
                                    var396 = lib11.groups.get(groupName11);
                                }
                                if (var396 == null) {
                                    var399 = null;
                                } else {
                                    var399 = var396.frames[0];
                                }
                                spr6.frameData = var399;
                                if (spr6.frameData == null) {
                                    throw 'Unknown frame: ${spr6.groupName}(${0})';
                                }
                                if (spr6.rawTile == null) {
                                    spr6.rawTile = spr6.lib.pages[spr6.frameData.page].clone();
                                } else {
                                    spr6.rawTile.setTexture(spr6.lib.pages[spr6.frameData.page].innerTex);
                                }
                                if (spr6.lastPage != spr6.frameData.page && spr6.onPageChange != null) {
                                    spr6.onPageChange();
                                }
                                spr6.lastPage = spr6.frameData.page;
                                spr6.setFrame(0);
                            } else {
                                spr6.setEmptyTexture();
                            }
                    }
                case 2:
                    switch (randP) {
                        case 0:
                            spr10 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr10.allocated && spr10.lib != null) {
                                    spr10.lib.removeChild(spr10);
                                }
                                spr10.lib = null;
                                if (spr10.allocated) {
                                    spr10.lib.addChild(spr10);
                                }
                                if (spr10.pivot.isUndefined) {
                                    pivot10 = spr10.pivot;
                                    pivot10.centerFactorX = spr10.lib.defaultCenterX;
                                    pivot10.centerFactorY = spr10.lib.defaultCenterY;
                                    pivot10.usingFactor = true;
                                    pivot10.isUndefined = false;
                                }
                            }
                            if (spr10.groupName != "thrown_items_bottleRed") {
                                spr10.groupName = "thrown_items_bottleRed";
                            }
                            if (!spr10.destroyed && spr10.lib != null && spr10.groupName != null) {
                                lib18 = spr10.lib;
                                groupName18 = spr10.groupName;
                                if (groupName18 == null) {
                                    var731 = lib18.currentGroup;
                                } else {
                                    var731 = lib18.groups.get(groupName18);
                                }
                                spr10.group = var731;
                                lib19 = spr10.lib;
                                groupName19 = spr10.groupName;
                                if (groupName19 == null) {
                                    var736 = lib19.currentGroup;
                                } else {
                                    var736 = lib19.groups.get(groupName19);
                                }
                                if (var736 == null) {
                                    var739 = null;
                                } else {
                                    var739 = var736.frames[0];
                                }
                                spr10.frameData = var739;
                                if (spr10.frameData == null) {
                                    throw 'Unknown frame: ${spr10.groupName}(${0})';
                                }
                                if (spr10.rawTile == null) {
                                    spr10.rawTile = spr10.lib.pages[spr10.frameData.page].clone();
                                } else {
                                    spr10.rawTile.setTexture(spr10.lib.pages[spr10.frameData.page].innerTex);
                                }
                                if (spr10.lastPage != spr10.frameData.page && spr10.onPageChange != null) {
                                    spr10.onPageChange();
                                }
                                spr10.lastPage = spr10.frameData.page;
                                spr10.setFrame(0);
                            } else {
                                spr10.setEmptyTexture();
                            }
                        case 1:
                            spr11 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr11.allocated && spr11.lib != null) {
                                    spr11.lib.removeChild(spr11);
                                }
                                spr11.lib = null;
                                if (spr11.allocated) {
                                    spr11.lib.addChild(spr11);
                                }
                                if (spr11.pivot.isUndefined) {
                                    pivot11 = spr11.pivot;
                                    pivot11.centerFactorX = spr11.lib.defaultCenterX;
                                    pivot11.centerFactorY = spr11.lib.defaultCenterY;
                                    pivot11.usingFactor = true;
                                    pivot11.isUndefined = false;
                                }
                            }
                            if (spr11.groupName != "thrown_items_bottleGreen") {
                                spr11.groupName = "thrown_items_bottleGreen";
                            }
                            if (!spr11.destroyed && spr11.lib != null && spr11.groupName != null) {
                                lib20 = spr11.lib;
                                groupName20 = spr11.groupName;
                                if (groupName20 == null) {
                                    var816 = lib20.currentGroup;
                                } else {
                                    var816 = lib20.groups.get(groupName20);
                                }
                                spr11.group = var816;
                                lib21 = spr11.lib;
                                groupName21 = spr11.groupName;
                                if (groupName21 == null) {
                                    var821 = lib21.currentGroup;
                                } else {
                                    var821 = lib21.groups.get(groupName21);
                                }
                                if (var821 == null) {
                                    var824 = null;
                                } else {
                                    var824 = var821.frames[0];
                                }
                                spr11.frameData = var824;
                                if (spr11.frameData == null) {
                                    throw 'Unknown frame: ${spr11.groupName}(${0})';
                                }
                                if (spr11.rawTile == null) {
                                    spr11.rawTile = spr11.lib.pages[spr11.frameData.page].clone();
                                } else {
                                    spr11.rawTile.setTexture(spr11.lib.pages[spr11.frameData.page].innerTex);
                                }
                                if (spr11.lastPage != spr11.frameData.page && spr11.onPageChange != null) {
                                    spr11.onPageChange();
                                }
                                spr11.lastPage = spr11.frameData.page;
                                spr11.setFrame(0);
                            } else {
                                spr11.setEmptyTexture();
                            }
                        default:
                            spr9 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr9.allocated && spr9.lib != null) {
                                    spr9.lib.removeChild(spr9);
                                }
                                spr9.lib = null;
                                if (spr9.allocated) {
                                    spr9.lib.addChild(spr9);
                                }
                                if (spr9.pivot.isUndefined) {
                                    pivot9 = spr9.pivot;
                                    pivot9.centerFactorX = spr9.lib.defaultCenterX;
                                    pivot9.centerFactorY = spr9.lib.defaultCenterY;
                                    pivot9.usingFactor = true;
                                    pivot9.isUndefined = false;
                                }
                            }
                            if (spr9.groupName != "thrown_items_molotov") {
                                spr9.groupName = "thrown_items_molotov";
                            }
                            if (!spr9.destroyed && spr9.lib != null && spr9.groupName != null) {
                                lib16 = spr9.lib;
                                groupName16 = spr9.groupName;
                                if (groupName16 == null) {
                                    var646 = lib16.currentGroup;
                                } else {
                                    var646 = lib16.groups.get(groupName16);
                                }
                                spr9.group = var646;
                                lib17 = spr9.lib;
                                groupName17 = spr9.groupName;
                                if (groupName17 == null) {
                                    var651 = lib17.currentGroup;
                                } else {
                                    var651 = lib17.groups.get(groupName17);
                                }
                                if (var651 == null) {
                                    var654 = null;
                                } else {
                                    var654 = var651.frames[0];
                                }
                                spr9.frameData = var654;
                                if (spr9.frameData == null) {
                                    throw 'Unknown frame: ${spr9.groupName}(${0})';
                                }
                                if (spr9.rawTile == null) {
                                    spr9.rawTile = spr9.lib.pages[spr9.frameData.page].clone();
                                } else {
                                    spr9.rawTile.setTexture(spr9.lib.pages[spr9.frameData.page].innerTex);
                                }
                                if (spr9.lastPage != spr9.frameData.page && spr9.onPageChange != null) {
                                    spr9.onPageChange();
                                }
                                spr9.lastPage = spr9.frameData.page;
                                spr9.setFrame(0);
                            } else {
                                spr9.setEmptyTexture();
                            }
                    }
                default:
                    switch (randP) {
                        case 0:
                            spr4 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr4.allocated && spr4.lib != null) {
                                    spr4.lib.removeChild(spr4);
                                }
                                spr4.lib = null;
                                if (spr4.allocated) {
                                    spr4.lib.addChild(spr4);
                                }
                                if (spr4.pivot.isUndefined) {
                                    pivot4 = spr4.pivot;
                                    pivot4.centerFactorX = spr4.lib.defaultCenterX;
                                    pivot4.centerFactorY = spr4.lib.defaultCenterY;
                                    pivot4.usingFactor = true;
                                    pivot4.isUndefined = false;
                                }
                            }
                            if (spr4.groupName != "thrown_items_lamp") {
                                spr4.groupName = "thrown_items_lamp";
                            }
                            if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null) {
                                lib6 = spr4.lib;
                                groupName6 = spr4.groupName;
                                if (groupName6 == null) {
                                    var221 = lib6.currentGroup;
                                } else {
                                    var221 = lib6.groups.get(groupName6);
                                }
                                spr4.group = var221;
                                lib7 = spr4.lib;
                                groupName7 = spr4.groupName;
                                if (groupName7 == null) {
                                    var226 = lib7.currentGroup;
                                } else {
                                    var226 = lib7.groups.get(groupName7);
                                }
                                if (var226 == null) {
                                    var229 = null;
                                } else {
                                    var229 = var226.frames[0];
                                }
                                spr4.frameData = var229;
                                if (spr4.frameData == null) {
                                    throw 'Unknown frame: ${spr4.groupName}(${0})';
                                }
                                if (spr4.rawTile == null) {
                                    spr4.rawTile = spr4.lib.pages[spr4.frameData.page].clone();
                                } else {
                                    spr4.rawTile.setTexture(spr4.lib.pages[spr4.frameData.page].innerTex);
                                }
                                if (spr4.lastPage != spr4.frameData.page && spr4.onPageChange != null) {
                                    spr4.onPageChange();
                                }
                                spr4.lastPage = spr4.frameData.page;
                                spr4.setFrame(0);
                            } else {
                                spr4.setEmptyTexture();
                            }
                        case 1:
                            spr5 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr5.allocated && spr5.lib != null) {
                                    spr5.lib.removeChild(spr5);
                                }
                                spr5.lib = null;
                                if (spr5.allocated) {
                                    spr5.lib.addChild(spr5);
                                }
                                if (spr5.pivot.isUndefined) {
                                    pivot5 = spr5.pivot;
                                    pivot5.centerFactorX = spr5.lib.defaultCenterX;
                                    pivot5.centerFactorY = spr5.lib.defaultCenterY;
                                    pivot5.usingFactor = true;
                                    pivot5.isUndefined = false;
                                }
                            }
                            if (spr5.groupName != "thrown_items_vase") {
                                spr5.groupName = "thrown_items_vase";
                            }
                            if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null) {
                                lib8 = spr5.lib;
                                groupName8 = spr5.groupName;
                                if (groupName8 == null) {
                                    var306 = lib8.currentGroup;
                                } else {
                                    var306 = lib8.groups.get(groupName8);
                                }
                                spr5.group = var306;
                                lib9 = spr5.lib;
                                groupName9 = spr5.groupName;
                                if (groupName9 == null) {
                                    var311 = lib9.currentGroup;
                                } else {
                                    var311 = lib9.groups.get(groupName9);
                                }
                                if (var311 == null) {
                                    var314 = null;
                                } else {
                                    var314 = var311.frames[0];
                                }
                                spr5.frameData = var314;
                                if (spr5.frameData == null) {
                                    throw 'Unknown frame: ${spr5.groupName}(${0})';
                                }
                                if (spr5.rawTile == null) {
                                    spr5.rawTile = spr5.lib.pages[spr5.frameData.page].clone();
                                } else {
                                    spr5.rawTile.setTexture(spr5.lib.pages[spr5.frameData.page].innerTex);
                                }
                                if (spr5.lastPage != spr5.frameData.page && spr5.onPageChange != null) {
                                    spr5.onPageChange();
                                }
                                spr5.lastPage = spr5.frameData.page;
                                spr5.setFrame(0);
                            } else {
                                spr5.setEmptyTexture();
                            }
                        default:
                            spr3 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr3.allocated && spr3.lib != null) {
                                    spr3.lib.removeChild(spr3);
                                }
                                spr3.lib = null;
                                if (spr3.allocated) {
                                    spr3.lib.addChild(spr3);
                                }
                                if (spr3.pivot.isUndefined) {
                                    pivot3 = spr3.pivot;
                                    pivot3.centerFactorX = spr3.lib.defaultCenterX;
                                    pivot3.centerFactorY = spr3.lib.defaultCenterY;
                                    pivot3.usingFactor = true;
                                    pivot3.isUndefined = false;
                                }
                            }
                            if (spr3.groupName != "thrown_items_lacrymo") {
                                spr3.groupName = "thrown_items_lacrymo";
                            }
                            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null) {
                                lib4 = spr3.lib;
                                groupName4 = spr3.groupName;
                                if (groupName4 == null) {
                                    var136 = lib4.currentGroup;
                                } else {
                                    var136 = lib4.groups.get(groupName4);
                                }
                                spr3.group = var136;
                                lib5 = spr3.lib;
                                groupName5 = spr3.groupName;
                                if (groupName5 == null) {
                                    var141 = lib5.currentGroup;
                                } else {
                                    var141 = lib5.groups.get(groupName5);
                                }
                                if (var141 == null) {
                                    var144 = null;
                                } else {
                                    var144 = var141.frames[0];
                                }
                                spr3.frameData = var144;
                                if (spr3.frameData == null) {
                                    throw 'Unknown frame: ${spr3.groupName}(${0})';
                                }
                                if (spr3.rawTile == null) {
                                    spr3.rawTile = spr3.lib.pages[spr3.frameData.page].clone();
                                } else {
                                    spr3.rawTile.setTexture(spr3.lib.pages[spr3.frameData.page].innerTex);
                                }
                                if (spr3.lastPage != spr3.frameData.page && spr3.onPageChange != null) {
                                    spr3.onPageChange();
                                }
                                spr3.lastPage = spr3.frameData.page;
                                spr3.setFrame(0);
                            } else {
                                spr3.setEmptyTexture();
                            }
                    }
            }
        }
        var color2: Int = this.color;
        var var35: Null<Float> = cast 2;
        if (var35 == null) {
            var35 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color2, 1.2 * cast(var35, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public function generateOnionSkinBetween(e: Entity, ox: Float, tx: Float, onionDist: Float): Void {
        var var7: Float;
        var var9: Float;
        var var21: h2d.col.IPoint;
        var var100: Int;
        if (onionDist <= 0.0) {
            return;
        }
        var travDist: Float = 0.0;
        var oDir: Int = (ox - tx > 0.0 ? 1 : -1);
        while (travDist < Math.abs(ox - tx)) {
            var eSpr: HSprite = e.spr;
            if (!eSpr.destroyed && eSpr.lib != null && eSpr.groupName != null && eSpr.frameData != null) {
                var frameData2: FrameData = eSpr.frameData;
                eSpr.rawTile.setPosition(frameData2.x, frameData2.y);
                eSpr.rawTile.setSize(frameData2.wid, frameData2.hei);
                var7 = frameData2.realX;
                var9 = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                var21 = new h2d.col.IPoint();
                var pivot2: SpritePivot = eSpr.pivot;
                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                    var21.x = -Std.int(eSpr.pivot.coordX + var7);
                    var21.y = -Std.int(eSpr.pivot.coordY + var9);
                } else {
                    if (!eSpr.pivot.isUndefined && eSpr.pivot.usingFactor) {
                        var21.x = -Std.int(realWid2 * eSpr.pivot.centerFactorX + var7);
                        var21.y = -Std.int(realHei2 * eSpr.pivot.centerFactorY + var9);
                    }
                }
            } else {
                var7 = eSpr.rawTile.width;
                var9 = eSpr.rawTile.height;
                var21 = new h2d.col.IPoint();
                var pivot3: SpritePivot = eSpr.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    var21.x = -Std.int(eSpr.pivot.coordX);
                    var21.y = -Std.int(eSpr.pivot.coordY);
                } else {
                    if (!eSpr.pivot.isUndefined && eSpr.pivot.usingFactor) {
                        var21.x = -Std.int(var7 * eSpr.pivot.centerFactorX);
                        var21.y = -Std.int(var9 * eSpr.pivot.centerFactorY);
                    }
                }
            }
            eSpr.rawTile.dx = var21.x;
            eSpr.rawTile.dy = var21.y;
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, eSpr.rawTile.clone(), 11141323, 0.7, 0.3, true, true, 0.7);
            var parent2: Entity = this.parent;
            if (e == null) {
                var100 = parent2.dir;
            } else {
                var100 = ((e.cx + e.xr) * 24.0 < (parent2.cx + parent2.xr) * 24.0 ? -1 : 1);
            }
            o.dx = var100;
            o.posChanged = true;
            o.x = ox + (oDir == 1 ? travDist : -travDist);
            o.posChanged = true;
            o.y = (e.cy + e.yr) * 24.0;
            o.onKill = function() {
        o.posChanged = true;
        o.rotation = 0.0;
        o.dx = 0.0;
    };
            travDist += onionDist;
        }
    }

    public override function setSpriteTransform(): Void {
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var26: Float = spr2.rotation + this.rotationSpeed * super.get_tmod();
        spr2.posChanged = true;
        spr2.rotation = var26;
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = 0.015 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1369440256)) {
            var11 = true;
        } else {
            var var5: Float = Math.ffloor(var28 * 1000.0);
            var5 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1369440256);
            if (get2 == null || var5 >= get2.frames || !false) {
                if (var5 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var5;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1369440256, var5);
                        cd2.fastCheck.set(1369440256, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 16777215, 0.6, 0.15);
            o.posChanged = true;
            o.rotation = this.spr.rotation;
            o.onKill = function() {
        o.posChanged = true;
        o.rotation = 0.0;
    };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Stuff.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Stuff.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.rotationSpeed = 0.0;
        this.ang = 0.0;
        this.stunTime = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
        var var54: Int;
        var parent5: Entity;
        var eCx: Int;
        var var29: Int;
        var var80: Int;
        var parent6: Entity;
        var var91: Float;
        var var97: Int;
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            this._level.viewport.shakeS(3.0, 3.0, 0.5);
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            var parent4: Entity = this.parent;
            var fx2: Fx = this._level.fx;
            var var9: Float = (parent2.cx + parent2.xr) * 24.0;
            var var53: Float = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5;
            if (e == null) {
                var54 = parent4.dir;
            } else {
                var54 = ((e.cx + e.xr) * 24.0 < (parent4.cx + parent4.xr) * 24.0 ? -1 : 1);
            }
            fx2.katanaZeroHitLine(var9, var53, var54, this.ang);
            var var19: en.Mob = (cast e : en.Mob);
            if (var19._infos == null) {
                var19._infos = Data.mob.byId.get(var19.type);
            }
            var9 = cast(var19._infos.props.bumpResistance, Float);
            if (!(var9 >= 1.0)) {
                parent5 = this.parent;
                eCx = e.cx;
                if (e == null) {
                    var29 = parent5.dir;
                } else {
                    var29 = ((e.cx + e.xr) * 24.0 < (parent5.cx + parent5.xr) * 24.0 ? -1 : 1);
                }
                var80 = eCx + var29;
                var9 = e.xr;
                e.safeTpTo(var80, e.cy, var9, e.yr, false);
                parent6 = this.parent;
                if (e.spr != null) {
                    var9 = e.spr.x;
                } else {
                    var9 = (e.cx + e.xr) * 24.0;
                }
                if (e.spr != null) {
                    var91 = e.spr.x;
                } else {
                    var91 = (e.cx + e.xr) * 24.0;
                }
                if (e == null) {
                    var97 = parent6.dir;
                } else {
                    var97 = ((e.cx + e.xr) * 24.0 < (parent6.cx + parent6.xr) * 24.0 ? -1 : 1);
                }
                this.generateOnionSkinBetween(e, var9, var91 + var97 * 3 * 24, 10.0);
            }
            e.setAffectS(8, this.stunTime, 0.0, null);
            Splatter.directionalLarge(this._level, (e.cx + e.xr) * 24.0 + Math.random() * 10.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (-10.0 + Math.random() * 20.0), this.ang, 100.0 + Math.random() * 100.0);
            this._level.freezeEntities(0.15, null, [en.Hero], true);
        }
    }
}
