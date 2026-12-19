// This file has been completely decompiled.
package ui.sel;

import ui.sel.GridSelector;
import ui.HUD;
import en.inter.Skinner;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.ColorMap;
import shader.DirLighted;
import shader.Glitch;
import shader.GlowKey;
import shader.GradientHiLo;
import shader.NormalMap;
import ui.FlowBox;
import ui.Text;
import ui.icon.Icon;

class SkinSelector extends GridSelector {
    public var group: Null<Int>;
    public var skinContainer: h2d.Object<Dynamic>;
    public var heroHead: tool.HeroHead;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;
    public var skins: Array<{ var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; }>;
    public var userSkin: String;
    public var curSkinId: Int;
    public var rightFlowHei: Int;
    public var rightFlowWid: Int;
    public var nameText: Text;
    public var descText: Text;
    public var lockedSprite: HSprite;
    public var glitchShader: Glitch;
    public var skinner: Skinner;

    public function new(group: Null<Int>, skinner: Skinner) {
        this.rightFlowWid = 192;
        this.rightFlowHei = 192;
        this.heroHead = null;
        this.group = group;
        this.skinner = skinner;
        this.userSkin = pr.Game.ME.user.heroSkin;
        super();
    }

    public override function get_wid(): Int {
        return 6;
    }

    public override function pauseGame(): Void {
        HUD.ME.hide(null);
    }

