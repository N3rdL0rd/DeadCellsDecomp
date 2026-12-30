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
    public var skins: Array<{ var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; }>;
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
        var self = this;
        var spr: HSprite;
        var incompatibleHeads: Array<String>;
        this.skins = ([] : Array<{ var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; }>);
        var i: Int = 0;
        this.skinContainer = new h2d.Object<Dynamic>(this.root);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/heroSkins_tracks.json"));
        var get2: SpriteLib = Assets.lib.get("atlas/heroSkins.atlas");
        var var16: Null<Float> = 0.5;
        var var17: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var skinContainer2: h2d.Object<Dynamic> = this.skinContainer;
        if (var17 == null) {
            var17 = 0.0;
        }
        if (var16 == null) {
            var16 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "beheaded_idle", 0);
        if (skinContainer2 != null) {
            skinContainer2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var16, Float);
        pivot2.centerFactorY = cast(var17, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.lockedSprite = hSprite;
        this.lockedSprite.get_anim().play("beheaded_idle", null, null).loop(null);
        this.lockedSprite.get_anim().genSpeed = 0.5;
        (cast this.lockedSprite.addShader(new GradientHiLo(0, 0, null)) : GradientHiLo);
        this.lockedSprite.set_visible(false);
        var noiseTex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbNoise.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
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
            var owner2667 = lockedSprite2.pivot;
            if (!owner2667.isUndefined && !owner2667.usingFactor) {
                var50.x = -Std.int(lockedSprite2.pivot.coordX + realX2);
                var50.y = -Std.int(lockedSprite2.pivot.coordY + realY2);
            } else {
                var owner2951 = lockedSprite2.pivot;
                if (!owner2951.isUndefined && owner2951.usingFactor) {
                    var50.x = -Std.int(realWid2 * lockedSprite2.pivot.centerFactorX + realX2);
                    var50.y = -Std.int(realHei2 * lockedSprite2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = lockedSprite2.rawTile.width;
            var rawTileHeight: Float = lockedSprite2.rawTile.height;
            var50 = new h2d.col.IPoint();
            var pivotC = lockedSprite2.pivot;
            if (!pivotC.isUndefined && !pivotC.usingFactor) {
                var50.x = -Std.int(lockedSprite2.pivot.coordX);
                var50.y = -Std.int(lockedSprite2.pivot.coordY);
            } else {
                var pivotF = lockedSprite2.pivot;
                if (!pivotF.isUndefined && pivotF.usingFactor) {
                    var50.x = -Std.int(rawTileWidth * lockedSprite2.pivot.centerFactorX);
                    var50.y = -Std.int(rawTileHeight * lockedSprite2.pivot.centerFactorY);
                }
            }
        }
        lockedSprite2.rawTile.dx = var50.x;
        lockedSprite2.rawTile.dy = var50.y;
        this.glitchShader = new Glitch(lockedSprite2.rawTile.innerTex, noiseTex);
        var var200: Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }> = ([] : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>);
        for (var65 in (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>)) {
            var skinDef: Data.Skin = cast var65;
            if (var65.group == self.group && !ItemTools.hasTag(cast skinDef.item, "NotRealItem")) {
                var200.push(var65);
            }
        }
        var availableSkins: Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }> = var200;
        for (s in availableSkins) {
            spr = null;
            var var71: pr.Game;
            var71 = pr.Game.ME;
            if (var71.user.itemMeta.hasUnlockedItem(s.item)) {
                var get3: SpriteLib;
                get3 = Assets.lib.get("atlas/heroSkins.atlas");
                var var219: Null<Float>;
                var219 = 0.5;
                var var73: Null<Float>;
                var73 = 0.5;
                var zzSmooth1: Null<Bool> = null;
                var skinContainer3: h2d.Object<Dynamic>;
                skinContainer3 = this.skinContainer;
                if (var73 == null) {
                    var73 = 0.0;
                }
                if (var219 == null) {
                    var219 = 0.0;
                }
                var hSprite2: HSprite;
                hSprite2 = new HSprite(get3, s.model + "_idle", 0);
                if (skinContainer3 != null) {
                    skinContainer3.addChild(hSprite2);
                }
                var pivot3: SpritePivot;
                pivot3 = hSprite2.pivot;
                pivot3.centerFactorX = cast(var219, Float);
                pivot3.centerFactorY = cast(var73, Float);
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (zzSmooth1 != null) {
                    hSprite2.smooth = zzSmooth1;
                }
                spr = hSprite2;
                spr.get_anim().play(s.model + "_idle", null, null).loop(null);
                spr.get_anim().genSpeed = 0.5;
                (cast spr.addShader(new DirLighted()) : DirLighted);
                var normalMap: h3d.mat.Texture;
                normalMap = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/heroSkins0_n.png", hxd.res.Image); }) : hxd.res.Image));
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
        if (spr != null && spr.frameData != null && spr.lib != null) {
            var curPage: Int = spr.frameData.page;
            if (normalShader != null) {
                var normal = spr.lib.getNormalMapFromSprite(spr);
                normalShader.texture__ = normal;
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
        var skins2: Array<{ var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; }> = cast this.skins;
        skins2.sort((((a, b) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1)) == null ? null : (a, b) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1)));
        super.initEntries(this.skins.length);
        for (i in 0...this.skins.length) {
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
        var heroHeadSkin: String = Main.ME.user.heroHeadSkin;
        if (heroHeadSkin == null) {
            return false;
        }
        var var25 = this.skins[i];
        var heads: Array<String> = cast var25.incompatibleHeads;
        var var10: Int = -1;
        var var20: Int = -1;
        for (var6 in heads) {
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
        var var2: HSprite;
        var var3: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]);
        if (var3 != null) {
            var2 = pr.Game.ME.user.itemMeta.hasUnlockedItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id) && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i) ? (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).spr : this.lockedSprite;
        } else {
            var2 = this.lockedSprite;
        }
        if (var2 != null) {
            var var53: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]);
            var var85: HSprite;
            if (var53 != null) {
                var85 = pr.Game.ME.user.itemMeta.hasUnlockedItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id) && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i) ? (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).spr : this.lockedSprite;
            } else {
                var85 = this.lockedSprite;
            }
            var85.set_visible(false);
        }
    }

    public override function updateRightFlow(): Void {
        var var1921: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var var3446: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var var3466: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var var3: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        if (super.getEntryAt(this.curX, this.curY) == null) {
            var3 = null;
        } else {
            var3 = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        var var2: HSprite;
        if (var3 != null) {
            var hasUnlockedItem2 = pr.Game.ME.user.itemMeta.hasUnlockedItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id);
            if (!hasUnlockedItem2 || this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var2 = this.lockedSprite;
            } else {
                var var357: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var357 = null;
                } else {
                    var357 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var2 = var357.spr;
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
            var var29: String;
            var var30: String;
            var var31: String;
            if (this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var nameText2: Text = this.nameText;
                var var397: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var397 = null;
                } else {
                    var397 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem2: tool.InventItem = tool.InventItem.fromItem(var397.id, null);
                var tier:String = null;
                var rpShortName = false;
                var var24: String;
                if (fromItem2.hasAffix("Legendary")) {
                    var langT: GetText = Lang.t;
                    var kind2: tool.InventItemKind = fromItem2.kind;
                    switch (kind2) {
                        case Weapon(_):
                            var onlyName: String = fromItem2.getOnlyName(rpShortName);
                            if (fromItem2.hasLevels()) {
                                var29 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var29 = "";
                            }
                            var29 = (onlyName : LocaleString).add(var29);
                        case Active(_):
                            var onlyName2: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName2 : LocaleString).add(suffixText);
                        case Talisman(_):
                            var onlyName3: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName3 : LocaleString).add(suffixText);
                        case BagItem(_):
                            var onlyName4: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName4 : LocaleString).add(suffixText);
                        case __D_Passive:
                            var29 = "";
                        case Consumable(_):
                            var onlyName5: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName5 : LocaleString).add(suffixText);
                        case PreciousLoot(_):
                            var onlyName6: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName6 : LocaleString).add(suffixText);
                        case Meta(_):
                            var onlyName7: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName7 : LocaleString).add(suffixText);
                        case Perk(_):
                            var onlyName8: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName8 : LocaleString).add(suffixText);
                        case Skin(_):
                            var onlyName9: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName9 : LocaleString).add(suffixText);
                        case Head(_):
                            var onlyName10: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName10 : LocaleString).add(suffixText);
                        case Aspect(_):
                            var onlyName11: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName11 : LocaleString).add(suffixText);
                        case BossRushStatueUnlock(_):
                            var onlyName12: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName12 : LocaleString).add(suffixText);
                    }
                    var24 = langT.untranslated("{" + var29 + "@LE}");
                } else {
                    if (fromItem2.hasAffix("Colorless")) {
                        var langT2: GetText = Lang.t;
                        var kind3: tool.InventItemKind = fromItem2.kind;
                        switch (kind3) {
                            case Weapon(_):
                                var onlyName13: String = fromItem2.getOnlyName(rpShortName);
                                if (fromItem2.hasLevels()) {
                                    var30 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var30 = "";
                                }
                                var30 = (onlyName13 : LocaleString).add(var30);
                            case Active(_):
                                var onlyName14: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName14 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName15: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName15 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName16: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName16 : LocaleString).add(suffixText);
                            case __D_Passive:
                                var30 = "";
                            case Consumable(_):
                                var onlyName17: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName17 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName18: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName18 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName19: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName19 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName20: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName20 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName21: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName21 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName22: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName22 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName23: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName23 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName24: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName24 : LocaleString).add(suffixText);
                        }
                        var24 = langT2.untranslated("{" + var30 + "@CL}");
                    } else {
                        var var62: Bool;
                        if (tier == null) {
                            if (fromItem2._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind4: tool.InventItemKind = fromItem2.kind;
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
                            var62 = fromItem2._itemData.tier1 != (var29 = null);
                        } else {
                            var62 = false;
                        }
                        if (var62) {
                            if (fromItem2._itemData == null) {
                                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = fromItem2.kind;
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
                            var tier12: String = fromItem2._itemData.tier1;
                            var deepShort = false;
                            if (fromItem2.hasAffix("Legendary")) {
                                var langT3: GetText = Lang.t;
                                var kind6: tool.InventItemKind = fromItem2.kind;
                                switch (kind6) {
                                    case Weapon(_):
                                        var onlyName25: String = fromItem2.getOnlyName(deepShort);
                                        if (fromItem2.hasLevels()) {
                                            var31 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var31 = "";
                                        }
                                        var31 = (onlyName25 : LocaleString).add(var31);
                                    case Active(_):
                                        var onlyName26: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName26 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName27: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName27 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName28: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName28 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var31 = "";
                                    case Consumable(_):
                                        var onlyName29: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName29 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName30: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName30 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName31: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName31 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName32: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName32 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName33: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName33 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName34: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName34 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName35: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName35 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName36: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName36 : LocaleString).add(suffixText);
                                }
                                var24 = langT3.untranslated("{" + var31 + "@LE}");
                            } else {
                                if (fromItem2.hasAffix("Colorless")) {
                                    var langT4: GetText = Lang.t;
                                    var kind7: tool.InventItemKind = fromItem2.kind;
                                    switch (kind7) {
                                        case Weapon(_):
                                            var onlyName37: String = fromItem2.getOnlyName(deepShort);
                                            if (fromItem2.hasLevels()) {
                                                var31 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var31 = "";
                                            }
                                            var31 = (onlyName37 : LocaleString).add(var31);
                                        case Active(_):
                                            var onlyName38: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName38 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName39: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName39 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName40: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName40 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var31 = "";
                                        case Consumable(_):
                                            var onlyName41: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName41 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName42: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName42 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName43: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName43 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName44: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName44 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName45: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName45 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName46: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName46 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName47: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName47 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName48: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName48 : LocaleString).add(suffixText);
                                    }
                                    var24 = langT4.untranslated("{" + var31 + "@CL}");
                                } else {
                                    var var89: Bool;
                                    if (tier12 == null) {
                                        if (fromItem2._itemData == null) {
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind8: tool.InventItemKind = fromItem2.kind;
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
                                        var89 = fromItem2._itemData.tier1 != (var30 = null);
                                    } else {
                                        var89 = false;
                                    }
                                    if (var89) {
                                        if (fromItem2._itemData == null) {
                                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind9: tool.InventItemKind = fromItem2.kind;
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
                                            var langT5: GetText = Lang.t;
                                            var kind10: tool.InventItemKind = fromItem2.kind;
                                            switch (kind10) {
                                                case Weapon(_):
                                                    var onlyName49: String = fromItem2.getOnlyName(deepShort);
                                                    if (fromItem2.hasLevels()) {
                                                        var31 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var31 = "";
                                                    }
                                                    var31 = (onlyName49 : LocaleString).add(var31);
                                                case Active(_):
                                                    var onlyName50: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName50 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName51: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName51 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName52: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName52 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    var31 = "";
                                                case Consumable(_):
                                                    var onlyName53: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName53 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName54: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName54 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName55: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName55 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName56: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName56 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName57: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName57 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName58: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName58 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName59: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName59 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName60: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName60 : LocaleString).add(suffixText);
                                            }
                                            var24 = langT5.untranslated("{" + var31 + "@BR}");
                                        } else {
                                            if (tier12 == "Tactic") {
                                                var langT6: GetText = Lang.t;
                                                var kind11: tool.InventItemKind = fromItem2.kind;
                                                switch (kind11) {
                                                    case Weapon(_):
                                                        var onlyName61: String = fromItem2.getOnlyName(deepShort);
                                                        if (fromItem2.hasLevels()) {
                                                            var31 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var31 = "";
                                                        }
                                                        var31 = (onlyName61 : LocaleString).add(var31);
                                                    case Active(_):
                                                        var onlyName62: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName62 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var onlyName63: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName63 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var onlyName64: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName64 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        var31 = "";
                                                    case Consumable(_):
                                                        var onlyName65: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName65 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var onlyName66: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName66 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var onlyName67: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName67 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var onlyName68: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName68 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var onlyName69: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName69 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var onlyName70: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName70 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var onlyName71: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName71 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName72: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName72 : LocaleString).add(suffixText);
                                                }
                                                var24 = langT6.untranslated("{" + var31 + "@TA}");
                                            } else {
                                                if (tier12 == "Survival") {
                                                    var langT7: GetText = Lang.t;
                                                    var kind12: tool.InventItemKind = fromItem2.kind;
                                                    switch (kind12) {
                                                        case Weapon(_):
                                                            var onlyName73: String = fromItem2.getOnlyName(deepShort);
                                                            if (fromItem2.hasLevels()) {
                                                                var31 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var31 = "";
                                                            }
                                                            var31 = (onlyName73 : LocaleString).add(var31);
                                                        case Active(_):
                                                            var onlyName74: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName74 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName75: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName75 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName76: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName76 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            var31 = "";
                                                        case Consumable(_):
                                                            var onlyName77: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName77 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName78: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName78 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName79: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName79 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName80: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName80 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName81: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName81 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName82: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName82 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName83: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName83 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName84: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName84 : LocaleString).add(suffixText);
                                                    }
                                                    var24 = langT7.untranslated("{" + var31 + "@SU}");
                                                } else {
                                                    var kind13: tool.InventItemKind = fromItem2.kind;
                                                    switch (kind13) {
                                                        case Weapon(_):
                                                            var onlyName85: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName85 : LocaleString).add(suffixText);
                                                        case Active(_):
                                                            var onlyName86: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName86 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName87: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName87 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName88: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName88 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            var24 = "";
                                                        case Consumable(_):
                                                            var onlyName89: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName89 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName90: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName90 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName91: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName91 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName92: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName92 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName93: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName93 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName94: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName94 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName95: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName95 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName96: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var24 = (onlyName96 : LocaleString).add(suffixText);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (tier == "Brutality") {
                                var langT8: GetText = Lang.t;
                                var kind14: tool.InventItemKind = fromItem2.kind;
                                switch (kind14) {
                                    case Weapon(_):
                                        var onlyName97: String = fromItem2.getOnlyName(rpShortName);
                                        if (fromItem2.hasLevels()) {
                                            var30 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var30 = "";
                                        }
                                        var30 = (onlyName97 : LocaleString).add(var30);
                                    case Active(_):
                                        var onlyName98: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName98 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName99: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName99 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName100: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName100 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var30 = "";
                                    case Consumable(_):
                                        var onlyName101: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName101 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName102: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName102 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName103: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName103 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName104: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName104 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName105: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName105 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName106: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName106 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName107: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName107 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName108: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName108 : LocaleString).add(suffixText);
                                }
                                var24 = langT8.untranslated("{" + var30 + "@BR}");
                            } else {
                                if (tier == "Tactic") {
                                    var langT9: GetText = Lang.t;
                                    var kind15: tool.InventItemKind = fromItem2.kind;
                                    switch (kind15) {
                                        case Weapon(_):
                                            var onlyName109: String = fromItem2.getOnlyName(rpShortName);
                                            if (fromItem2.hasLevels()) {
                                                var30 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var30 = "";
                                            }
                                            var30 = (onlyName109 : LocaleString).add(var30);
                                        case Active(_):
                                            var onlyName110: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName110 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName111: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName111 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName112: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName112 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var30 = "";
                                        case Consumable(_):
                                            var onlyName113: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName113 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName114: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName114 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName115: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName115 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName116: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName116 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName117: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName117 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName118: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName118 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName119: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName119 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName120: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName120 : LocaleString).add(suffixText);
                                    }
                                    var24 = langT9.untranslated("{" + var30 + "@TA}");
                                } else {
                                    if (tier == "Survival") {
                                        var langT10: GetText = Lang.t;
                                        var kind16: tool.InventItemKind = fromItem2.kind;
                                        switch (kind16) {
                                            case Weapon(_):
                                                var onlyName121: String = fromItem2.getOnlyName(rpShortName);
                                                if (fromItem2.hasLevels()) {
                                                    var30 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var30 = "";
                                                }
                                                var30 = (onlyName121 : LocaleString).add(var30);
                                            case Active(_):
                                                var onlyName122: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName122 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName123: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName123 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName124: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName124 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var30 = "";
                                            case Consumable(_):
                                                var onlyName125: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName125 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName126: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName126 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName127: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName127 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName128: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName128 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName129: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName129 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName130: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName130 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName131: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName131 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName132: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName132 : LocaleString).add(suffixText);
                                        }
                                        var24 = langT10.untranslated("{" + var30 + "@SU}");
                                    } else {
                                        var kind17: tool.InventItemKind = fromItem2.kind;
                                        switch (kind17) {
                                            case Weapon(_):
                                                var onlyName133: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName133 : LocaleString).add(suffixText);
                                            case Active(_):
                                                var onlyName134: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName134 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName135: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName135 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName136: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName136 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var24 = "";
                                            case Consumable(_):
                                                var onlyName137: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName137 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName138: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName138 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName139: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName139 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName140: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName140 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName141: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName141 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName142: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName142 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName143: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName143 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName144: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var24 = (onlyName144 : LocaleString).add(suffixText);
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
                var nameText3: Text = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var1921 = null;
                } else {
                    var1921 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem3: tool.InventItem = tool.InventItem.fromItem(var1921.id, null);
                var tier:String = null;
                var rpShortName = false;
                var var1935: String;
                if (fromItem3.hasAffix("Legendary")) {
                    var langT11: GetText = Lang.t;
                    var kind18: tool.InventItemKind = fromItem3.kind;
                    switch (kind18) {
                        case Weapon(_):
                            var onlyName145: String = fromItem3.getOnlyName(rpShortName);
                            if (fromItem3.hasLevels()) {
                                var29 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var29 = "";
                            }
                            var29 = (onlyName145 : LocaleString).add(var29);
                        case Active(_):
                            var onlyName146: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName146 : LocaleString).add(suffixText);
                        case Talisman(_):
                            var onlyName147: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName147 : LocaleString).add(suffixText);
                        case BagItem(_):
                            var onlyName148: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName148 : LocaleString).add(suffixText);
                        case __D_Passive:
                            var29 = "";
                        case Consumable(_):
                            var onlyName149: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName149 : LocaleString).add(suffixText);
                        case PreciousLoot(_):
                            var onlyName150: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName150 : LocaleString).add(suffixText);
                        case Meta(_):
                            var onlyName151: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName151 : LocaleString).add(suffixText);
                        case Perk(_):
                            var onlyName152: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName152 : LocaleString).add(suffixText);
                        case Skin(_):
                            var onlyName153: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName153 : LocaleString).add(suffixText);
                        case Head(_):
                            var onlyName154: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName154 : LocaleString).add(suffixText);
                        case Aspect(_):
                            var onlyName155: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName155 : LocaleString).add(suffixText);
                        case BossRushStatueUnlock(_):
                            var onlyName156: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var29 = (onlyName156 : LocaleString).add(suffixText);
                    }
                    var1935 = langT11.untranslated("{" + var29 + "@LE}");
                } else {
                    if (fromItem3.hasAffix("Colorless")) {
                        var langT12: GetText = Lang.t;
                        var kind19: tool.InventItemKind = fromItem3.kind;
                        switch (kind19) {
                            case Weapon(_):
                                var onlyName157: String = fromItem3.getOnlyName(rpShortName);
                                if (fromItem3.hasLevels()) {
                                    var30 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var30 = "";
                                }
                                var30 = (onlyName157 : LocaleString).add(var30);
                            case Active(_):
                                var onlyName158: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName158 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName159: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName159 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName160: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName160 : LocaleString).add(suffixText);
                            case __D_Passive:
                                var30 = "";
                            case Consumable(_):
                                var onlyName161: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName161 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName162: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName162 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName163: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName163 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName164: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName164 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName165: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName165 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName166: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName166 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName167: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName167 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName168: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var30 = (onlyName168 : LocaleString).add(suffixText);
                        }
                        var1935 = langT12.untranslated("{" + var30 + "@CL}");
                    } else {
                        var var210: Bool;
                        if (tier == null) {
                            if (fromItem3._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind20: tool.InventItemKind = fromItem3.kind;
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
                            var210 = fromItem3._itemData.tier1 != (var29 = null);
                        } else {
                            var210 = false;
                        }
                        if (var210) {
                            if (fromItem3._itemData == null) {
                                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind21: tool.InventItemKind = fromItem3.kind;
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
                            var tier13: String = fromItem3._itemData.tier1;
                            var deepShort = false;
                            if (fromItem3.hasAffix("Legendary")) {
                                var langT13: GetText = Lang.t;
                                var kind22: tool.InventItemKind = fromItem3.kind;
                                switch (kind22) {
                                    case Weapon(_):
                                        var onlyName169: String = fromItem3.getOnlyName(deepShort);
                                        if (fromItem3.hasLevels()) {
                                            var31 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var31 = "";
                                        }
                                        var31 = (onlyName169 : LocaleString).add(var31);
                                    case Active(_):
                                        var onlyName170: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName170 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName171: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName171 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName172: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName172 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var31 = "";
                                    case Consumable(_):
                                        var onlyName173: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName173 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName174: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName174 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName175: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName175 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName176: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName176 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName177: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName177 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName178: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName178 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName179: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName179 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName180: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var31 = (onlyName180 : LocaleString).add(suffixText);
                                }
                                var1935 = langT13.untranslated("{" + var31 + "@LE}");
                            } else {
                                if (fromItem3.hasAffix("Colorless")) {
                                    var langT14: GetText = Lang.t;
                                    var kind23: tool.InventItemKind = fromItem3.kind;
                                    switch (kind23) {
                                        case Weapon(_):
                                            var onlyName181: String = fromItem3.getOnlyName(deepShort);
                                            if (fromItem3.hasLevels()) {
                                                var31 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var31 = "";
                                            }
                                            var31 = (onlyName181 : LocaleString).add(var31);
                                        case Active(_):
                                            var onlyName182: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName182 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName183: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName183 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName184: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName184 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var31 = "";
                                        case Consumable(_):
                                            var onlyName185: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName185 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName186: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName186 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName187: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName187 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName188: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName188 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName189: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName189 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName190: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName190 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName191: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName191 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName192: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var31 = (onlyName192 : LocaleString).add(suffixText);
                                    }
                                    var1935 = langT14.untranslated("{" + var31 + "@CL}");
                                } else {
                                    var var236: Bool;
                                    if (tier13 == null) {
                                        if (fromItem3._itemData == null) {
                                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind24: tool.InventItemKind = fromItem3.kind;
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
                                        var236 = fromItem3._itemData.tier1 != (var30 = null);
                                    } else {
                                        var236 = false;
                                    }
                                    if (var236) {
                                        if (fromItem3._itemData == null) {
                                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind25: tool.InventItemKind = fromItem3.kind;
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
                                            var langT15: GetText = Lang.t;
                                            var kind26: tool.InventItemKind = fromItem3.kind;
                                            switch (kind26) {
                                                case Weapon(_):
                                                    var onlyName193: String = fromItem3.getOnlyName(deepShort);
                                                    if (fromItem3.hasLevels()) {
                                                        var31 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var31 = "";
                                                    }
                                                    var31 = (onlyName193 : LocaleString).add(var31);
                                                case Active(_):
                                                    var onlyName194: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName194 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName195: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName195 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName196: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName196 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    var31 = "";
                                                case Consumable(_):
                                                    var onlyName197: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName197 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName198: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName198 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName199: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName199 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName200: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName200 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName201: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName201 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName202: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName202 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName203: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName203 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName204: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var31 = (onlyName204 : LocaleString).add(suffixText);
                                            }
                                            var1935 = langT15.untranslated("{" + var31 + "@BR}");
                                        } else {
                                            if (tier13 == "Tactic") {
                                                var langT16: GetText = Lang.t;
                                                var kind27: tool.InventItemKind = fromItem3.kind;
                                                switch (kind27) {
                                                    case Weapon(_):
                                                        var onlyName205: String = fromItem3.getOnlyName(deepShort);
                                                        if (fromItem3.hasLevels()) {
                                                            var31 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var31 = "";
                                                        }
                                                        var31 = (onlyName205 : LocaleString).add(var31);
                                                    case Active(_):
                                                        var onlyName206: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName206 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var onlyName207: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName207 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var onlyName208: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName208 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        var31 = "";
                                                    case Consumable(_):
                                                        var onlyName209: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName209 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var onlyName210: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName210 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var onlyName211: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName211 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var onlyName212: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName212 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var onlyName213: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName213 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var onlyName214: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName214 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var onlyName215: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName215 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName216: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var31 = (onlyName216 : LocaleString).add(suffixText);
                                                }
                                                var1935 = langT16.untranslated("{" + var31 + "@TA}");
                                            } else {
                                                if (tier13 == "Survival") {
                                                    var langT17: GetText = Lang.t;
                                                    var kind28: tool.InventItemKind = fromItem3.kind;
                                                    switch (kind28) {
                                                        case Weapon(_):
                                                            var onlyName217: String = fromItem3.getOnlyName(deepShort);
                                                            if (fromItem3.hasLevels()) {
                                                                var31 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var31 = "";
                                                            }
                                                            var31 = (onlyName217 : LocaleString).add(var31);
                                                        case Active(_):
                                                            var onlyName218: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName218 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName219: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName219 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName220: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName220 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            var31 = "";
                                                        case Consumable(_):
                                                            var onlyName221: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName221 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName222: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName222 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName223: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName223 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName224: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName224 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName225: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName225 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName226: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName226 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName227: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName227 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName228: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var31 = (onlyName228 : LocaleString).add(suffixText);
                                                    }
                                                    var1935 = langT17.untranslated("{" + var31 + "@SU}");
                                                } else {
                                                    var kind29: tool.InventItemKind = fromItem3.kind;
                                                    switch (kind29) {
                                                        case Weapon(_):
                                                            var onlyName229: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName229 : LocaleString).add(suffixText);
                                                        case Active(_):
                                                            var onlyName230: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName230 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName231: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName231 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName232: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName232 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            var1935 = "";
                                                        case Consumable(_):
                                                            var onlyName233: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName233 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName234: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName234 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName235: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName235 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName236: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName236 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName237: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName237 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName238: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName238 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName239: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName239 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName240: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1935 = (onlyName240 : LocaleString).add(suffixText);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (tier == "Brutality") {
                                var langT18: GetText = Lang.t;
                                var kind30: tool.InventItemKind = fromItem3.kind;
                                switch (kind30) {
                                    case Weapon(_):
                                        var onlyName241: String = fromItem3.getOnlyName(rpShortName);
                                        if (fromItem3.hasLevels()) {
                                            var30 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var30 = "";
                                        }
                                        var30 = (onlyName241 : LocaleString).add(var30);
                                    case Active(_):
                                        var onlyName242: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName242 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName243: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName243 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName244: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName244 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var30 = "";
                                    case Consumable(_):
                                        var onlyName245: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName245 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName246: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName246 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName247: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName247 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName248: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName248 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName249: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName249 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName250: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName250 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName251: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName251 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName252: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var30 = (onlyName252 : LocaleString).add(suffixText);
                                }
                                var1935 = langT18.untranslated("{" + var30 + "@BR}");
                            } else {
                                if (tier == "Tactic") {
                                    var langT19: GetText = Lang.t;
                                    var kind31: tool.InventItemKind = fromItem3.kind;
                                    switch (kind31) {
                                        case Weapon(_):
                                            var onlyName253: String = fromItem3.getOnlyName(rpShortName);
                                            if (fromItem3.hasLevels()) {
                                                var30 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var30 = "";
                                            }
                                            var30 = (onlyName253 : LocaleString).add(var30);
                                        case Active(_):
                                            var onlyName254: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName254 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName255: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName255 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName256: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName256 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var30 = "";
                                        case Consumable(_):
                                            var onlyName257: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName257 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName258: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName258 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName259: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName259 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName260: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName260 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName261: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName261 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName262: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName262 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName263: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName263 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName264: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var30 = (onlyName264 : LocaleString).add(suffixText);
                                    }
                                    var1935 = langT19.untranslated("{" + var30 + "@TA}");
                                } else {
                                    if (tier == "Survival") {
                                        var langT20: GetText = Lang.t;
                                        var kind32: tool.InventItemKind = fromItem3.kind;
                                        switch (kind32) {
                                            case Weapon(_):
                                                var onlyName265: String = fromItem3.getOnlyName(rpShortName);
                                                if (fromItem3.hasLevels()) {
                                                    var30 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var30 = "";
                                                }
                                                var30 = (onlyName265 : LocaleString).add(var30);
                                            case Active(_):
                                                var onlyName266: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName266 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName267: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName267 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName268: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName268 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var30 = "";
                                            case Consumable(_):
                                                var onlyName269: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName269 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName270: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName270 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName271: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName271 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName272: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName272 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName273: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName273 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName274: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName274 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName275: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName275 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName276: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var30 = (onlyName276 : LocaleString).add(suffixText);
                                        }
                                        var1935 = langT20.untranslated("{" + var30 + "@SU}");
                                    } else {
                                        var kind33: tool.InventItemKind = fromItem3.kind;
                                        switch (kind33) {
                                            case Weapon(_):
                                                var onlyName277: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName277 : LocaleString).add(suffixText);
                                            case Active(_):
                                                var onlyName278: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName278 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName279: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName279 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName280: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName280 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var1935 = "";
                                            case Consumable(_):
                                                var onlyName281: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName281 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName282: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName282 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName283: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName283 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName284: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName284 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName285: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName285 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName286: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName286 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName287: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName287 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName288: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1935 = (onlyName288 : LocaleString).add(suffixText);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText3.set_text(var1935);
                this.descText.set_text(tool.InventItem.fromItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id, null).getGameplayDesc(null));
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
        var var46: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var51: Float = var46 / 2.0 - this.mainFlow.get_outerWidth() / 2.0;
        var var56: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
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
        var curSkin: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]);
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem(curSkin.id)) {
            if (this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                return;
            }
            this.userSkin = curSkin.id;
            super.onValidate();
            return;
        }
        return;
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
        var curSkin: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]);
        var heroSpr: HSprite;
        if (curSkin != null) {
            if (pr.Game.ME.user.itemMeta.hasUnlockedItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id) && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                heroSpr = (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).spr;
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
        var heroSpr: HSprite = ((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]) != null && pr.Game.ME.user.itemMeta.hasUnlockedItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id) && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) ? (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).spr : this.lockedSprite;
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