    public override function initGrid(): Void {
        var spr: HSprite;
        var incompatibleHeads: Array<String>;
        this.skins = ([] : Array<{ var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; }>);
        var i: Int = 0;
        this.skinContainer = new h2d.Object<Dynamic>(this.root);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/heroSkins_tracks.json"));
        var get2: SpriteLib = Assets.lib.get("atlas/heroSkins.atlas");
        var var16: Null<Float> = 0.5;
        var var17: Null<Float> = 0.5;
        var skinContainer2: h2d.Object<Dynamic> = this.skinContainer;
        if (var17 == null) {
            var17 = 0.0;
        }
        if (var16 == null) {
            var16 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "beheaded_idle", 0, null);
        if (skinContainer2 != null) {
            skinContainer2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var16, Float);
        pivot2.centerFactorY = cast(var17, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.lockedSprite = hSprite;
        this.lockedSprite.get_anim().play("beheaded_idle", null, null).loop(null);
        this.lockedSprite.get_anim().genSpeed = 0.5;
        (cast this.lockedSprite.addShader(new GradientHiLo(0, 0, null)) : GradientHiLo);
        this.lockedSprite.set_visible(false);
        var noiseTex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbNoise.png", hxd.res.Image) : hxd.res.Image).toTexture();
        noiseTex.set_wrap(h3d.mat.Wrap.Repeat);
        noiseTex.set_filter(h3d.mat.Filter.Nearest);
        var lockedSprite2: HSprite = this.lockedSprite;
        var var50: h2d.col.IPoint;
        if (!lockedSprite2.destroyed && lockedSprite2.lib != null && lockedSprite2.groupName != null && lockedSprite2.frameData != null) {
            var frameData2: FrameData = lockedSprite2.frameData;
            lockedSprite2.rawTile.setPosition(frameData2.x, frameData2.y);
            lockedSprite2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var50 = new h2d.col.IPoint();
            if (!lockedSprite2.pivot.isUndefined && !lockedSprite2.pivot.usingFactor) {
                var50.x = -Std.int(lockedSprite2.pivot.coordX + realX2);
                var50.y = -Std.int(lockedSprite2.pivot.coordY + realY2);
            } else {
                if (!lockedSprite2.pivot.isUndefined && lockedSprite2.pivot.usingFactor) {
                    var50.x = -Std.int(realWid2 * lockedSprite2.pivot.centerFactorX + realX2);
                    var50.y = -Std.int(realHei2 * lockedSprite2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = lockedSprite2.rawTile.width;
            var rawTileHeight: Float = lockedSprite2.rawTile.height;
            var50 = new h2d.col.IPoint();
            if (!lockedSprite2.pivot.isUndefined && !lockedSprite2.pivot.usingFactor) {
                var50.x = -Std.int(lockedSprite2.pivot.coordX);
                var50.y = -Std.int(lockedSprite2.pivot.coordY);
            } else {
                if (!lockedSprite2.pivot.isUndefined && lockedSprite2.pivot.usingFactor) {
                    var50.x = -Std.int(rawTileWidth * lockedSprite2.pivot.centerFactorX);
                    var50.y = -Std.int(rawTileHeight * lockedSprite2.pivot.centerFactorY);
                }
            }
        }
        lockedSprite2.rawTile.dx = var50.x;
        lockedSprite2.rawTile.dy = var50.y;
        this.glitchShader = new Glitch(lockedSprite2.rawTile.innerTex, noiseTex);
        var var200: Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; }> = ([] : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; }>);
        for (var65 in (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; }>)) {
            if (var65.group == this.group && !ItemTools.hasTag((var65 : Data.Skin).item, "NotRealItem")) {
                var200.push(var65);
            }
        }
        var availableSkins: Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; }> = var200;
        for (s in availableSkins) {
            spr = null;
            var var71: pr.Game;
            var71 = pr.Game.ME;
            var user2: User;
            user2 = var71.user;
            var hasUnlockedItem2: Bool;
            hasUnlockedItem2 = var71.user.itemMeta.hasUnlockedItem(s.item);
            if (hasUnlockedItem2) {
                var get3: SpriteLib;
                get3 = Assets.lib.get("atlas/heroSkins.atlas");
                var var219: Null<Float>;
                var219 = 0.5;
                var var73: Null<Float>;
                var73 = 0.5;
                var skinContainer3: h2d.Object<Dynamic>;
                skinContainer3 = this.skinContainer;
                if (var73 == null) {
                    var73 = 0.0;
                }
                if (var219 == null) {
                    var219 = 0.0;
                }
                var hSprite2: HSprite;
                hSprite2 = new HSprite(get3, s.model + "_idle", 0, null);
                if (skinContainer3 != null) {
                    skinContainer3.addChild(hSprite2);
                }
                var pivot3: SpritePivot;
                pivot3 = hSprite2.pivot;
                pivot3.centerFactorX = cast(var219, Float);
                pivot3.centerFactorY = cast(var73, Float);
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                var zzSmooth1: Null<Bool> = null;
                if (zzSmooth1 != null) {
                    hSprite2.smooth = zzSmooth1;
                }
                spr = hSprite2;
                spr.get_anim().play(s.model + "_idle", null, null).loop(null);
                spr.get_anim().genSpeed = 0.5;
                (cast spr.addShader(new DirLighted()) : DirLighted);
                var normalMap: h3d.mat.Texture;
                normalMap = ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/heroSkins0_n.png", hxd.res.Image) : hxd.res.Image));
                normalMap.set_filter(h3d.mat.Filter.Nearest);
                var normalShader: NormalMap;
                normalShader = new NormalMap(normalMap);
                (cast spr.addShader(normalShader) : NormalMap);
                var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                colorsData = tool.CdbTypeConverter.getGlowData(cast s);
                var glowShader: GlowKey;
                glowShader = (cast spr.getShader(GlowKey) : GlowKey);
                if (glowShader == null) {
                    glowShader = new GlowKey(null);
                    (cast hSprite2.addShader(glowShader) : GlowKey);
                }
                glowShader.setGlowDatas(colorsData);
                var map: h3d.mat.Texture;
                map = Assets.getHeroColorMap(s);
                if (map != null) {
                    (cast hSprite2.addShader(new ColorMap(map)) : ColorMap);
                }
                spr.set_visible(false);
                spr.onPageChange = () -> {
        var normalMapFromSprite: h3d.mat.Texture;
        if (spr != null && spr.frameData != null && spr.lib != null) {
            var curPage: Int = spr.frameData.page;
            if (normalShader != null) {
                normalMapFromSprite = spr.lib.getNormalMapFromSprite(spr);
                normalShader.texture__ = normalMapFromSprite;
            }
        }
        return;
    };
            }
            i++;
            incompatibleHeads = ([] : Array<String>);
            if (s.incompatibleHeads != null) {
                for (head in s.incompatibleHeads) {
                    incompatibleHeads.push(head.head);
                }
            }
            this.skins.push(cast { id: s.item, model: s.model, spr: spr, incompatibleHeads: incompatibleHeads, onlyDefaultHead: s.onlyDefaultHead, showHead: s.head });
        }
        var skins2: Array<{ var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; }> = cast this.skins;
        var var94: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1)) == null) {
            var94 = null;
        } else {
            var94 = (a, b) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1);
        }
        skins2.sort(var94);
        super.initEntries(this.skins.length);
        var skinsLength: Int = this.skins.length;
        for (i in 0...skinsLength) {
            if (this.skins[i].id == this.userSkin) {
                this.curSkinId = i;
                break;
            }
        }
        this.heroHead = this.createHeroHead();
        super.disableScrollTweenOnce();
        super.selectEntry(this.entries[this.curSkinId]);
    }

    public function createHeroHead(): tool.HeroHead {
        var heroHead: tool.HeroHead = pr.Game.ME.hero.createHead();
        heroHead.init(pr.Game.ME.curLevel, this.skinContainer, true);
        if (heroHead.customHeadSpr != null) {
            heroHead.customHeadSpr.blendMode = h2d.BlendMode.Alpha;
        }
        if (heroHead.eye != null) {
            heroHead.eye.blendMode = h2d.BlendMode.Alpha;
        }
        heroHead.heroHasHead = false;
        return heroHead;
    }

    public override function initRightFlow(): Void {
        this.rightFlow = FlowBox.createBoxValidation(null, cast 5, cast 5, false, null);
        this.rightFlow.set_isVertical(true);
        this.rightFlow.set_verticalAlign(this.rightFlow.set_horizontalAlign(h2d.FlowAlign.Middle));
        this.mainFlow.addChild(this.rightFlow);
        this.nameText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.nameText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.nameText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.nameText);
        this.descText = Assets.makeText(Lang.t.untranslated(""), null, null, null);
        this.descText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.descText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.descText);
    }

    public override function isEntryLocked(i: Int): Bool {
        return !pr.Game.ME.user.itemMeta.hasUnlockedItem(this.skins[i].id);
    }

    public function isEntryIncompatible(i: Int): Bool {
        var var25: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var heroHeadSkin: String = Main.ME.user.heroHeadSkin;
        if (heroHeadSkin == null) {
            return false;
        }
        var var10: Int = -1;
        var var20: Int = -1;
        for (var6 in this.skins[i].incompatibleHeads) {
            var20++;
            if (var6 == heroHeadSkin) {
                var10 = var20;
                break;
            }
        }
        if (var10 < 0) {
            if (heroHeadSkin != "BaseFlame") {
                return this.skins[i].onlyDefaultHead;
            }
            return false;
        }
        return true;
    }

    public override function getIconBmp(i: Int, p: h2d.Object<Dynamic>): h2d.Object<Dynamic> {
        var icon: Icon = Icon.createItemIcon(this.skins[i].id, p);
        if (this.isEntryIncompatible(i)) {
            icon.alpha = 0.3;
        }
        return icon;
    }

    public override function beforeUpdateSelection(): Void {
        var var3: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        if (super.getEntryAt(this.curX, this.curY) == null) {
            var3 = null;
        } else {
            var3 = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        var var2: HSprite;
        if (var3 != null) {
            var userItemMeta: tool.ItemMetaManager = pr.Game.ME.user.itemMeta;
            var var24: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
            if (super.getEntryAt(this.curX, this.curY) == null) {
                var24 = null;
            } else {
                var24 = this.skins[super.getEntryAt(this.curX, this.curY).i];
            }
            var hasUnlockedItem2: Bool = userItemMeta.hasUnlockedItem(var24.id);
            if (hasUnlockedItem2 && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var var41: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var41 = null;
                } else {
                    var41 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var2 = var41.spr;
            } else {
                var2 = this.lockedSprite;
            }
        } else {
            var2 = this.lockedSprite;
        }
        if (var2 != null) {
            var var53: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
            if (super.getEntryAt(this.curX, this.curY) == null) {
                var53 = null;
            } else {
                var53 = this.skins[super.getEntryAt(this.curX, this.curY).i];
            }
            var var85: HSprite;
            if (var53 != null) {
                var userItemMeta2: tool.ItemMetaManager;
                userItemMeta2 = pr.Game.ME.user.itemMeta;
                var var69: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var69 = null;
                } else {
                    var69 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var hasUnlockedItem3: Bool;
                hasUnlockedItem3 = userItemMeta2.hasUnlockedItem(var69.id);
                if (hasUnlockedItem3 && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                    var var89: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                    if (super.getEntryAt(this.curX, this.curY) == null) {
                        var89 = null;
                    } else {
                        var89 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                    }
                    var85 = var89.spr;
                } else {
                    var85 = this.lockedSprite;
                }
            } else {
                var85 = this.lockedSprite;
            }
            var85.set_visible(false);
        }
    }

    public override function updateRightFlow(): Void {
        var var29: String = "";
        var onlyName2: String;
        var var423: String;
        var onlyName3: String;
        var var432: String;
        var onlyName4: String;
        var var441: String;
        var onlyName5: String;
        var var451: String;
        var onlyName6: String;
        var var460: String;
        var onlyName7: String;
        var var469: String;
        var onlyName8: String;
        var var478: String;
        var onlyName9: String;
        var var487: String;
        var onlyName10: String;
        var var496: String;
        var onlyName11: String;
        var var505: String;
        var onlyName12: String;
        var var514: String;
        var langT2: GetText;
        var kind3: tool.InventItemKind;
        var onlyName13: String;
        var var533: String;
        var var30: String = "";
        var onlyName14: String;
        var var541: String;
        var onlyName15: String;
        var var550: String;
        var onlyName16: String;
        var var559: String;
        var onlyName17: String;
        var var569: String;
        var onlyName18: String;
        var var578: String;
        var onlyName19: String;
        var var587: String;
        var onlyName20: String;
        var var596: String;
        var onlyName21: String;
        var var605: String;
        var onlyName22: String;
        var var614: String;
        var onlyName23: String;
        var var623: String;
        var onlyName24: String;
        var var632: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var62: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var tier12: String;
        var langT3: GetText;
        var kind6: tool.InventItemKind;
        var onlyName25: String;
        var var693: String;
        var var31: String = "";
        var onlyName26: String;
        var var701: String;
        var onlyName27: String;
        var var710: String;
        var onlyName28: String;
        var var719: String;
        var onlyName29: String;
        var var729: String;
        var onlyName30: String;
        var var738: String;
        var onlyName31: String;
        var var747: String;
        var onlyName32: String;
        var var756: String;
        var onlyName33: String;
        var var765: String;
        var onlyName34: String;
        var var774: String;
        var onlyName35: String;
        var var783: String;
        var onlyName36: String;
        var var792: String;
        var langT4: GetText;
        var kind7: tool.InventItemKind;
        var onlyName37: String;
        var var811: String;
        var onlyName38: String;
        var var820: String;
        var onlyName39: String;
        var var829: String;
        var onlyName40: String;
        var var838: String;
        var onlyName41: String;
        var var848: String;
        var onlyName42: String;
        var var857: String;
        var onlyName43: String;
        var var866: String;
        var onlyName44: String;
        var var875: String;
        var onlyName45: String;
        var var884: String;
        var onlyName46: String;
        var var893: String;
        var onlyName47: String;
        var var902: String;
        var onlyName48: String;
        var var911: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var89: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var langT5: GetText;
        var kind10: tool.InventItemKind;
        var onlyName49: String;
        var var978: String;
        var onlyName50: String;
        var var987: String;
        var onlyName51: String;
        var var996: String;
        var onlyName52: String;
        var var1005: String;
        var onlyName53: String;
        var var1015: String;
        var onlyName54: String;
        var var1024: String;
        var onlyName55: String;
        var var1033: String;
        var onlyName56: String;
        var var1042: String;
        var onlyName57: String;
        var var1051: String;
        var onlyName58: String;
        var var1060: String;
        var onlyName59: String;
        var var1069: String;
        var onlyName60: String;
        var var1078: String;
        var langT6: GetText;
        var kind11: tool.InventItemKind;
        var onlyName61: String;
        var var1097: String;
        var onlyName62: String;
        var var1106: String;
        var onlyName63: String;
        var var1115: String;
        var onlyName64: String;
        var var1124: String;
        var onlyName65: String;
        var var1134: String;
        var onlyName66: String;
        var var1143: String;
        var onlyName67: String;
        var var1152: String;
        var onlyName68: String;
        var var1161: String;
        var onlyName69: String;
        var var1170: String;
        var onlyName70: String;
        var var1179: String;
        var onlyName71: String;
        var var1188: String;
        var onlyName72: String;
        var var1197: String;
        var langT7: GetText;
        var kind12: tool.InventItemKind;
        var onlyName73: String;
        var var1216: String;
        var onlyName74: String;
        var var1225: String;
        var onlyName75: String;
        var var1234: String;
        var onlyName76: String;
        var var1243: String;
        var onlyName77: String;
        var var1253: String;
        var onlyName78: String;
        var var1262: String;
        var onlyName79: String;
        var var1271: String;
        var onlyName80: String;
        var var1280: String;
        var onlyName81: String;
        var var1289: String;
        var onlyName82: String;
        var var1298: String;
        var onlyName83: String;
        var var1307: String;
        var onlyName84: String;
        var var1316: String;
        var kind13: tool.InventItemKind;
        var onlyName85: String;
        var var1332: String;
        var onlyName86: String;
        var var1341: String;
        var onlyName87: String;
        var var1350: String;
        var onlyName88: String;
        var var1359: String;
        var onlyName89: String;
        var var1369: String;
        var onlyName90: String;
        var var1378: String;
        var onlyName91: String;
        var var1387: String;
        var onlyName92: String;
        var var1396: String;
        var onlyName93: String;
        var var1405: String;
        var onlyName94: String;
        var var1414: String;
        var onlyName95: String;
        var var1423: String;
        var onlyName96: String;
        var var1432: String;
        var langT8: GetText;
        var kind14: tool.InventItemKind;
        var onlyName97: String;
        var var1446: String;
        var onlyName98: String;
        var var1455: String;
        var onlyName99: String;
        var var1464: String;
        var onlyName100: String;
        var var1473: String;
        var onlyName101: String;
        var var1483: String;
        var onlyName102: String;
        var var1492: String;
        var onlyName103: String;
        var var1501: String;
        var onlyName104: String;
        var var1510: String;
        var onlyName105: String;
        var var1519: String;
        var onlyName106: String;
        var var1528: String;
        var onlyName107: String;
        var var1537: String;
        var onlyName108: String;
        var var1546: String;
        var langT9: GetText;
        var kind15: tool.InventItemKind;
        var onlyName109: String;
        var var1565: String;
        var onlyName110: String;
        var var1574: String;
        var onlyName111: String;
        var var1583: String;
        var onlyName112: String;
        var var1592: String;
        var onlyName113: String;
        var var1602: String;
        var onlyName114: String;
        var var1611: String;
        var onlyName115: String;
        var var1620: String;
        var onlyName116: String;
        var var1629: String;
        var onlyName117: String;
        var var1638: String;
        var onlyName118: String;
        var var1647: String;
        var onlyName119: String;
        var var1656: String;
        var onlyName120: String;
        var var1665: String;
        var langT10: GetText;
        var kind16: tool.InventItemKind;
        var onlyName121: String;
        var var1684: String;
        var onlyName122: String;
        var var1693: String;
        var onlyName123: String;
        var var1702: String;
        var onlyName124: String;
        var var1711: String;
        var onlyName125: String;
        var var1721: String;
        var onlyName126: String;
        var var1730: String;
        var onlyName127: String;
        var var1739: String;
        var onlyName128: String;
        var var1748: String;
        var onlyName129: String;
        var var1757: String;
        var onlyName130: String;
        var var1766: String;
        var onlyName131: String;
        var var1775: String;
        var onlyName132: String;
        var var1784: String;
        var kind17: tool.InventItemKind;
        var onlyName133: String;
        var var1800: String;
        var onlyName134: String;
        var var1809: String;
        var onlyName135: String;
        var var1818: String;
        var onlyName136: String;
        var var1827: String;
        var onlyName137: String;
        var var1837: String;
        var onlyName138: String;
        var var1846: String;
        var onlyName139: String;
        var var1855: String;
        var onlyName140: String;
        var var1864: String;
        var onlyName141: String;
        var var1873: String;
        var onlyName142: String;
        var var1882: String;
        var onlyName143: String;
        var var1891: String;
        var onlyName144: String;
        var var1900: String;
        var nameText3: Text;
        var var1921: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var fromItem3: tool.InventItem;
        var var1935: String;
        var langT11: GetText;
        var kind18: tool.InventItemKind;
        var onlyName145: String;
        var var1946: String;
        var onlyName146: String;
        var var1955: String;
        var onlyName147: String;
        var var1964: String;
        var onlyName148: String;
        var var1973: String;
        var onlyName149: String;
        var var1983: String;
        var onlyName150: String;
        var var1992: String;
        var onlyName151: String;
        var var2001: String;
        var onlyName152: String;
        var var2010: String;
        var onlyName153: String;
        var var2019: String;
        var onlyName154: String;
        var var2028: String;
        var onlyName155: String;
        var var2037: String;
        var onlyName156: String;
        var var2046: String;
        var langT12: GetText;
        var kind19: tool.InventItemKind;
        var onlyName157: String;
        var var2065: String;
        var onlyName158: String;
        var var2074: String;
        var onlyName159: String;
        var var2083: String;
        var onlyName160: String;
        var var2092: String;
        var onlyName161: String;
        var var2102: String;
        var onlyName162: String;
        var var2111: String;
        var onlyName163: String;
        var var2120: String;
        var onlyName164: String;
        var var2129: String;
        var onlyName165: String;
        var var2138: String;
        var onlyName166: String;
        var var2147: String;
        var onlyName167: String;
        var var2156: String;
        var onlyName168: String;
        var var2165: String;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind20: tool.InventItemKind;
        var var210: Bool;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind21: tool.InventItemKind;
        var tier13: String;
        var langT13: GetText;
        var kind22: tool.InventItemKind;
        var onlyName169: String;
        var var2230: String;
        var onlyName170: String;
        var var2239: String;
        var onlyName171: String;
        var var2248: String;
        var onlyName172: String;
        var var2257: String;
        var onlyName173: String;
        var var2267: String;
        var onlyName174: String;
        var var2276: String;
        var onlyName175: String;
        var var2285: String;
        var onlyName176: String;
        var var2294: String;
        var onlyName177: String;
        var var2303: String;
        var onlyName178: String;
        var var2312: String;
        var onlyName179: String;
        var var2321: String;
        var onlyName180: String;
        var var2330: String;
        var langT14: GetText;
        var kind23: tool.InventItemKind;
        var onlyName181: String;
        var var2349: String;
        var onlyName182: String;
        var var2358: String;
        var onlyName183: String;
        var var2367: String;
        var onlyName184: String;
        var var2376: String;
        var onlyName185: String;
        var var2386: String;
        var onlyName186: String;
        var var2395: String;
        var onlyName187: String;
        var var2404: String;
        var onlyName188: String;
        var var2413: String;
        var onlyName189: String;
        var var2422: String;
        var onlyName190: String;
        var var2431: String;
        var onlyName191: String;
        var var2440: String;
        var onlyName192: String;
        var var2449: String;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind24: tool.InventItemKind;
        var var236: Bool;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind25: tool.InventItemKind;
        var langT15: GetText;
        var kind26: tool.InventItemKind;
        var onlyName193: String;
        var var2516: String;
        var onlyName194: String;
        var var2525: String;
        var onlyName195: String;
        var var2534: String;
        var onlyName196: String;
        var var2543: String;
        var onlyName197: String;
        var var2553: String;
        var onlyName198: String;
        var var2562: String;
        var onlyName199: String;
        var var2571: String;
        var onlyName200: String;
        var var2580: String;
        var onlyName201: String;
        var var2589: String;
        var onlyName202: String;
        var var2598: String;
        var onlyName203: String;
        var var2607: String;
        var onlyName204: String;
        var var2616: String;
        var langT16: GetText;
        var kind27: tool.InventItemKind;
        var onlyName205: String;
        var var2635: String;
        var onlyName206: String;
        var var2644: String;
        var onlyName207: String;
        var var2653: String;
        var onlyName208: String;
        var var2662: String;
        var onlyName209: String;
        var var2672: String;
        var onlyName210: String;
        var var2681: String;
        var onlyName211: String;
        var var2690: String;
        var onlyName212: String;
        var var2699: String;
        var onlyName213: String;
        var var2708: String;
        var onlyName214: String;
        var var2717: String;
        var onlyName215: String;
        var var2726: String;
        var onlyName216: String;
        var var2735: String;
        var langT17: GetText;
        var kind28: tool.InventItemKind;
        var onlyName217: String;
        var var2754: String;
        var onlyName218: String;
        var var2763: String;
        var onlyName219: String;
        var var2772: String;
        var onlyName220: String;
        var var2781: String;
        var onlyName221: String;
        var var2791: String;
        var onlyName222: String;
        var var2800: String;
        var onlyName223: String;
        var var2809: String;
        var onlyName224: String;
        var var2818: String;
        var onlyName225: String;
        var var2827: String;
        var onlyName226: String;
        var var2836: String;
        var onlyName227: String;
        var var2845: String;
        var onlyName228: String;
        var var2854: String;
        var kind29: tool.InventItemKind;
        var onlyName229: String;
        var var2870: String;
        var onlyName230: String;
        var var2879: String;
        var onlyName231: String;
        var var2888: String;
        var onlyName232: String;
        var var2897: String;
        var onlyName233: String;
        var var2907: String;
        var onlyName234: String;
        var var2916: String;
        var onlyName235: String;
        var var2925: String;
        var onlyName236: String;
        var var2934: String;
        var onlyName237: String;
        var var2943: String;
        var onlyName238: String;
        var var2952: String;
        var onlyName239: String;
        var var2961: String;
        var onlyName240: String;
        var var2970: String;
        var langT18: GetText;
        var kind30: tool.InventItemKind;
        var onlyName241: String;
        var var2984: String;
        var onlyName242: String;
        var var2993: String;
        var onlyName243: String;
        var var3002: String;
        var onlyName244: String;
        var var3011: String;
        var onlyName245: String;
        var var3021: String;
        var onlyName246: String;
        var var3030: String;
        var onlyName247: String;
        var var3039: String;
        var onlyName248: String;
        var var3048: String;
        var onlyName249: String;
        var var3057: String;
        var onlyName250: String;
        var var3066: String;
        var onlyName251: String;
        var var3075: String;
        var onlyName252: String;
        var var3084: String;
        var langT19: GetText;
        var kind31: tool.InventItemKind;
        var onlyName253: String;
        var var3103: String;
        var onlyName254: String;
        var var3112: String;
        var onlyName255: String;
        var var3121: String;
        var onlyName256: String;
        var var3130: String;
        var onlyName257: String;
        var var3140: String;
        var onlyName258: String;
        var var3149: String;
        var onlyName259: String;
        var var3158: String;
        var onlyName260: String;
        var var3167: String;
        var onlyName261: String;
        var var3176: String;
        var onlyName262: String;
        var var3185: String;
        var onlyName263: String;
        var var3194: String;
        var onlyName264: String;
        var var3203: String;
        var langT20: GetText;
        var kind32: tool.InventItemKind;
        var onlyName265: String;
        var var3222: String;
        var onlyName266: String;
        var var3231: String;
        var onlyName267: String;
        var var3240: String;
        var onlyName268: String;
        var var3249: String;
        var onlyName269: String;
        var var3259: String;
        var onlyName270: String;
        var var3268: String;
        var onlyName271: String;
        var var3277: String;
        var onlyName272: String;
        var var3286: String;
        var onlyName273: String;
        var var3295: String;
        var onlyName274: String;
        var var3304: String;
        var onlyName275: String;
        var var3313: String;
        var onlyName276: String;
        var var3322: String;
        var kind33: tool.InventItemKind;
        var onlyName277: String;
        var var3338: String;
        var onlyName278: String;
        var var3347: String;
        var onlyName279: String;
        var var3356: String;
        var onlyName280: String;
        var var3365: String;
        var onlyName281: String;
        var var3375: String;
        var onlyName282: String;
        var var3384: String;
        var onlyName283: String;
        var var3393: String;
        var onlyName284: String;
        var var3402: String;
        var onlyName285: String;
        var var3411: String;
        var onlyName286: String;
        var var3420: String;
        var onlyName287: String;
        var var3429: String;
        var onlyName288: String;
        var var3438: String;
        var descText2: Text;
        var var3446: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var var3466: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var var3: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        if (super.getEntryAt(this.curX, this.curY) == null) {
            var3 = null;
        } else {
            var3 = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        var var2: HSprite;
        if (var3 != null) {
            var userItemMeta: tool.ItemMetaManager = pr.Game.ME.user.itemMeta;
            var var340: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
            if (super.getEntryAt(this.curX, this.curY) == null) {
                var340 = null;
            } else {
                var340 = this.skins[super.getEntryAt(this.curX, this.curY).i];
            }
            var hasUnlockedItem2: Bool = userItemMeta.hasUnlockedItem(var340.id);
            if (hasUnlockedItem2 && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var var357: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var357 = null;
                } else {
                    var357 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var2 = var357.spr;
            } else {
                var2 = this.lockedSprite;
            }
        } else {
            var2 = this.lockedSprite;
        }
        var2.set_visible(true);
        if (this.isEntryLocked(super.getEntryAt(this.curX, this.curY).i)) {
            this.nameText.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ", null));
            this.descText.set_text(Lang.t.untranslated("???"));
            this.lockedSprite.removeShader(this.glitchShader);
            this.lockedSprite.set_visible(true);
        } else {
            if (this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var nameText2: Text;
                nameText2 = this.nameText;
                var var397: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var397 = null;
                } else {
                    var397 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem2: tool.InventItem;
                fromItem2 = tool.InventItem.fromItem(var397.id, null);
                var var24: String;
                var24 = "Legendary";
                if (fromItem2.hasAffix("Legendary")) {
                    var langT: GetText;
                    langT = Lang.t;
                    var kind2: tool.InventItemKind;
                    kind2 = fromItem2.kind;
                    var onlyName: String;
                    var var415: String;
                    switch (kind2) {
                        case Weapon(_):
                            onlyName = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var415 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var415 = "";
                            }
                            var29 = (onlyName : LocaleString).add(var415);
                        case Active(_):
                            onlyName2 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var423 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var423 = "";
                            }
                            var29 = (onlyName2 : LocaleString).add(var423);
                        case Talisman(_):
                            onlyName3 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var432 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var432 = "";
                            }
                            var29 = (onlyName3 : LocaleString).add(var432);
                        case BagItem(_):
                            onlyName4 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var441 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var441 = "";
                            }
                            var29 = (onlyName4 : LocaleString).add(var441);
                        case __D_Passive:
                            var29 = "";
                        case Consumable(_):
                            onlyName5 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var451 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var451 = "";
                            }
                            var29 = (onlyName5 : LocaleString).add(var451);
                        case PreciousLoot(_):
                            onlyName6 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var460 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var460 = "";
                            }
                            var29 = (onlyName6 : LocaleString).add(var460);
                        case Meta(_):
                            onlyName7 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var469 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var469 = "";
                            }
                            var29 = (onlyName7 : LocaleString).add(var469);
                        case Perk(_):
                            onlyName8 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var478 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var478 = "";
                            }
                            var29 = (onlyName8 : LocaleString).add(var478);
                        case Skin(_):
                            onlyName9 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var487 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var487 = "";
                            }
                            var29 = (onlyName9 : LocaleString).add(var487);
                        case Head(_):
                            onlyName10 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var496 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var496 = "";
                            }
                            var29 = (onlyName10 : LocaleString).add(var496);
                        case Aspect(_):
                            onlyName11 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var505 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var505 = "";
                            }
                            var29 = (onlyName11 : LocaleString).add(var505);
                        case BossRushStatueUnlock(_):
                            onlyName12 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var514 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var514 = "";
                            }
                            var29 = (onlyName12 : LocaleString).add(var514);
                    }
                    var24 = langT.untranslated("{" + var29 + "@LE}");
                } else {
                    if (fromItem2.hasAffix("Colorless")) {
                        langT2 = Lang.t;
                        kind3 = fromItem2.kind;
                        switch (kind3) {
                            case Weapon(_):
                                onlyName13 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var533 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var533 = "";
                                }
                                var30 = (onlyName13 : LocaleString).add(var533);
                            case Active(_):
                                onlyName14 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var541 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var541 = "";
                                }
                                var30 = (onlyName14 : LocaleString).add(var541);
                            case Talisman(_):
                                onlyName15 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var550 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var550 = "";
                                }
                                var30 = (onlyName15 : LocaleString).add(var550);
                            case BagItem(_):
                                onlyName16 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var559 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var559 = "";
                                }
                                var30 = (onlyName16 : LocaleString).add(var559);
                            case __D_Passive:
                                var30 = "";
                            case Consumable(_):
                                onlyName17 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var569 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var569 = "";
                                }
                                var30 = (onlyName17 : LocaleString).add(var569);
                            case PreciousLoot(_):
                                onlyName18 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var578 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var578 = "";
                                }
                                var30 = (onlyName18 : LocaleString).add(var578);
                            case Meta(_):
                                onlyName19 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var587 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var587 = "";
                                }
                                var30 = (onlyName19 : LocaleString).add(var587);
                            case Perk(_):
                                onlyName20 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var596 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var596 = "";
                                }
                                var30 = (onlyName20 : LocaleString).add(var596);
                            case Skin(_):
                                onlyName21 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var605 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var605 = "";
                                }
                                var30 = (onlyName21 : LocaleString).add(var605);
                            case Head(_):
                                onlyName22 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var614 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var614 = "";
                                }
                                var30 = (onlyName22 : LocaleString).add(var614);
                            case Aspect(_):
                                onlyName23 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var623 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var623 = "";
                                }
                                var30 = (onlyName23 : LocaleString).add(var623);
                            case BossRushStatueUnlock(_):
                                onlyName24 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var632 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var632 = "";
                                }
                                var30 = (onlyName24 : LocaleString).add(var632);
                        }
                        var24 = langT2.untranslated("{" + var30 + "@CL}");
                    } else {
                        if (null == null) {
                            if (fromItem2._itemData == null) {
                                dataItem = Data.item;
                                kind4 = fromItem2.kind;
                                switch (kind4) {
                                    case Weapon(var642):
                                        var30 = var642;
                                        var29 = var642;
                                    case Active(var643):
                                        var30 = var643;
                                        var29 = var643;
                                    case Talisman(var644):
                                        var30 = var644;
                                        var29 = var644;
                                    case BagItem(var645):
                                        var30 = var645;
                                        var29 = var645;
                                    case __D_Passive:
                                        var29 = null;
                                    case Consumable(var647):
                                        var30 = var647;
                                        var29 = var647;
                                    case PreciousLoot(var648):
                                        var30 = var648;
                                        var29 = var648;
                                    case Meta(var649):
                                        var30 = var649;
                                        var29 = var649;
                                    case Perk(var650):
                                        var30 = var650;
                                        var29 = var650;
                                    case Skin(var651):
                                        var30 = var651;
                                        var29 = var651;
                                    case Head(var652):
                                        var30 = var652;
                                        var29 = var652;
                                    case Aspect(var653):
                                        var30 = var653;
                                        var29 = var653;
                                    case BossRushStatueUnlock(var654):
                                        var30 = var654;
                                        var29 = var654;
                                }
                                fromItem2._itemData = dataItem.byId.get(var29);
                            }
                            var62 = fromItem2._itemData.tier1 != null;
                        } else {
                            var62 = false;
                        }
                        if (var62) {
                            if (fromItem2._itemData == null) {
                                dataItem2 = Data.item;
                                kind5 = fromItem2.kind;
                                switch (kind5) {
                                    case Weapon(var664):
                                        var30 = var664;
                                        var29 = var664;
                                    case Active(var665):
                                        var30 = var665;
                                        var29 = var665;
                                    case Talisman(var666):
                                        var30 = var666;
                                        var29 = var666;
                                    case BagItem(var667):
                                        var30 = var667;
                                        var29 = var667;
                                    case __D_Passive:
                                        var29 = null;
                                    case Consumable(var669):
                                        var30 = var669;
                                        var29 = var669;
                                    case PreciousLoot(var670):
                                        var30 = var670;
                                        var29 = var670;
                                    case Meta(var671):
                                        var30 = var671;
                                        var29 = var671;
                                    case Perk(var672):
                                        var30 = var672;
                                        var29 = var672;
                                    case Skin(var673):
                                        var30 = var673;
                                        var29 = var673;
                                    case Head(var674):
                                        var30 = var674;
                                        var29 = var674;
                                    case Aspect(var675):
                                        var30 = var675;
                                        var29 = var675;
                                    case BossRushStatueUnlock(var676):
                                        var30 = var676;
                                        var29 = var676;
                                }
                                fromItem2._itemData = dataItem2.byId.get(var29);
                            }
                            tier12 = fromItem2._itemData.tier1;
                            if (fromItem2.hasAffix("Legendary")) {
                                langT3 = Lang.t;
                                kind6 = fromItem2.kind;
                                switch (kind6) {
                                    case Weapon(_):
                                        onlyName25 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var693 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var693 = "";
                                        }
                                        var31 = (onlyName25 : LocaleString).add(var693);
                                    case Active(_):
                                        onlyName26 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var701 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var701 = "";
                                        }
                                        var31 = (onlyName26 : LocaleString).add(var701);
                                    case Talisman(_):
                                        onlyName27 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var710 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var710 = "";
                                        }
                                        var31 = (onlyName27 : LocaleString).add(var710);
                                    case BagItem(_):
                                        onlyName28 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var719 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var719 = "";
                                        }
                                        var31 = (onlyName28 : LocaleString).add(var719);
                                    case __D_Passive:
                                        var31 = "";
                                    case Consumable(_):
                                        onlyName29 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var729 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var729 = "";
                                        }
                                        var31 = (onlyName29 : LocaleString).add(var729);
                                    case PreciousLoot(_):
                                        onlyName30 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var738 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var738 = "";
                                        }
                                        var31 = (onlyName30 : LocaleString).add(var738);
                                    case Meta(_):
                                        onlyName31 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var747 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var747 = "";
                                        }
                                        var31 = (onlyName31 : LocaleString).add(var747);
                                    case Perk(_):
                                        onlyName32 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var756 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var756 = "";
                                        }
                                        var31 = (onlyName32 : LocaleString).add(var756);
                                    case Skin(_):
                                        onlyName33 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var765 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var765 = "";
                                        }
                                        var31 = (onlyName33 : LocaleString).add(var765);
                                    case Head(_):
                                        onlyName34 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var774 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var774 = "";
                                        }
                                        var31 = (onlyName34 : LocaleString).add(var774);
                                    case Aspect(_):
                                        onlyName35 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var783 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var783 = "";
                                        }
                                        var31 = (onlyName35 : LocaleString).add(var783);
                                    case BossRushStatueUnlock(_):
                                        onlyName36 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var792 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var792 = "";
                                        }
                                        var31 = (onlyName36 : LocaleString).add(var792);
                                }
                                var24 = langT3.untranslated("{" + var31 + "@LE}");
                            } else {
                                if (fromItem2.hasAffix("Colorless")) {
                                    langT4 = Lang.t;
                                    kind7 = fromItem2.kind;
                                    switch (kind7) {
                                        case Weapon(_):
                                            onlyName37 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var811 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var811 = "";
                                            }
                                            var31 = (onlyName37 : LocaleString).add(var811);
                                        case Active(_):
                                            onlyName38 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var820 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var820 = "";
                                            }
                                            var31 = (onlyName38 : LocaleString).add(var820);
                                        case Talisman(_):
                                            onlyName39 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var829 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var829 = "";
                                            }
                                            var31 = (onlyName39 : LocaleString).add(var829);
                                        case BagItem(_):
                                            onlyName40 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var838 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var838 = "";
                                            }
                                            var31 = (onlyName40 : LocaleString).add(var838);
                                        case __D_Passive:
                                            var31 = "";
                                        case Consumable(_):
                                            onlyName41 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var848 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var848 = "";
                                            }
                                            var31 = (onlyName41 : LocaleString).add(var848);
                                        case PreciousLoot(_):
                                            onlyName42 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var857 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var857 = "";
                                            }
                                            var31 = (onlyName42 : LocaleString).add(var857);
                                        case Meta(_):
                                            onlyName43 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var866 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var866 = "";
                                            }
                                            var31 = (onlyName43 : LocaleString).add(var866);
                                        case Perk(_):
                                            onlyName44 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var875 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var875 = "";
                                            }
                                            var31 = (onlyName44 : LocaleString).add(var875);
                                        case Skin(_):
                                            onlyName45 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var884 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var884 = "";
                                            }
                                            var31 = (onlyName45 : LocaleString).add(var884);
                                        case Head(_):
                                            onlyName46 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var893 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var893 = "";
                                            }
                                            var31 = (onlyName46 : LocaleString).add(var893);
                                        case Aspect(_):
                                            onlyName47 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var902 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var902 = "";
                                            }
                                            var31 = (onlyName47 : LocaleString).add(var902);
                                        case BossRushStatueUnlock(_):
                                            onlyName48 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var911 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var911 = "";
                                            }
                                            var31 = (onlyName48 : LocaleString).add(var911);
                                    }
                                    var24 = langT4.untranslated("{" + var31 + "@CL}");
                                } else {
                                    if (tier12 == null) {
                                        if (fromItem2._itemData == null) {
                                            dataItem3 = Data.item;
                                            kind8 = fromItem2.kind;
                                            switch (kind8) {
                                                case Weapon(var924):
                                                    var31 = var924;
                                                    var30 = var924;
                                                case Active(var925):
                                                    var31 = var925;
                                                    var30 = var925;
                                                case Talisman(var926):
                                                    var31 = var926;
                                                    var30 = var926;
                                                case BagItem(var927):
                                                    var31 = var927;
                                                    var30 = var927;
                                                case __D_Passive:
                                                    var30 = null;
                                                case Consumable(var929):
                                                    var31 = var929;
                                                    var30 = var929;
                                                case PreciousLoot(var930):
                                                    var31 = var930;
                                                    var30 = var930;
                                                case Meta(var931):
                                                    var31 = var931;
                                                    var30 = var931;
                                                case Perk(var932):
                                                    var31 = var932;
                                                    var30 = var932;
                                                case Skin(var933):
                                                    var31 = var933;
                                                    var30 = var933;
                                                case Head(var934):
                                                    var31 = var934;
                                                    var30 = var934;
                                                case Aspect(var935):
                                                    var31 = var935;
                                                    var30 = var935;
                                                case BossRushStatueUnlock(var936):
                                                    var31 = var936;
                                                    var30 = var936;
                                            }
                                            fromItem2._itemData = dataItem3.byId.get(var30);
                                        }
                                        var89 = fromItem2._itemData.tier1 != null;
                                    } else {
                                        var89 = false;
                                    }
                                    if (var89) {
                                        if (fromItem2._itemData == null) {
                                            dataItem4 = Data.item;
                                            kind9 = fromItem2.kind;
                                            switch (kind9) {
                                                case Weapon(enumParam3478):
                                                    var30 = enumParam3478;
                                                case Active(enumParam3479):
                                                    var30 = enumParam3479;
                                                case Talisman(enumParam3480):
                                                    var30 = enumParam3480;
                                                case BagItem(enumParam3481):
                                                    var30 = enumParam3481;
                                                case __D_Passive:
                                                    var30 = null;
                                                case Consumable(enumParam3482):
                                                    var30 = enumParam3482;
                                                case PreciousLoot(enumParam3483):
                                                    var30 = enumParam3483;
                                                case Meta(enumParam3484):
                                                    var30 = enumParam3484;
                                                case Perk(enumParam3485):
                                                    var30 = enumParam3485;
                                                case Skin(enumParam3486):
                                                    var30 = enumParam3486;
                                                case Head(enumParam3487):
                                                    var30 = enumParam3487;
                                                case Aspect(enumParam3488):
                                                    var30 = enumParam3488;
                                                case BossRushStatueUnlock(enumParam3489):
                                                    var30 = enumParam3489;
                                            }
                                            fromItem2._itemData = dataItem4.byId.get(var30);
                                        }
                                        var24 = fromItem2.getHtmlName(fromItem2._itemData.tier1);
                                    } else {
                                        if (tier12 == "Brutality") {
                                            langT5 = Lang.t;
                                            kind10 = fromItem2.kind;
                                            switch (kind10) {
                                                case Weapon(_):
                                                    onlyName49 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var978 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var978 = "";
                                                    }
                                                    var31 = (onlyName49 : LocaleString).add(var978);
                                                case Active(_):
                                                    onlyName50 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var987 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var987 = "";
                                                    }
                                                    var31 = (onlyName50 : LocaleString).add(var987);
                                                case Talisman(_):
                                                    onlyName51 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var996 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var996 = "";
                                                    }
                                                    var31 = (onlyName51 : LocaleString).add(var996);
                                                case BagItem(_):
                                                    onlyName52 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1005 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1005 = "";
                                                    }
                                                    var31 = (onlyName52 : LocaleString).add(var1005);
                                                case __D_Passive:
                                                    var31 = "";
                                                case Consumable(_):
                                                    onlyName53 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1015 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1015 = "";
                                                    }
                                                    var31 = (onlyName53 : LocaleString).add(var1015);
                                                case PreciousLoot(_):
                                                    onlyName54 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1024 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1024 = "";
                                                    }
                                                    var31 = (onlyName54 : LocaleString).add(var1024);
                                                case Meta(_):
                                                    onlyName55 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1033 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1033 = "";
                                                    }
                                                    var31 = (onlyName55 : LocaleString).add(var1033);
                                                case Perk(_):
                                                    onlyName56 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1042 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1042 = "";
                                                    }
                                                    var31 = (onlyName56 : LocaleString).add(var1042);
                                                case Skin(_):
                                                    onlyName57 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1051 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1051 = "";
                                                    }
                                                    var31 = (onlyName57 : LocaleString).add(var1051);
                                                case Head(_):
                                                    onlyName58 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1060 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1060 = "";
                                                    }
                                                    var31 = (onlyName58 : LocaleString).add(var1060);
                                                case Aspect(_):
                                                    onlyName59 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1069 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1069 = "";
                                                    }
                                                    var31 = (onlyName59 : LocaleString).add(var1069);
                                                case BossRushStatueUnlock(_):
                                                    onlyName60 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1078 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1078 = "";
                                                    }
                                                    var31 = (onlyName60 : LocaleString).add(var1078);
                                            }
                                            var24 = langT5.untranslated("{" + var31 + "@BR}");
                                        } else {
                                            if (tier12 == "Tactic") {
                                                langT6 = Lang.t;
                                                kind11 = fromItem2.kind;
                                                switch (kind11) {
                                                    case Weapon(_):
                                                        onlyName61 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1097 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1097 = "";
                                                        }
                                                        var31 = (onlyName61 : LocaleString).add(var1097);
                                                    case Active(_):
                                                        onlyName62 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1106 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1106 = "";
                                                        }
                                                        var31 = (onlyName62 : LocaleString).add(var1106);
                                                    case Talisman(_):
                                                        onlyName63 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1115 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1115 = "";
                                                        }
                                                        var31 = (onlyName63 : LocaleString).add(var1115);
                                                    case BagItem(_):
                                                        onlyName64 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1124 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1124 = "";
                                                        }
                                                        var31 = (onlyName64 : LocaleString).add(var1124);
                                                    case __D_Passive:
                                                        var31 = "";
                                                    case Consumable(_):
                                                        onlyName65 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1134 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1134 = "";
                                                        }
                                                        var31 = (onlyName65 : LocaleString).add(var1134);
                                                    case PreciousLoot(_):
                                                        onlyName66 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1143 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1143 = "";
                                                        }
                                                        var31 = (onlyName66 : LocaleString).add(var1143);
                                                    case Meta(_):
                                                        onlyName67 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1152 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1152 = "";
                                                        }
                                                        var31 = (onlyName67 : LocaleString).add(var1152);
                                                    case Perk(_):
                                                        onlyName68 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1161 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1161 = "";
                                                        }
                                                        var31 = (onlyName68 : LocaleString).add(var1161);
                                                    case Skin(_):
                                                        onlyName69 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1170 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1170 = "";
                                                        }
                                                        var31 = (onlyName69 : LocaleString).add(var1170);
                                                    case Head(_):
                                                        onlyName70 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1179 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1179 = "";
                                                        }
                                                        var31 = (onlyName70 : LocaleString).add(var1179);
                                                    case Aspect(_):
                                                        onlyName71 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1188 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1188 = "";
                                                        }
                                                        var31 = (onlyName71 : LocaleString).add(var1188);
                                                    case BossRushStatueUnlock(_):
                                                        onlyName72 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1197 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1197 = "";
                                                        }
                                                        var31 = (onlyName72 : LocaleString).add(var1197);
                                                }
                                                var24 = langT6.untranslated("{" + var31 + "@TA}");
                                            } else {
                                                if (tier12 == "Survival") {
                                                    langT7 = Lang.t;
                                                    kind12 = fromItem2.kind;
                                                    switch (kind12) {
                                                        case Weapon(_):
                                                            onlyName73 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1216 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1216 = "";
                                                            }
                                                            var31 = (onlyName73 : LocaleString).add(var1216);
                                                        case Active(_):
                                                            onlyName74 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1225 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1225 = "";
                                                            }
                                                            var31 = (onlyName74 : LocaleString).add(var1225);
                                                        case Talisman(_):
                                                            onlyName75 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1234 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1234 = "";
                                                            }
                                                            var31 = (onlyName75 : LocaleString).add(var1234);
                                                        case BagItem(_):
                                                            onlyName76 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1243 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1243 = "";
                                                            }
                                                            var31 = (onlyName76 : LocaleString).add(var1243);
                                                        case __D_Passive:
                                                            var31 = "";
                                                        case Consumable(_):
                                                            onlyName77 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1253 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1253 = "";
                                                            }
                                                            var31 = (onlyName77 : LocaleString).add(var1253);
                                                        case PreciousLoot(_):
                                                            onlyName78 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1262 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1262 = "";
                                                            }
                                                            var31 = (onlyName78 : LocaleString).add(var1262);
                                                        case Meta(_):
                                                            onlyName79 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1271 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1271 = "";
                                                            }
                                                            var31 = (onlyName79 : LocaleString).add(var1271);
                                                        case Perk(_):
                                                            onlyName80 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1280 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1280 = "";
                                                            }
                                                            var31 = (onlyName80 : LocaleString).add(var1280);
                                                        case Skin(_):
                                                            onlyName81 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1289 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1289 = "";
                                                            }
                                                            var31 = (onlyName81 : LocaleString).add(var1289);
                                                        case Head(_):
                                                            onlyName82 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1298 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1298 = "";
                                                            }
                                                            var31 = (onlyName82 : LocaleString).add(var1298);
                                                        case Aspect(_):
                                                            onlyName83 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1307 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1307 = "";
                                                            }
                                                            var31 = (onlyName83 : LocaleString).add(var1307);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName84 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1316 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1316 = "";
                                                            }
                                                            var31 = (onlyName84 : LocaleString).add(var1316);
                                                    }
                                                    var24 = langT7.untranslated("{" + var31 + "@SU}");
                                                } else {
                                                    kind13 = fromItem2.kind;
                                                    switch (kind13) {
                                                        case Weapon(_):
                                                            onlyName85 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1332 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1332 = "";
                                                            }
                                                            var24 = (onlyName85 : LocaleString).add(var1332);
                                                        case Active(_):
                                                            onlyName86 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1341 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1341 = "";
                                                            }
                                                            var24 = (onlyName86 : LocaleString).add(var1341);
                                                        case Talisman(_):
                                                            onlyName87 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1350 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1350 = "";
                                                            }
                                                            var24 = (onlyName87 : LocaleString).add(var1350);
                                                        case BagItem(_):
                                                            onlyName88 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1359 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1359 = "";
                                                            }
                                                            var24 = (onlyName88 : LocaleString).add(var1359);
                                                        case __D_Passive:
                                                            var24 = "";
                                                        case Consumable(_):
                                                            onlyName89 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1369 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1369 = "";
                                                            }
                                                            var24 = (onlyName89 : LocaleString).add(var1369);
                                                        case PreciousLoot(_):
                                                            onlyName90 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1378 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1378 = "";
                                                            }
                                                            var24 = (onlyName90 : LocaleString).add(var1378);
                                                        case Meta(_):
                                                            onlyName91 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1387 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1387 = "";
                                                            }
                                                            var24 = (onlyName91 : LocaleString).add(var1387);
                                                        case Perk(_):
                                                            onlyName92 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1396 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1396 = "";
                                                            }
                                                            var24 = (onlyName92 : LocaleString).add(var1396);
                                                        case Skin(_):
                                                            onlyName93 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1405 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1405 = "";
                                                            }
                                                            var24 = (onlyName93 : LocaleString).add(var1405);
                                                        case Head(_):
                                                            onlyName94 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1414 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1414 = "";
                                                            }
                                                            var24 = (onlyName94 : LocaleString).add(var1414);
                                                        case Aspect(_):
                                                            onlyName95 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1423 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1423 = "";
                                                            }
                                                            var24 = (onlyName95 : LocaleString).add(var1423);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName96 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1432 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1432 = "";
                                                            }
                                                            var24 = (onlyName96 : LocaleString).add(var1432);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (null == "Brutality") {
                                langT8 = Lang.t;
                                kind14 = fromItem2.kind;
                                switch (kind14) {
                                    case Weapon(_):
                                        onlyName97 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1446 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1446 = "";
                                        }
                                        var30 = (onlyName97 : LocaleString).add(var1446);
                                    case Active(_):
                                        onlyName98 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1455 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1455 = "";
                                        }
                                        var30 = (onlyName98 : LocaleString).add(var1455);
                                    case Talisman(_):
                                        onlyName99 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1464 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1464 = "";
                                        }
                                        var30 = (onlyName99 : LocaleString).add(var1464);
                                    case BagItem(_):
                                        onlyName100 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1473 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1473 = "";
                                        }
                                        var30 = (onlyName100 : LocaleString).add(var1473);
                                    case __D_Passive:
                                        var30 = "";
                                    case Consumable(_):
                                        onlyName101 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1483 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1483 = "";
                                        }
                                        var30 = (onlyName101 : LocaleString).add(var1483);
                                    case PreciousLoot(_):
                                        onlyName102 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1492 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1492 = "";
                                        }
                                        var30 = (onlyName102 : LocaleString).add(var1492);
                                    case Meta(_):
                                        onlyName103 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1501 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1501 = "";
                                        }
                                        var30 = (onlyName103 : LocaleString).add(var1501);
                                    case Perk(_):
                                        onlyName104 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1510 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1510 = "";
                                        }
                                        var30 = (onlyName104 : LocaleString).add(var1510);
                                    case Skin(_):
                                        onlyName105 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1519 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1519 = "";
                                        }
                                        var30 = (onlyName105 : LocaleString).add(var1519);
                                    case Head(_):
                                        onlyName106 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1528 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1528 = "";
                                        }
                                        var30 = (onlyName106 : LocaleString).add(var1528);
                                    case Aspect(_):
                                        onlyName107 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1537 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1537 = "";
                                        }
                                        var30 = (onlyName107 : LocaleString).add(var1537);
                                    case BossRushStatueUnlock(_):
                                        onlyName108 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1546 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1546 = "";
                                        }
                                        var30 = (onlyName108 : LocaleString).add(var1546);
                                }
                                var24 = langT8.untranslated("{" + var30 + "@BR}");
                            } else {
                                if (null == "Tactic") {
                                    langT9 = Lang.t;
                                    kind15 = fromItem2.kind;
                                    switch (kind15) {
                                        case Weapon(_):
                                            onlyName109 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1565 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1565 = "";
                                            }
                                            var30 = (onlyName109 : LocaleString).add(var1565);
                                        case Active(_):
                                            onlyName110 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1574 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1574 = "";
                                            }
                                            var30 = (onlyName110 : LocaleString).add(var1574);
                                        case Talisman(_):
                                            onlyName111 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1583 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1583 = "";
                                            }
                                            var30 = (onlyName111 : LocaleString).add(var1583);
                                        case BagItem(_):
                                            onlyName112 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1592 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1592 = "";
                                            }
                                            var30 = (onlyName112 : LocaleString).add(var1592);
                                        case __D_Passive:
                                            var30 = "";
                                        case Consumable(_):
                                            onlyName113 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1602 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1602 = "";
                                            }
                                            var30 = (onlyName113 : LocaleString).add(var1602);
                                        case PreciousLoot(_):
                                            onlyName114 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1611 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1611 = "";
                                            }
                                            var30 = (onlyName114 : LocaleString).add(var1611);
                                        case Meta(_):
                                            onlyName115 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1620 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1620 = "";
                                            }
                                            var30 = (onlyName115 : LocaleString).add(var1620);
                                        case Perk(_):
                                            onlyName116 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1629 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1629 = "";
                                            }
                                            var30 = (onlyName116 : LocaleString).add(var1629);
                                        case Skin(_):
                                            onlyName117 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1638 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1638 = "";
                                            }
                                            var30 = (onlyName117 : LocaleString).add(var1638);
                                        case Head(_):
                                            onlyName118 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1647 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1647 = "";
                                            }
                                            var30 = (onlyName118 : LocaleString).add(var1647);
                                        case Aspect(_):
                                            onlyName119 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1656 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1656 = "";
                                            }
                                            var30 = (onlyName119 : LocaleString).add(var1656);
                                        case BossRushStatueUnlock(_):
                                            onlyName120 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1665 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1665 = "";
                                            }
                                            var30 = (onlyName120 : LocaleString).add(var1665);
                                    }
                                    var24 = langT9.untranslated("{" + var30 + "@TA}");
                                } else {
                                    if (null == "Survival") {
                                        langT10 = Lang.t;
                                        kind16 = fromItem2.kind;
                                        switch (kind16) {
                                            case Weapon(_):
                                                onlyName121 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1684 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1684 = "";
                                                }
                                                var30 = (onlyName121 : LocaleString).add(var1684);
                                            case Active(_):
                                                onlyName122 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1693 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1693 = "";
                                                }
                                                var30 = (onlyName122 : LocaleString).add(var1693);
                                            case Talisman(_):
                                                onlyName123 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1702 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1702 = "";
                                                }
                                                var30 = (onlyName123 : LocaleString).add(var1702);
                                            case BagItem(_):
                                                onlyName124 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1711 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1711 = "";
                                                }
                                                var30 = (onlyName124 : LocaleString).add(var1711);
                                            case __D_Passive:
                                                var30 = "";
                                            case Consumable(_):
                                                onlyName125 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1721 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1721 = "";
                                                }
                                                var30 = (onlyName125 : LocaleString).add(var1721);
                                            case PreciousLoot(_):
                                                onlyName126 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1730 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1730 = "";
                                                }
                                                var30 = (onlyName126 : LocaleString).add(var1730);
                                            case Meta(_):
                                                onlyName127 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1739 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1739 = "";
                                                }
                                                var30 = (onlyName127 : LocaleString).add(var1739);
                                            case Perk(_):
                                                onlyName128 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1748 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1748 = "";
                                                }
                                                var30 = (onlyName128 : LocaleString).add(var1748);
                                            case Skin(_):
                                                onlyName129 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1757 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1757 = "";
                                                }
                                                var30 = (onlyName129 : LocaleString).add(var1757);
                                            case Head(_):
                                                onlyName130 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1766 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1766 = "";
                                                }
                                                var30 = (onlyName130 : LocaleString).add(var1766);
                                            case Aspect(_):
                                                onlyName131 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1775 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1775 = "";
                                                }
                                                var30 = (onlyName131 : LocaleString).add(var1775);
                                            case BossRushStatueUnlock(_):
                                                onlyName132 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1784 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1784 = "";
                                                }
                                                var30 = (onlyName132 : LocaleString).add(var1784);
                                        }
                                        var24 = langT10.untranslated("{" + var30 + "@SU}");
                                    } else {
                                        kind17 = fromItem2.kind;
                                        switch (kind17) {
                                            case Weapon(_):
                                                onlyName133 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1800 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1800 = "";
                                                }
                                                var24 = (onlyName133 : LocaleString).add(var1800);
                                            case Active(_):
                                                onlyName134 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1809 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1809 = "";
                                                }
                                                var24 = (onlyName134 : LocaleString).add(var1809);
                                            case Talisman(_):
                                                onlyName135 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1818 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1818 = "";
                                                }
                                                var24 = (onlyName135 : LocaleString).add(var1818);
                                            case BagItem(_):
                                                onlyName136 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1827 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1827 = "";
                                                }
                                                var24 = (onlyName136 : LocaleString).add(var1827);
                                            case __D_Passive:
                                                var24 = "";
                                            case Consumable(_):
                                                onlyName137 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1837 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1837 = "";
                                                }
                                                var24 = (onlyName137 : LocaleString).add(var1837);
                                            case PreciousLoot(_):
                                                onlyName138 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1846 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1846 = "";
                                                }
                                                var24 = (onlyName138 : LocaleString).add(var1846);
                                            case Meta(_):
                                                onlyName139 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1855 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1855 = "";
                                                }
                                                var24 = (onlyName139 : LocaleString).add(var1855);
                                            case Perk(_):
                                                onlyName140 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1864 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1864 = "";
                                                }
                                                var24 = (onlyName140 : LocaleString).add(var1864);
                                            case Skin(_):
                                                onlyName141 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1873 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1873 = "";
                                                }
                                                var24 = (onlyName141 : LocaleString).add(var1873);
                                            case Head(_):
                                                onlyName142 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1882 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1882 = "";
                                                }
                                                var24 = (onlyName142 : LocaleString).add(var1882);
                                            case Aspect(_):
                                                onlyName143 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1891 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1891 = "";
                                                }
                                                var24 = (onlyName143 : LocaleString).add(var1891);
                                            case BossRushStatueUnlock(_):
                                                onlyName144 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1900 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1900 = "";
                                                }
                                                var24 = (onlyName144 : LocaleString).add(var1900);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText2.set_text(var24);
                this.descText.set_text(GetText.inlineL113(Lang.t, "U35_INCOMPATIBLE_SKIN", null));
                if ((cast this.lockedSprite.getShader(Glitch) : Glitch) == null) {
                    (cast this.lockedSprite.addShader(this.glitchShader) : Glitch);
                }
                this.lockedSprite.set_visible(true);
            } else {
                nameText3 = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var1921 = null;
                } else {
                    var1921 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                fromItem3 = tool.InventItem.fromItem(var1921.id, null);
                var1935 = "Legendary";
                if (fromItem3.hasAffix("Legendary")) {
                    langT11 = Lang.t;
                    kind18 = fromItem3.kind;
                    switch (kind18) {
                        case Weapon(_):
                            onlyName145 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1946 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1946 = "";
                            }
                            var29 = (onlyName145 : LocaleString).add(var1946);
                        case Active(_):
                            onlyName146 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1955 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1955 = "";
                            }
                            var29 = (onlyName146 : LocaleString).add(var1955);
                        case Talisman(_):
                            onlyName147 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1964 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1964 = "";
                            }
                            var29 = (onlyName147 : LocaleString).add(var1964);
                        case BagItem(_):
                            onlyName148 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1973 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1973 = "";
                            }
                            var29 = (onlyName148 : LocaleString).add(var1973);
                        case __D_Passive:
                            var29 = "";
                        case Consumable(_):
                            onlyName149 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1983 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1983 = "";
                            }
                            var29 = (onlyName149 : LocaleString).add(var1983);
                        case PreciousLoot(_):
                            onlyName150 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1992 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1992 = "";
                            }
                            var29 = (onlyName150 : LocaleString).add(var1992);
                        case Meta(_):
                            onlyName151 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2001 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2001 = "";
                            }
                            var29 = (onlyName151 : LocaleString).add(var2001);
                        case Perk(_):
                            onlyName152 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2010 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2010 = "";
                            }
                            var29 = (onlyName152 : LocaleString).add(var2010);
                        case Skin(_):
                            onlyName153 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2019 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2019 = "";
                            }
                            var29 = (onlyName153 : LocaleString).add(var2019);
                        case Head(_):
                            onlyName154 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2028 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2028 = "";
                            }
                            var29 = (onlyName154 : LocaleString).add(var2028);
                        case Aspect(_):
                            onlyName155 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2037 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2037 = "";
                            }
                            var29 = (onlyName155 : LocaleString).add(var2037);
                        case BossRushStatueUnlock(_):
                            onlyName156 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2046 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2046 = "";
                            }
                            var29 = (onlyName156 : LocaleString).add(var2046);
                    }
                    var1935 = langT11.untranslated("{" + var29 + "@LE}");
                } else {
                    if (fromItem3.hasAffix("Colorless")) {
                        langT12 = Lang.t;
                        kind19 = fromItem3.kind;
                        switch (kind19) {
                            case Weapon(_):
                                onlyName157 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2065 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2065 = "";
                                }
                                var30 = (onlyName157 : LocaleString).add(var2065);
                            case Active(_):
                                onlyName158 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2074 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2074 = "";
                                }
                                var30 = (onlyName158 : LocaleString).add(var2074);
                            case Talisman(_):
                                onlyName159 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2083 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2083 = "";
                                }
                                var30 = (onlyName159 : LocaleString).add(var2083);
                            case BagItem(_):
                                onlyName160 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2092 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2092 = "";
                                }
                                var30 = (onlyName160 : LocaleString).add(var2092);
                            case __D_Passive:
                                var30 = "";
                            case Consumable(_):
                                onlyName161 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2102 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2102 = "";
                                }
                                var30 = (onlyName161 : LocaleString).add(var2102);
                            case PreciousLoot(_):
                                onlyName162 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2111 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2111 = "";
                                }
                                var30 = (onlyName162 : LocaleString).add(var2111);
                            case Meta(_):
                                onlyName163 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2120 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2120 = "";
                                }
                                var30 = (onlyName163 : LocaleString).add(var2120);
                            case Perk(_):
                                onlyName164 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2129 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2129 = "";
                                }
                                var30 = (onlyName164 : LocaleString).add(var2129);
                            case Skin(_):
                                onlyName165 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2138 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2138 = "";
                                }
                                var30 = (onlyName165 : LocaleString).add(var2138);
                            case Head(_):
                                onlyName166 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2147 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2147 = "";
                                }
                                var30 = (onlyName166 : LocaleString).add(var2147);
                            case Aspect(_):
                                onlyName167 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2156 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2156 = "";
                                }
                                var30 = (onlyName167 : LocaleString).add(var2156);
                            case BossRushStatueUnlock(_):
                                onlyName168 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2165 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2165 = "";
                                }
                                var30 = (onlyName168 : LocaleString).add(var2165);
                        }
                        var1935 = langT12.untranslated("{" + var30 + "@CL}");
                    } else {
                        if (null == null) {
                            if (fromItem3._itemData == null) {
                                dataItem5 = Data.item;
                                kind20 = fromItem3.kind;
                                switch (kind20) {
                                    case Weapon(var2178):
                                        var30 = var2178;
                                        var29 = var2178;
                                    case Active(var2179):
                                        var30 = var2179;
                                        var29 = var2179;
                                    case Talisman(var2180):
                                        var30 = var2180;
                                        var29 = var2180;
                                    case BagItem(var2181):
                                        var30 = var2181;
                                        var29 = var2181;
                                    case __D_Passive:
                                        var29 = null;
                                    case Consumable(var2183):
                                        var30 = var2183;
                                        var29 = var2183;
                                    case PreciousLoot(var2184):
                                        var30 = var2184;
                                        var29 = var2184;
                                    case Meta(var2185):
                                        var30 = var2185;
                                        var29 = var2185;
                                    case Perk(var2186):
                                        var30 = var2186;
                                        var29 = var2186;
                                    case Skin(var2187):
                                        var30 = var2187;
                                        var29 = var2187;
                                    case Head(var2188):
                                        var30 = var2188;
                                        var29 = var2188;
                                    case Aspect(var2189):
                                        var30 = var2189;
                                        var29 = var2189;
                                    case BossRushStatueUnlock(var2190):
                                        var30 = var2190;
                                        var29 = var2190;
                                }
                                fromItem3._itemData = dataItem5.byId.get(var29);
                            }
                            var210 = fromItem3._itemData.tier1 != null;
                        } else {
                            var210 = false;
                        }
                        if (var210) {
                            if (fromItem3._itemData == null) {
                                dataItem6 = Data.item;
                                kind21 = fromItem3.kind;
                                switch (kind21) {
                                    case Weapon(var2201):
                                        var30 = var2201;
                                        var29 = var2201;
                                    case Active(var2202):
                                        var30 = var2202;
                                        var29 = var2202;
                                    case Talisman(var2203):
                                        var30 = var2203;
                                        var29 = var2203;
                                    case BagItem(var2204):
                                        var30 = var2204;
                                        var29 = var2204;
                                    case __D_Passive:
                                        var29 = null;
                                    case Consumable(var2206):
                                        var30 = var2206;
                                        var29 = var2206;
                                    case PreciousLoot(var2207):
                                        var30 = var2207;
                                        var29 = var2207;
                                    case Meta(var2208):
                                        var30 = var2208;
                                        var29 = var2208;
                                    case Perk(var2209):
                                        var30 = var2209;
                                        var29 = var2209;
                                    case Skin(var2210):
                                        var30 = var2210;
                                        var29 = var2210;
                                    case Head(var2211):
                                        var30 = var2211;
                                        var29 = var2211;
                                    case Aspect(var2212):
                                        var30 = var2212;
                                        var29 = var2212;
                                    case BossRushStatueUnlock(var2213):
                                        var30 = var2213;
                                        var29 = var2213;
                                }
                                fromItem3._itemData = dataItem6.byId.get(var29);
                            }
                            tier13 = fromItem3._itemData.tier1;
                            if (fromItem3.hasAffix("Legendary")) {
                                langT13 = Lang.t;
                                kind22 = fromItem3.kind;
                                switch (kind22) {
                                    case Weapon(_):
                                        onlyName169 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2230 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2230 = "";
                                        }
                                        var31 = (onlyName169 : LocaleString).add(var2230);
                                    case Active(_):
                                        onlyName170 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2239 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2239 = "";
                                        }
                                        var31 = (onlyName170 : LocaleString).add(var2239);
                                    case Talisman(_):
                                        onlyName171 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2248 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2248 = "";
                                        }
                                        var31 = (onlyName171 : LocaleString).add(var2248);
                                    case BagItem(_):
                                        onlyName172 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2257 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2257 = "";
                                        }
                                        var31 = (onlyName172 : LocaleString).add(var2257);
                                    case __D_Passive:
                                        var31 = "";
                                    case Consumable(_):
                                        onlyName173 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2267 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2267 = "";
                                        }
                                        var31 = (onlyName173 : LocaleString).add(var2267);
                                    case PreciousLoot(_):
                                        onlyName174 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2276 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2276 = "";
                                        }
                                        var31 = (onlyName174 : LocaleString).add(var2276);
                                    case Meta(_):
                                        onlyName175 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2285 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2285 = "";
                                        }
                                        var31 = (onlyName175 : LocaleString).add(var2285);
                                    case Perk(_):
                                        onlyName176 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2294 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2294 = "";
                                        }
                                        var31 = (onlyName176 : LocaleString).add(var2294);
                                    case Skin(_):
                                        onlyName177 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2303 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2303 = "";
                                        }
                                        var31 = (onlyName177 : LocaleString).add(var2303);
                                    case Head(_):
                                        onlyName178 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2312 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2312 = "";
                                        }
                                        var31 = (onlyName178 : LocaleString).add(var2312);
                                    case Aspect(_):
                                        onlyName179 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2321 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2321 = "";
                                        }
                                        var31 = (onlyName179 : LocaleString).add(var2321);
                                    case BossRushStatueUnlock(_):
                                        onlyName180 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2330 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2330 = "";
                                        }
                                        var31 = (onlyName180 : LocaleString).add(var2330);
                                }
                                var1935 = langT13.untranslated("{" + var31 + "@LE}");
                            } else {
                                if (fromItem3.hasAffix("Colorless")) {
                                    langT14 = Lang.t;
                                    kind23 = fromItem3.kind;
                                    switch (kind23) {
                                        case Weapon(_):
                                            onlyName181 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2349 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2349 = "";
                                            }
                                            var31 = (onlyName181 : LocaleString).add(var2349);
                                        case Active(_):
                                            onlyName182 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2358 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2358 = "";
                                            }
                                            var31 = (onlyName182 : LocaleString).add(var2358);
                                        case Talisman(_):
                                            onlyName183 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2367 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2367 = "";
                                            }
                                            var31 = (onlyName183 : LocaleString).add(var2367);
                                        case BagItem(_):
                                            onlyName184 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2376 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2376 = "";
                                            }
                                            var31 = (onlyName184 : LocaleString).add(var2376);
                                        case __D_Passive:
                                            var31 = "";
                                        case Consumable(_):
                                            onlyName185 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2386 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2386 = "";
                                            }
                                            var31 = (onlyName185 : LocaleString).add(var2386);
                                        case PreciousLoot(_):
                                            onlyName186 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2395 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2395 = "";
                                            }
                                            var31 = (onlyName186 : LocaleString).add(var2395);
                                        case Meta(_):
                                            onlyName187 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2404 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2404 = "";
                                            }
                                            var31 = (onlyName187 : LocaleString).add(var2404);
                                        case Perk(_):
                                            onlyName188 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2413 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2413 = "";
                                            }
                                            var31 = (onlyName188 : LocaleString).add(var2413);
                                        case Skin(_):
                                            onlyName189 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2422 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2422 = "";
                                            }
                                            var31 = (onlyName189 : LocaleString).add(var2422);
                                        case Head(_):
                                            onlyName190 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2431 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2431 = "";
                                            }
                                            var31 = (onlyName190 : LocaleString).add(var2431);
                                        case Aspect(_):
                                            onlyName191 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2440 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2440 = "";
                                            }
                                            var31 = (onlyName191 : LocaleString).add(var2440);
                                        case BossRushStatueUnlock(_):
                                            onlyName192 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2449 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2449 = "";
                                            }
                                            var31 = (onlyName192 : LocaleString).add(var2449);
                                    }
                                    var1935 = langT14.untranslated("{" + var31 + "@CL}");
                                } else {
                                    if (tier13 == null) {
                                        if (fromItem3._itemData == null) {
                                            dataItem7 = Data.item;
                                            kind24 = fromItem3.kind;
                                            switch (kind24) {
                                                case Weapon(var2462):
                                                    var31 = var2462;
                                                    var30 = var2462;
                                                case Active(var2463):
                                                    var31 = var2463;
                                                    var30 = var2463;
                                                case Talisman(var2464):
                                                    var31 = var2464;
                                                    var30 = var2464;
                                                case BagItem(var2465):
                                                    var31 = var2465;
                                                    var30 = var2465;
                                                case __D_Passive:
                                                    var30 = null;
                                                case Consumable(var2467):
                                                    var31 = var2467;
                                                    var30 = var2467;
                                                case PreciousLoot(var2468):
                                                    var31 = var2468;
                                                    var30 = var2468;
                                                case Meta(var2469):
                                                    var31 = var2469;
                                                    var30 = var2469;
                                                case Perk(var2470):
                                                    var31 = var2470;
                                                    var30 = var2470;
                                                case Skin(var2471):
                                                    var31 = var2471;
                                                    var30 = var2471;
                                                case Head(var2472):
                                                    var31 = var2472;
                                                    var30 = var2472;
                                                case Aspect(var2473):
                                                    var31 = var2473;
                                                    var30 = var2473;
                                                case BossRushStatueUnlock(var2474):
                                                    var31 = var2474;
                                                    var30 = var2474;
                                            }
                                            fromItem3._itemData = dataItem7.byId.get(var30);
                                        }
                                        var236 = fromItem3._itemData.tier1 != null;
                                    } else {
                                        var236 = false;
                                    }
                                    if (var236) {
                                        if (fromItem3._itemData == null) {
                                            dataItem8 = Data.item;
                                            kind25 = fromItem3.kind;
                                            switch (kind25) {
                                                case Weapon(enumParam3490):
                                                    var30 = enumParam3490;
                                                case Active(enumParam3491):
                                                    var30 = enumParam3491;
                                                case Talisman(enumParam3492):
                                                    var30 = enumParam3492;
                                                case BagItem(enumParam3493):
                                                    var30 = enumParam3493;
                                                case __D_Passive:
                                                    var30 = null;
                                                case Consumable(enumParam3494):
                                                    var30 = enumParam3494;
                                                case PreciousLoot(enumParam3495):
                                                    var30 = enumParam3495;
                                                case Meta(enumParam3496):
                                                    var30 = enumParam3496;
                                                case Perk(enumParam3497):
                                                    var30 = enumParam3497;
                                                case Skin(enumParam3498):
                                                    var30 = enumParam3498;
                                                case Head(enumParam3499):
                                                    var30 = enumParam3499;
                                                case Aspect(enumParam3500):
                                                    var30 = enumParam3500;
                                                case BossRushStatueUnlock(enumParam3501):
                                                    var30 = enumParam3501;
                                            }
                                            fromItem3._itemData = dataItem8.byId.get(var30);
                                        }
                                        var1935 = fromItem3.getHtmlName(fromItem3._itemData.tier1);
                                    } else {
                                        if (tier13 == "Brutality") {
                                            langT15 = Lang.t;
                                            kind26 = fromItem3.kind;
                                            switch (kind26) {
                                                case Weapon(_):
                                                    onlyName193 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2516 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2516 = "";
                                                    }
                                                    var31 = (onlyName193 : LocaleString).add(var2516);
                                                case Active(_):
                                                    onlyName194 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2525 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2525 = "";
                                                    }
                                                    var31 = (onlyName194 : LocaleString).add(var2525);
                                                case Talisman(_):
                                                    onlyName195 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2534 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2534 = "";
                                                    }
                                                    var31 = (onlyName195 : LocaleString).add(var2534);
                                                case BagItem(_):
                                                    onlyName196 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2543 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2543 = "";
                                                    }
                                                    var31 = (onlyName196 : LocaleString).add(var2543);
                                                case __D_Passive:
                                                    var31 = "";
                                                case Consumable(_):
                                                    onlyName197 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2553 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2553 = "";
                                                    }
                                                    var31 = (onlyName197 : LocaleString).add(var2553);
                                                case PreciousLoot(_):
                                                    onlyName198 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2562 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2562 = "";
                                                    }
                                                    var31 = (onlyName198 : LocaleString).add(var2562);
                                                case Meta(_):
                                                    onlyName199 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2571 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2571 = "";
                                                    }
                                                    var31 = (onlyName199 : LocaleString).add(var2571);
                                                case Perk(_):
                                                    onlyName200 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2580 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2580 = "";
                                                    }
                                                    var31 = (onlyName200 : LocaleString).add(var2580);
                                                case Skin(_):
                                                    onlyName201 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2589 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2589 = "";
                                                    }
                                                    var31 = (onlyName201 : LocaleString).add(var2589);
                                                case Head(_):
                                                    onlyName202 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2598 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2598 = "";
                                                    }
                                                    var31 = (onlyName202 : LocaleString).add(var2598);
                                                case Aspect(_):
                                                    onlyName203 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2607 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2607 = "";
                                                    }
                                                    var31 = (onlyName203 : LocaleString).add(var2607);
                                                case BossRushStatueUnlock(_):
                                                    onlyName204 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2616 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2616 = "";
                                                    }
                                                    var31 = (onlyName204 : LocaleString).add(var2616);
                                            }
                                            var1935 = langT15.untranslated("{" + var31 + "@BR}");
                                        } else {
                                            if (tier13 == "Tactic") {
                                                langT16 = Lang.t;
                                                kind27 = fromItem3.kind;
                                                switch (kind27) {
                                                    case Weapon(_):
                                                        onlyName205 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2635 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2635 = "";
                                                        }
                                                        var31 = (onlyName205 : LocaleString).add(var2635);
                                                    case Active(_):
                                                        onlyName206 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2644 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2644 = "";
                                                        }
                                                        var31 = (onlyName206 : LocaleString).add(var2644);
                                                    case Talisman(_):
                                                        onlyName207 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2653 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2653 = "";
                                                        }
                                                        var31 = (onlyName207 : LocaleString).add(var2653);
                                                    case BagItem(_):
                                                        onlyName208 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2662 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2662 = "";
                                                        }
                                                        var31 = (onlyName208 : LocaleString).add(var2662);
                                                    case __D_Passive:
                                                        var31 = "";
                                                    case Consumable(_):
                                                        onlyName209 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2672 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2672 = "";
                                                        }
                                                        var31 = (onlyName209 : LocaleString).add(var2672);
                                                    case PreciousLoot(_):
                                                        onlyName210 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2681 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2681 = "";
                                                        }
                                                        var31 = (onlyName210 : LocaleString).add(var2681);
                                                    case Meta(_):
                                                        onlyName211 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2690 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2690 = "";
                                                        }
                                                        var31 = (onlyName211 : LocaleString).add(var2690);
                                                    case Perk(_):
                                                        onlyName212 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2699 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2699 = "";
                                                        }
                                                        var31 = (onlyName212 : LocaleString).add(var2699);
                                                    case Skin(_):
                                                        onlyName213 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2708 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2708 = "";
                                                        }
                                                        var31 = (onlyName213 : LocaleString).add(var2708);
                                                    case Head(_):
                                                        onlyName214 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2717 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2717 = "";
                                                        }
                                                        var31 = (onlyName214 : LocaleString).add(var2717);
                                                    case Aspect(_):
                                                        onlyName215 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2726 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2726 = "";
                                                        }
                                                        var31 = (onlyName215 : LocaleString).add(var2726);
                                                    case BossRushStatueUnlock(_):
                                                        onlyName216 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2735 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2735 = "";
                                                        }
                                                        var31 = (onlyName216 : LocaleString).add(var2735);
                                                }
                                                var1935 = langT16.untranslated("{" + var31 + "@TA}");
                                            } else {
                                                if (tier13 == "Survival") {
                                                    langT17 = Lang.t;
                                                    kind28 = fromItem3.kind;
                                                    switch (kind28) {
                                                        case Weapon(_):
                                                            onlyName217 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2754 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2754 = "";
                                                            }
                                                            var31 = (onlyName217 : LocaleString).add(var2754);
                                                        case Active(_):
                                                            onlyName218 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2763 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2763 = "";
                                                            }
                                                            var31 = (onlyName218 : LocaleString).add(var2763);
                                                        case Talisman(_):
                                                            onlyName219 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2772 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2772 = "";
                                                            }
                                                            var31 = (onlyName219 : LocaleString).add(var2772);
                                                        case BagItem(_):
                                                            onlyName220 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2781 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2781 = "";
                                                            }
                                                            var31 = (onlyName220 : LocaleString).add(var2781);
                                                        case __D_Passive:
                                                            var31 = "";
                                                        case Consumable(_):
                                                            onlyName221 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2791 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2791 = "";
                                                            }
                                                            var31 = (onlyName221 : LocaleString).add(var2791);
                                                        case PreciousLoot(_):
                                                            onlyName222 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2800 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2800 = "";
                                                            }
                                                            var31 = (onlyName222 : LocaleString).add(var2800);
                                                        case Meta(_):
                                                            onlyName223 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2809 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2809 = "";
                                                            }
                                                            var31 = (onlyName223 : LocaleString).add(var2809);
                                                        case Perk(_):
                                                            onlyName224 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2818 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2818 = "";
                                                            }
                                                            var31 = (onlyName224 : LocaleString).add(var2818);
                                                        case Skin(_):
                                                            onlyName225 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2827 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2827 = "";
                                                            }
                                                            var31 = (onlyName225 : LocaleString).add(var2827);
                                                        case Head(_):
                                                            onlyName226 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2836 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2836 = "";
                                                            }
                                                            var31 = (onlyName226 : LocaleString).add(var2836);
                                                        case Aspect(_):
                                                            onlyName227 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2845 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2845 = "";
                                                            }
                                                            var31 = (onlyName227 : LocaleString).add(var2845);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName228 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2854 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2854 = "";
                                                            }
                                                            var31 = (onlyName228 : LocaleString).add(var2854);
                                                    }
                                                    var1935 = langT17.untranslated("{" + var31 + "@SU}");
                                                } else {
                                                    kind29 = fromItem3.kind;
                                                    switch (kind29) {
                                                        case Weapon(_):
                                                            onlyName229 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2870 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2870 = "";
                                                            }
                                                            var1935 = (onlyName229 : LocaleString).add(var2870);
                                                        case Active(_):
                                                            onlyName230 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2879 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2879 = "";
                                                            }
                                                            var1935 = (onlyName230 : LocaleString).add(var2879);
                                                        case Talisman(_):
                                                            onlyName231 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2888 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2888 = "";
                                                            }
                                                            var1935 = (onlyName231 : LocaleString).add(var2888);
                                                        case BagItem(_):
                                                            onlyName232 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2897 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2897 = "";
                                                            }
                                                            var1935 = (onlyName232 : LocaleString).add(var2897);
                                                        case __D_Passive:
                                                            var1935 = "";
                                                        case Consumable(_):
                                                            onlyName233 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2907 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2907 = "";
                                                            }
                                                            var1935 = (onlyName233 : LocaleString).add(var2907);
                                                        case PreciousLoot(_):
                                                            onlyName234 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2916 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2916 = "";
                                                            }
                                                            var1935 = (onlyName234 : LocaleString).add(var2916);
                                                        case Meta(_):
                                                            onlyName235 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2925 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2925 = "";
                                                            }
                                                            var1935 = (onlyName235 : LocaleString).add(var2925);
                                                        case Perk(_):
                                                            onlyName236 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2934 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2934 = "";
                                                            }
                                                            var1935 = (onlyName236 : LocaleString).add(var2934);
                                                        case Skin(_):
                                                            onlyName237 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2943 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2943 = "";
                                                            }
                                                            var1935 = (onlyName237 : LocaleString).add(var2943);
                                                        case Head(_):
                                                            onlyName238 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2952 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2952 = "";
                                                            }
                                                            var1935 = (onlyName238 : LocaleString).add(var2952);
                                                        case Aspect(_):
                                                            onlyName239 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2961 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2961 = "";
                                                            }
                                                            var1935 = (onlyName239 : LocaleString).add(var2961);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName240 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2970 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2970 = "";
                                                            }
                                                            var1935 = (onlyName240 : LocaleString).add(var2970);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (null == "Brutality") {
                                langT18 = Lang.t;
                                kind30 = fromItem3.kind;
                                switch (kind30) {
                                    case Weapon(_):
                                        onlyName241 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2984 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2984 = "";
                                        }
                                        var30 = (onlyName241 : LocaleString).add(var2984);
                                    case Active(_):
                                        onlyName242 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2993 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2993 = "";
                                        }
                                        var30 = (onlyName242 : LocaleString).add(var2993);
                                    case Talisman(_):
                                        onlyName243 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3002 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3002 = "";
                                        }
                                        var30 = (onlyName243 : LocaleString).add(var3002);
                                    case BagItem(_):
                                        onlyName244 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3011 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3011 = "";
                                        }
                                        var30 = (onlyName244 : LocaleString).add(var3011);
                                    case __D_Passive:
                                        var30 = "";
                                    case Consumable(_):
                                        onlyName245 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3021 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3021 = "";
                                        }
                                        var30 = (onlyName245 : LocaleString).add(var3021);
                                    case PreciousLoot(_):
                                        onlyName246 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3030 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3030 = "";
                                        }
                                        var30 = (onlyName246 : LocaleString).add(var3030);
                                    case Meta(_):
                                        onlyName247 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3039 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3039 = "";
                                        }
                                        var30 = (onlyName247 : LocaleString).add(var3039);
                                    case Perk(_):
                                        onlyName248 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3048 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3048 = "";
                                        }
                                        var30 = (onlyName248 : LocaleString).add(var3048);
                                    case Skin(_):
                                        onlyName249 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3057 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3057 = "";
                                        }
                                        var30 = (onlyName249 : LocaleString).add(var3057);
                                    case Head(_):
                                        onlyName250 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3066 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3066 = "";
                                        }
                                        var30 = (onlyName250 : LocaleString).add(var3066);
                                    case Aspect(_):
                                        onlyName251 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3075 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3075 = "";
                                        }
                                        var30 = (onlyName251 : LocaleString).add(var3075);
                                    case BossRushStatueUnlock(_):
                                        onlyName252 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3084 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3084 = "";
                                        }
                                        var30 = (onlyName252 : LocaleString).add(var3084);
                                }
                                var1935 = langT18.untranslated("{" + var30 + "@BR}");
                            } else {
                                if (null == "Tactic") {
                                    langT19 = Lang.t;
                                    kind31 = fromItem3.kind;
                                    switch (kind31) {
                                        case Weapon(_):
                                            onlyName253 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3103 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3103 = "";
                                            }
                                            var30 = (onlyName253 : LocaleString).add(var3103);
                                        case Active(_):
                                            onlyName254 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3112 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3112 = "";
                                            }
                                            var30 = (onlyName254 : LocaleString).add(var3112);
                                        case Talisman(_):
                                            onlyName255 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3121 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3121 = "";
                                            }
                                            var30 = (onlyName255 : LocaleString).add(var3121);
                                        case BagItem(_):
                                            onlyName256 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3130 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3130 = "";
                                            }
                                            var30 = (onlyName256 : LocaleString).add(var3130);
                                        case __D_Passive:
                                            var30 = "";
                                        case Consumable(_):
                                            onlyName257 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3140 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3140 = "";
                                            }
                                            var30 = (onlyName257 : LocaleString).add(var3140);
                                        case PreciousLoot(_):
                                            onlyName258 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3149 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3149 = "";
                                            }
                                            var30 = (onlyName258 : LocaleString).add(var3149);
                                        case Meta(_):
                                            onlyName259 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3158 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3158 = "";
                                            }
                                            var30 = (onlyName259 : LocaleString).add(var3158);
                                        case Perk(_):
                                            onlyName260 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3167 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3167 = "";
                                            }
                                            var30 = (onlyName260 : LocaleString).add(var3167);
                                        case Skin(_):
                                            onlyName261 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3176 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3176 = "";
                                            }
                                            var30 = (onlyName261 : LocaleString).add(var3176);
                                        case Head(_):
                                            onlyName262 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3185 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3185 = "";
                                            }
                                            var30 = (onlyName262 : LocaleString).add(var3185);
                                        case Aspect(_):
                                            onlyName263 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3194 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3194 = "";
                                            }
                                            var30 = (onlyName263 : LocaleString).add(var3194);
                                        case BossRushStatueUnlock(_):
                                            onlyName264 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3203 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3203 = "";
                                            }
                                            var30 = (onlyName264 : LocaleString).add(var3203);
                                    }
                                    var1935 = langT19.untranslated("{" + var30 + "@TA}");
                                } else {
                                    if (null == "Survival") {
                                        langT20 = Lang.t;
                                        kind32 = fromItem3.kind;
                                        switch (kind32) {
                                            case Weapon(_):
                                                onlyName265 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3222 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3222 = "";
                                                }
                                                var30 = (onlyName265 : LocaleString).add(var3222);
                                            case Active(_):
                                                onlyName266 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3231 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3231 = "";
                                                }
                                                var30 = (onlyName266 : LocaleString).add(var3231);
                                            case Talisman(_):
                                                onlyName267 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3240 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3240 = "";
                                                }
                                                var30 = (onlyName267 : LocaleString).add(var3240);
                                            case BagItem(_):
                                                onlyName268 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3249 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3249 = "";
                                                }
                                                var30 = (onlyName268 : LocaleString).add(var3249);
                                            case __D_Passive:
                                                var30 = "";
                                            case Consumable(_):
                                                onlyName269 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3259 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3259 = "";
                                                }
                                                var30 = (onlyName269 : LocaleString).add(var3259);
                                            case PreciousLoot(_):
                                                onlyName270 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3268 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3268 = "";
                                                }
                                                var30 = (onlyName270 : LocaleString).add(var3268);
                                            case Meta(_):
                                                onlyName271 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3277 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3277 = "";
                                                }
                                                var30 = (onlyName271 : LocaleString).add(var3277);
                                            case Perk(_):
                                                onlyName272 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3286 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3286 = "";
                                                }
                                                var30 = (onlyName272 : LocaleString).add(var3286);
                                            case Skin(_):
                                                onlyName273 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3295 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3295 = "";
                                                }
                                                var30 = (onlyName273 : LocaleString).add(var3295);
                                            case Head(_):
                                                onlyName274 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3304 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3304 = "";
                                                }
                                                var30 = (onlyName274 : LocaleString).add(var3304);
                                            case Aspect(_):
                                                onlyName275 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3313 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3313 = "";
                                                }
                                                var30 = (onlyName275 : LocaleString).add(var3313);
                                            case BossRushStatueUnlock(_):
                                                onlyName276 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3322 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3322 = "";
                                                }
                                                var30 = (onlyName276 : LocaleString).add(var3322);
                                        }
                                        var1935 = langT20.untranslated("{" + var30 + "@SU}");
                                    } else {
                                        kind33 = fromItem3.kind;
                                        switch (kind33) {
                                            case Weapon(_):
                                                onlyName277 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3338 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3338 = "";
                                                }
                                                var1935 = (onlyName277 : LocaleString).add(var3338);
                                            case Active(_):
                                                onlyName278 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3347 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3347 = "";
                                                }
                                                var1935 = (onlyName278 : LocaleString).add(var3347);
                                            case Talisman(_):
                                                onlyName279 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3356 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3356 = "";
                                                }
                                                var1935 = (onlyName279 : LocaleString).add(var3356);
                                            case BagItem(_):
                                                onlyName280 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3365 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3365 = "";
                                                }
                                                var1935 = (onlyName280 : LocaleString).add(var3365);
                                            case __D_Passive:
                                                var1935 = "";
                                            case Consumable(_):
                                                onlyName281 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3375 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3375 = "";
                                                }
                                                var1935 = (onlyName281 : LocaleString).add(var3375);
                                            case PreciousLoot(_):
                                                onlyName282 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3384 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3384 = "";
                                                }
                                                var1935 = (onlyName282 : LocaleString).add(var3384);
                                            case Meta(_):
                                                onlyName283 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3393 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3393 = "";
                                                }
                                                var1935 = (onlyName283 : LocaleString).add(var3393);
                                            case Perk(_):
                                                onlyName284 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3402 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3402 = "";
                                                }
                                                var1935 = (onlyName284 : LocaleString).add(var3402);
                                            case Skin(_):
                                                onlyName285 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3411 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3411 = "";
                                                }
                                                var1935 = (onlyName285 : LocaleString).add(var3411);
                                            case Head(_):
                                                onlyName286 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3420 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3420 = "";
                                                }
                                                var1935 = (onlyName286 : LocaleString).add(var3420);
                                            case Aspect(_):
                                                onlyName287 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3429 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3429 = "";
                                                }
                                                var1935 = (onlyName287 : LocaleString).add(var3429);
                                            case BossRushStatueUnlock(_):
                                                onlyName288 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3438 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3438 = "";
                                                }
                                                var1935 = (onlyName288 : LocaleString).add(var3438);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText3.set_text(var1935);
                descText2 = this.descText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var3446 = null;
                } else {
                    var3446 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                descText2.set_text(tool.InventItem.fromItem(var3446.id, null).getGameplayDesc(null));
                this.lockedSprite.set_visible(false);
            }
        }
        if (super.getEntryAt(this.curX, this.curY) == null) {
            var3466 = null;
        } else {
            var3466 = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        this.heroHead.heroHasHead = var3466.showHead;
        this.updateTextsPosition();
    }

    public override function getTitleText(): String {
        return GetText.inlineL113(Lang.t, "Sélectionnez votre style", null);
    }

    public override function onResize(): Void {
        super.onResize();
        var rightFlowWid2: Float = this.rightFlowWid;
        this.rightFlow.set_minWidth(this.rightFlow.set_maxWidth(Std.int(this.get_pixelScale() * rightFlowWid2)));
        var rightFlowHei2: Float = this.rightFlowHei;
        this.rightFlow.set_minHeight(this.rightFlow.set_maxHeight(Std.int(this.get_pixelScale() * rightFlowHei2)));
        this.rightFlow.reflow();
        this.mainFlow.reflow();
        var mainFlow2: h2d.Flow = this.mainFlow;
        var var46: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var46 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var46 = hxd.Window.getInstance().get_width();
        }
        var var51: Float = var46 / 2.0 - this.mainFlow.get_outerWidth() / 2.0;
        var var56: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var56 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var56 = hxd.Window.getInstance().get_height();
        }
        var var65: Float = var56 / 2.0 - this.mainFlow.get_outerHeight() / 2.0;
        mainFlow2.posChanged = true;
        mainFlow2.x = var51;
        mainFlow2.posChanged = true;
        mainFlow2.y = var65;
        var globalRightFlow: h2d.col.Point = Main.ME.localToGlobal(this.rightFlow);
        var globalRightFlowCenterX: Float = globalRightFlow.x + this.rightFlow.get_outerWidth() / 2.0;
        var globalRightFlowCenterY: Float = globalRightFlow.y + this.rightFlow.get_outerHeight() / 2.0;
        var skinContainer2: h2d.Object<Dynamic> = this.skinContainer;
        var pixelScale: Float = this.get_pixelScale();
        skinContainer2.posChanged = true;
        skinContainer2.scaleX = pixelScale;
        skinContainer2.posChanged = true;
        skinContainer2.scaleY = pixelScale;
        var skinContainer3: h2d.Object<Dynamic> = this.skinContainer;
        skinContainer3.posChanged = true;
        skinContainer3.x = globalRightFlowCenterX;
        var skinContainer4: h2d.Object<Dynamic> = this.skinContainer;
        var var92: Float = globalRightFlowCenterY + Std.int(this.get_pixelScale() * 26.0);
        skinContainer4.posChanged = true;
        skinContainer4.y = var92;
        this.updateTextsPosition(true);
    }

    public function updateTextsPosition(resize: Bool = false): Void {
        var globalRightFlow: h2d.col.Point = Main.ME.localToGlobal(this.rightFlow);
        var globalRightFlowCenterX: Float = globalRightFlow.x + this.rightFlow.get_outerWidth() / 2.0;
        var globalRightFlowCenterY: Float = globalRightFlow.y + this.rightFlow.get_outerHeight() / 2.0;
        if (resize) {
            this.nameText.onResize();
            this.descText.onResize();
            var nameText2: Text = this.nameText;
            var descText2: Text = this.descText;
            var var42: Float = this.rightFlow.get_innerWidth() - Std.int(this.get_pixelScale() * 10.0);
            descText2.maxWidthWanted = var42;
            descText2.onResize();
            nameText2.maxWidthWanted = var42;
            nameText2.onResize();
        }
        var nameText3: Text = this.nameText;
        var nameText4: Text = this.nameText;
        var var51: Float = globalRightFlowCenterX - Std.int(nameText4.get_textWidth() * nameText4.scaleX) / 2.0;
        var var57: Float = globalRightFlow.y + Std.int(this.get_pixelScale() * 10.0);
        nameText3.posChanged = true;
        nameText3.x = var51;
        nameText3.posChanged = true;
        nameText3.y = var57;
        var descText4: Text = this.descText;
        var descText5: Text = this.descText;
        var var69: Float = globalRightFlowCenterX - Std.int(descText5.get_textWidth() * descText5.scaleX) / 2.0;
        var var74: Float = globalRightFlow.y + this.rightFlow.get_innerHeight();
        var descText3: Text = this.descText;
        var var86: Float = var74 - Std.int(descText3.get_textHeight() * descText3.scaleY) - Std.int(this.get_pixelScale() * 10.0);
        descText4.posChanged = true;
        descText4.x = var69;
        descText4.posChanged = true;
        descText4.y = var86;
    }

    public override function onValidate(): Void {
        var curSkin: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        if (super.getEntryAt(this.curX, this.curY) == null) {
            curSkin = null;
        } else {
            curSkin = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem(curSkin.id)) {
            if (this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                return;
            }
            this.userSkin = curSkin.id;
            super.onValidate();
        }
    }

    public override function close(): Void {
        if (this.userSkin != pr.Game.ME.user.heroSkin) {
            pr.Game.ME.hero.applySkin(this.userSkin);
        }
        if (this.skinner != null) {
            this.skinner.onCloseUI();
        }
        super.close();
    }

    public function getHeadX(): Float {
        var var2: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        if (super.getEntryAt(this.curX, this.curY) == null) {
            var2 = null;
        } else {
            var2 = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        var heroSpr: HSprite;
        if (var2 != null) {
            var userItemMeta: tool.ItemMetaManager = pr.Game.ME.user.itemMeta;
            var var31: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
            if (super.getEntryAt(this.curX, this.curY) == null) {
                var31 = null;
            } else {
                var31 = this.skins[super.getEntryAt(this.curX, this.curY).i];
            }
            var hasUnlockedItem2: Bool = userItemMeta.hasUnlockedItem(var31.id);
            if (hasUnlockedItem2 && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var var48: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var48 = null;
                } else {
                    var48 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                heroSpr = var48.spr;
            } else {
                heroSpr = this.lockedSprite;
            }
        } else {
            heroSpr = this.lockedSprite;
        }
        var trackName: String = heroSpr.groupName;
        var exists2: Bool = this.animationTracks.exists(trackName);
        if (!exists2) {
            trackName = "beheaded_idle";
        }
        var v: Float = heroSpr.x - heroSpr.frameData.realWid * heroSpr.pivot.centerFactorX * heroSpr.scaleX;
        var b: Array<Int> = (this.animationTracks.get(trackName) : haxe.ds.StringMap<Dynamic>).get("headBone");
        if (b == null) {
            return 0.0;
        }
        v += (b : tool.AnimationTrack.AnimationTrack).x(heroSpr.frame);
        return v;
    }

    public function getHeadY(): Float {
        var var2: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        if (super.getEntryAt(this.curX, this.curY) == null) {
            var2 = null;
        } else {
            var2 = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        var heroSpr: HSprite;
        if (var2 != null) {
            var userItemMeta: tool.ItemMetaManager = pr.Game.ME.user.itemMeta;
            var var31: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
            if (super.getEntryAt(this.curX, this.curY) == null) {
                var31 = null;
            } else {
                var31 = this.skins[super.getEntryAt(this.curX, this.curY).i];
            }
            var hasUnlockedItem2: Bool = userItemMeta.hasUnlockedItem(var31.id);
            if (hasUnlockedItem2 && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var var48: { var id: String; var incompatibleHeads: Array<Dynamic>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var48 = null;
                } else {
                    var48 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                heroSpr = var48.spr;
            } else {
                heroSpr = this.lockedSprite;
            }
        } else {
            heroSpr = this.lockedSprite;
        }
        var trackName: String = heroSpr.groupName;
        var exists2: Bool = this.animationTracks.exists(trackName);
        if (!exists2) {
            trackName = "beheaded_idle";
        }
        var v: Float = heroSpr.y - heroSpr.frameData.realHei * heroSpr.pivot.centerFactorY;
        var b: Array<Int> = (this.animationTracks.get(trackName) : haxe.ds.StringMap<Dynamic>).get("headBone");
        if (b == null) {
            return 0.0;
        }
        v += (b : tool.AnimationTrack.AnimationTrack).y(heroSpr.frame);
        return v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.heroHead != null) {
            this.heroHead.setForcedPos(this.getHeadX(), this.getHeadY());
            this.heroHead.updateHeadFx(this.ftime);
            this.heroHead.postUpdate();
        }
    }
}
