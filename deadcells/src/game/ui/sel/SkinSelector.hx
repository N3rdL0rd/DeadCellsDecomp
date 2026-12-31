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
    public var skinContainer: h2d.Object;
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
        this.skinContainer = new h2d.Object(this.root);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/heroSkins_tracks.json"));
        var get2: SpriteLib = Assets.lib.get("atlas/heroSkins.atlas");
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var skinContainer2: h2d.Object = this.skinContainer;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "beheaded_idle", 0);
        if (skinContainer2 != null) {
            skinContainer2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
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
        noiseTex.set_wrap(h3d.mat.Data.Wrap.Repeat);
        noiseTex.set_filter(h3d.mat.Data.Filter.Nearest);
        var lockedSprite: HSprite = this.lockedSprite;
        var iPoint: h2d.col.IPoint;
        if (!lockedSprite.destroyed && lockedSprite.lib != null && lockedSprite.groupName != null && lockedSprite.frameData != null) {
            var frameData: FrameData = lockedSprite.frameData;
            lockedSprite.rawTile.setPosition(frameData.x, frameData.y);
            lockedSprite.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var owner2667 = lockedSprite.pivot;
            if (!owner2667.isUndefined && !owner2667.usingFactor) {
                iPoint.x = -Std.int(lockedSprite.pivot.coordX + realX2);
                iPoint.y = -Std.int(lockedSprite.pivot.coordY + realY2);
            } else {
                var owner2951 = lockedSprite.pivot;
                if (!owner2951.isUndefined && owner2951.usingFactor) {
                    iPoint.x = -Std.int(realWid * lockedSprite.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * lockedSprite.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = lockedSprite.rawTile.width;
            var rawTileHeight: Float = lockedSprite.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivotC = lockedSprite.pivot;
            if (!pivotC.isUndefined && !pivotC.usingFactor) {
                iPoint.x = -Std.int(lockedSprite.pivot.coordX);
                iPoint.y = -Std.int(lockedSprite.pivot.coordY);
            } else {
                var pivotF = lockedSprite.pivot;
                if (!pivotF.isUndefined && pivotF.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * lockedSprite.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * lockedSprite.pivot.centerFactorY);
                }
            }
        }
        lockedSprite.rawTile.dx = iPoint.x;
        lockedSprite.rawTile.dy = iPoint.y;
        this.glitchShader = new Glitch(lockedSprite.rawTile.innerTex, noiseTex);
        var skins3: Array<Rows.SkinRow> = ([] : Array<Rows.SkinRow>);
        for (item in (cast (cast (Data.skin.all)) : Array<Rows.SkinRow>)) {
            var skinDef: Data.Skin = cast item;
            if (item.group == self.group && !ItemTools.hasTag(cast skinDef.item, "NotRealItem")) {
                skins3.push(item);
            }
        }
        var availableSkins: Array<Rows.SkinRow> = skins3;
        for (s in availableSkins) {
            spr = null;
            var me: pr.Game;
            me = pr.Game.ME;
            if (me.user.itemMeta.hasUnlockedItem(s.item)) {
                var get3: SpriteLib;
                get3 = Assets.lib.get("atlas/heroSkins.atlas");
                var centerFactorX2: Null<Float>;
                centerFactorX2 = 0.5;
                var centerFactorY2: Null<Float>;
                centerFactorY2 = 0.5;
                var zzSmooth1: Null<Bool> = null;
                var skinContainer3: h2d.Object;
                skinContainer3 = this.skinContainer;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                var hSprite2: HSprite;
                hSprite2 = new HSprite(get3, s.model + "_idle", 0);
                if (skinContainer3 != null) {
                    skinContainer3.addChild(hSprite2);
                }
                var pivot3: SpritePivot;
                pivot3 = hSprite2.pivot;
                pivot3.centerFactorX = cast(centerFactorX2, Float);
                pivot3.centerFactorY = cast(centerFactorY2, Float);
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
                normalMap.set_filter(h3d.mat.Data.Filter.Nearest);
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
                normalShader.texture = normal;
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
        var skins: Array<{ var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; }> = cast this.skins;
        skins.sort((((a, b) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1)) == null ? null : (a, b) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1)));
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
        this.rightFlow.set_verticalAlign(this.rightFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle));
        this.mainFlow.addChild(this.rightFlow);
        this.nameText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.nameText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.nameText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.root.addChild(this.nameText);
        this.descText = Assets.makeText(Lang.t.untranslated(""), null, null, null);
        this.descText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.descText.set_textAlign(h2d.Text.Align.MultilineCenter);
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
        var skin = this.skins[i];
        var heads: Array<String> = cast skin.incompatibleHeads;
        var n: Int = -1;
        var n2: Int = -1;
        for (head in heads) {
            n2++;
            if (head == heroHeadSkin) {
                n = n2;
                break;
            }
        }
        if (n < 0) {
            if (heroHeadSkin != "BaseFlame") {
                return this.skins[i].onlyDefaultHead;
            }
            return false;
        }
        return true;
    }

    public override function getIconBmp(i: Int, p: h2d.Object): h2d.Object {
        var icon: Icon = Icon.createItemIcon(this.skins[i].id, p);
        if (this.isEntryIncompatible(i)) {
            icon.alpha = 0.3;
        }
        return icon;
    }

    public override function beforeUpdateSelection(): Void {
        var spr2: HSprite;
        var skin: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]);
        if (skin != null) {
            spr2 = pr.Game.ME.user.itemMeta.hasUnlockedItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id) && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i) ? (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).spr : this.lockedSprite;
        } else {
            spr2 = this.lockedSprite;
        }
        if (spr2 != null) {
            var skin2: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]);
            var spr3: HSprite;
            if (skin2 != null) {
                spr3 = pr.Game.ME.user.itemMeta.hasUnlockedItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id) && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i) ? (super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).spr : this.lockedSprite;
            } else {
                spr3 = this.lockedSprite;
            }
            spr3.set_visible(false);
        }
    }

    public override function updateRightFlow(): Void {
        var skin: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var info: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var skin3: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        var skin2: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
        if (super.getEntryAt(this.curX, this.curY) == null) {
            skin2 = null;
        } else {
            skin2 = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        var lockedSprite: HSprite;
        if (skin2 != null) {
            var hasUnlockedItem = pr.Game.ME.user.itemMeta.hasUnlockedItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id);
            if (!hasUnlockedItem || this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                lockedSprite = this.lockedSprite;
            } else {
                var skin4: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    skin4 = null;
                } else {
                    skin4 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                lockedSprite = skin4.spr;
            }
        } else {
            lockedSprite = this.lockedSprite;
        }
        lockedSprite.set_visible(true);
        if (this.isEntryLocked(super.getEntryAt(this.curX, this.curY).i)) {
            this.nameText.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ", null));
            this.descText.set_text(Lang.t.untranslated("???"));
            this.lockedSprite.removeShader(this.glitchShader);
            this.lockedSprite.set_visible(true);
        } else {
            var str: String;
            var enumParam: String;
            var str2: String;
            if (this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var nameText2: Text = this.nameText;
                var skin5: { var id: String; var incompatibleHeads: Array<DynElem>; var model: String; var onlyDefaultHead: Bool; var showHead: Bool; var spr: HSprite; };
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    skin5 = null;
                } else {
                    skin5 = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem2: tool.InventItem = tool.InventItem.fromItem(skin5.id, null);
                var tier:String = null;
                var rpShortName = false;
                var untranslated: String;
                if (fromItem2.hasAffix("Legendary")) {
                    var langT: GetText = Lang.t;
                    var kind2: tool.InventItemKind = fromItem2.kind;
                    switch (kind2) {
                        case Weapon(_):
                            var onlyName: String = fromItem2.getOnlyName(rpShortName);
                            if (fromItem2.hasLevels()) {
                                str = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                str = "";
                            }
                            str = (onlyName : LocaleString).add(str);
                        case Active(_):
                            var onlyName2: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName2 : LocaleString).add(suffixText);
                        case Talisman(_):
                            var onlyName3: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName3 : LocaleString).add(suffixText);
                        case BagItem(_):
                            var onlyName4: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName4 : LocaleString).add(suffixText);
                        case __D_Passive:
                            str = "";
                        case Consumable(_):
                            var onlyName5: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName5 : LocaleString).add(suffixText);
                        case PreciousLoot(_):
                            var onlyName6: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName6 : LocaleString).add(suffixText);
                        case Meta(_):
                            var onlyName7: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName7 : LocaleString).add(suffixText);
                        case Perk(_):
                            var onlyName8: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName8 : LocaleString).add(suffixText);
                        case Skin(_):
                            var onlyName9: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName9 : LocaleString).add(suffixText);
                        case Head(_):
                            var onlyName10: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName10 : LocaleString).add(suffixText);
                        case Aspect(_):
                            var onlyName11: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName11 : LocaleString).add(suffixText);
                        case BossRushStatueUnlock(_):
                            var onlyName12: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName12 : LocaleString).add(suffixText);
                    }
                    untranslated = langT.untranslated("{" + str + "@LE}");
                } else {
                    if (fromItem2.hasAffix("Colorless")) {
                        var langT2: GetText = Lang.t;
                        var kind3: tool.InventItemKind = fromItem2.kind;
                        switch (kind3) {
                            case Weapon(_):
                                var onlyName13: String = fromItem2.getOnlyName(rpShortName);
                                if (fromItem2.hasLevels()) {
                                    enumParam = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    enumParam = "";
                                }
                                enumParam = (onlyName13 : LocaleString).add(enumParam);
                            case Active(_):
                                var onlyName14: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName14 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName15: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName15 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName16: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName16 : LocaleString).add(suffixText);
                            case __D_Passive:
                                enumParam = "";
                            case Consumable(_):
                                var onlyName17: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName17 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName18: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName18 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName19: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName19 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName20: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName20 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName21: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName21 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName22: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName22 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName23: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName23 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName24: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName24 : LocaleString).add(suffixText);
                        }
                        untranslated = langT2.untranslated("{" + enumParam + "@CL}");
                    } else {
                        var flag: Bool;
                        if (tier == null) {
                            if (fromItem2._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind4: tool.InventItemKind = fromItem2.kind;
                                switch (kind4) {
                                    case Weapon(var642):
                                        enumParam = var642;
                                        str = var642;
                                    case Active(var643):
                                        enumParam = var643;
                                        str = var643;
                                    case Talisman(var644):
                                        enumParam = var644;
                                        str = var644;
                                    case BagItem(var645):
                                        enumParam = var645;
                                        str = var645;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var647):
                                        enumParam = var647;
                                        str = var647;
                                    case PreciousLoot(var648):
                                        enumParam = var648;
                                        str = var648;
                                    case Meta(var649):
                                        enumParam = var649;
                                        str = var649;
                                    case Perk(var650):
                                        enumParam = var650;
                                        str = var650;
                                    case Skin(var651):
                                        enumParam = var651;
                                        str = var651;
                                    case Head(var652):
                                        enumParam = var652;
                                        str = var652;
                                    case Aspect(var653):
                                        enumParam = var653;
                                        str = var653;
                                    case BossRushStatueUnlock(var654):
                                        enumParam = var654;
                                        str = var654;
                                }
                                fromItem2._itemData = dataItem.byId.get(str);
                            }
                            flag = fromItem2._itemData.tier1 != (str = null);
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            if (fromItem2._itemData == null) {
                                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = fromItem2.kind;
                                switch (kind5) {
                                    case Weapon(var664):
                                        enumParam = var664;
                                        str = var664;
                                    case Active(var665):
                                        enumParam = var665;
                                        str = var665;
                                    case Talisman(var666):
                                        enumParam = var666;
                                        str = var666;
                                    case BagItem(var667):
                                        enumParam = var667;
                                        str = var667;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var669):
                                        enumParam = var669;
                                        str = var669;
                                    case PreciousLoot(var670):
                                        enumParam = var670;
                                        str = var670;
                                    case Meta(var671):
                                        enumParam = var671;
                                        str = var671;
                                    case Perk(var672):
                                        enumParam = var672;
                                        str = var672;
                                    case Skin(var673):
                                        enumParam = var673;
                                        str = var673;
                                    case Head(var674):
                                        enumParam = var674;
                                        str = var674;
                                    case Aspect(var675):
                                        enumParam = var675;
                                        str = var675;
                                    case BossRushStatueUnlock(var676):
                                        enumParam = var676;
                                        str = var676;
                                }
                                fromItem2._itemData = dataItem2.byId.get(str);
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
                                            str2 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            str2 = "";
                                        }
                                        str2 = (onlyName25 : LocaleString).add(str2);
                                    case Active(_):
                                        var onlyName26: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName26 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName27: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName27 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName28: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName28 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        str2 = "";
                                    case Consumable(_):
                                        var onlyName29: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName29 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName30: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName30 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName31: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName31 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName32: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName32 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName33: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName33 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName34: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName34 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName35: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName35 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName36: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName36 : LocaleString).add(suffixText);
                                }
                                untranslated = langT3.untranslated("{" + str2 + "@LE}");
                            } else {
                                if (fromItem2.hasAffix("Colorless")) {
                                    var langT4: GetText = Lang.t;
                                    var kind7: tool.InventItemKind = fromItem2.kind;
                                    switch (kind7) {
                                        case Weapon(_):
                                            var onlyName37: String = fromItem2.getOnlyName(deepShort);
                                            if (fromItem2.hasLevels()) {
                                                str2 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                str2 = "";
                                            }
                                            str2 = (onlyName37 : LocaleString).add(str2);
                                        case Active(_):
                                            var onlyName38: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName38 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName39: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName39 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName40: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName40 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            str2 = "";
                                        case Consumable(_):
                                            var onlyName41: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName41 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName42: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName42 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName43: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName43 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName44: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName44 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName45: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName45 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName46: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName46 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName47: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName47 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName48: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName48 : LocaleString).add(suffixText);
                                    }
                                    untranslated = langT4.untranslated("{" + str2 + "@CL}");
                                } else {
                                    var flag2: Bool;
                                    if (tier12 == null) {
                                        if (fromItem2._itemData == null) {
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind8: tool.InventItemKind = fromItem2.kind;
                                            switch (kind8) {
                                                case Weapon(var924):
                                                    str2 = var924;
                                                    enumParam = var924;
                                                case Active(var925):
                                                    str2 = var925;
                                                    enumParam = var925;
                                                case Talisman(var926):
                                                    str2 = var926;
                                                    enumParam = var926;
                                                case BagItem(var927):
                                                    str2 = var927;
                                                    enumParam = var927;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(var929):
                                                    str2 = var929;
                                                    enumParam = var929;
                                                case PreciousLoot(var930):
                                                    str2 = var930;
                                                    enumParam = var930;
                                                case Meta(var931):
                                                    str2 = var931;
                                                    enumParam = var931;
                                                case Perk(var932):
                                                    str2 = var932;
                                                    enumParam = var932;
                                                case Skin(var933):
                                                    str2 = var933;
                                                    enumParam = var933;
                                                case Head(var934):
                                                    str2 = var934;
                                                    enumParam = var934;
                                                case Aspect(var935):
                                                    str2 = var935;
                                                    enumParam = var935;
                                                case BossRushStatueUnlock(var936):
                                                    str2 = var936;
                                                    enumParam = var936;
                                            }
                                            fromItem2._itemData = dataItem3.byId.get(enumParam);
                                        }
                                        flag2 = fromItem2._itemData.tier1 != (enumParam = null);
                                    } else {
                                        flag2 = false;
                                    }
                                    if (flag2) {
                                        if (fromItem2._itemData == null) {
                                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind9: tool.InventItemKind = fromItem2.kind;
                                            switch (kind9) {
                                                case Weapon(enumParam3478):
                                                    enumParam = enumParam3478;
                                                case Active(enumParam3479):
                                                    enumParam = enumParam3479;
                                                case Talisman(enumParam3480):
                                                    enumParam = enumParam3480;
                                                case BagItem(enumParam3481):
                                                    enumParam = enumParam3481;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam3482):
                                                    enumParam = enumParam3482;
                                                case PreciousLoot(enumParam3483):
                                                    enumParam = enumParam3483;
                                                case Meta(enumParam3484):
                                                    enumParam = enumParam3484;
                                                case Perk(enumParam3485):
                                                    enumParam = enumParam3485;
                                                case Skin(enumParam3486):
                                                    enumParam = enumParam3486;
                                                case Head(enumParam3487):
                                                    enumParam = enumParam3487;
                                                case Aspect(enumParam3488):
                                                    enumParam = enumParam3488;
                                                case BossRushStatueUnlock(enumParam3489):
                                                    enumParam = enumParam3489;
                                            }
                                            fromItem2._itemData = dataItem4.byId.get(enumParam);
                                        }
                                        untranslated = fromItem2.getHtmlName(fromItem2._itemData.tier1);
                                    } else {
                                        if (tier12 == "Brutality") {
                                            var langT5: GetText = Lang.t;
                                            var kind10: tool.InventItemKind = fromItem2.kind;
                                            switch (kind10) {
                                                case Weapon(_):
                                                    var onlyName49: String = fromItem2.getOnlyName(deepShort);
                                                    if (fromItem2.hasLevels()) {
                                                        str2 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        str2 = "";
                                                    }
                                                    str2 = (onlyName49 : LocaleString).add(str2);
                                                case Active(_):
                                                    var onlyName50: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName50 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName51: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName51 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName52: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName52 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    str2 = "";
                                                case Consumable(_):
                                                    var onlyName53: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName53 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName54: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName54 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName55: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName55 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName56: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName56 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName57: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName57 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName58: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName58 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName59: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName59 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName60: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName60 : LocaleString).add(suffixText);
                                            }
                                            untranslated = langT5.untranslated("{" + str2 + "@BR}");
                                        } else {
                                            if (tier12 == "Tactic") {
                                                var langT6: GetText = Lang.t;
                                                var kind11: tool.InventItemKind = fromItem2.kind;
                                                switch (kind11) {
                                                    case Weapon(_):
                                                        var onlyName61: String = fromItem2.getOnlyName(deepShort);
                                                        if (fromItem2.hasLevels()) {
                                                            str2 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            str2 = "";
                                                        }
                                                        str2 = (onlyName61 : LocaleString).add(str2);
                                                    case Active(_):
                                                        var onlyName62: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName62 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var onlyName63: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName63 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var onlyName64: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName64 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        str2 = "";
                                                    case Consumable(_):
                                                        var onlyName65: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName65 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var onlyName66: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName66 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var onlyName67: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName67 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var onlyName68: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName68 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var onlyName69: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName69 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var onlyName70: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName70 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var onlyName71: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName71 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName72: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName72 : LocaleString).add(suffixText);
                                                }
                                                untranslated = langT6.untranslated("{" + str2 + "@TA}");
                                            } else {
                                                if (tier12 == "Survival") {
                                                    var langT7: GetText = Lang.t;
                                                    var kind12: tool.InventItemKind = fromItem2.kind;
                                                    switch (kind12) {
                                                        case Weapon(_):
                                                            var onlyName73: String = fromItem2.getOnlyName(deepShort);
                                                            if (fromItem2.hasLevels()) {
                                                                str2 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                str2 = "";
                                                            }
                                                            str2 = (onlyName73 : LocaleString).add(str2);
                                                        case Active(_):
                                                            var onlyName74: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName74 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName75: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName75 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName76: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName76 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            str2 = "";
                                                        case Consumable(_):
                                                            var onlyName77: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName77 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName78: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName78 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName79: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName79 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName80: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName80 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName81: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName81 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName82: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName82 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName83: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName83 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName84: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName84 : LocaleString).add(suffixText);
                                                    }
                                                    untranslated = langT7.untranslated("{" + str2 + "@SU}");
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
                                                            untranslated = (onlyName85 : LocaleString).add(suffixText);
                                                        case Active(_):
                                                            var onlyName86: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName86 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName87: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName87 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName88: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName88 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            untranslated = "";
                                                        case Consumable(_):
                                                            var onlyName89: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName89 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName90: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName90 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName91: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName91 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName92: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName92 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName93: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName93 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName94: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName94 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName95: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName95 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName96: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated = (onlyName96 : LocaleString).add(suffixText);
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
                                            enumParam = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            enumParam = "";
                                        }
                                        enumParam = (onlyName97 : LocaleString).add(enumParam);
                                    case Active(_):
                                        var onlyName98: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName98 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName99: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName99 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName100: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName100 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        enumParam = "";
                                    case Consumable(_):
                                        var onlyName101: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName101 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName102: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName102 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName103: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName103 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName104: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName104 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName105: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName105 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName106: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName106 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName107: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName107 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName108: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName108 : LocaleString).add(suffixText);
                                }
                                untranslated = langT8.untranslated("{" + enumParam + "@BR}");
                            } else {
                                if (tier == "Tactic") {
                                    var langT9: GetText = Lang.t;
                                    var kind15: tool.InventItemKind = fromItem2.kind;
                                    switch (kind15) {
                                        case Weapon(_):
                                            var onlyName109: String = fromItem2.getOnlyName(rpShortName);
                                            if (fromItem2.hasLevels()) {
                                                enumParam = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                enumParam = "";
                                            }
                                            enumParam = (onlyName109 : LocaleString).add(enumParam);
                                        case Active(_):
                                            var onlyName110: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName110 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName111: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName111 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName112: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName112 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            enumParam = "";
                                        case Consumable(_):
                                            var onlyName113: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName113 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName114: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName114 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName115: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName115 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName116: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName116 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName117: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName117 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName118: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName118 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName119: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName119 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName120: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName120 : LocaleString).add(suffixText);
                                    }
                                    untranslated = langT9.untranslated("{" + enumParam + "@TA}");
                                } else {
                                    if (tier == "Survival") {
                                        var langT10: GetText = Lang.t;
                                        var kind16: tool.InventItemKind = fromItem2.kind;
                                        switch (kind16) {
                                            case Weapon(_):
                                                var onlyName121: String = fromItem2.getOnlyName(rpShortName);
                                                if (fromItem2.hasLevels()) {
                                                    enumParam = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    enumParam = "";
                                                }
                                                enumParam = (onlyName121 : LocaleString).add(enumParam);
                                            case Active(_):
                                                var onlyName122: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName122 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName123: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName123 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName124: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName124 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                enumParam = "";
                                            case Consumable(_):
                                                var onlyName125: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName125 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName126: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName126 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName127: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName127 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName128: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName128 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName129: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName129 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName130: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName130 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName131: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName131 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName132: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName132 : LocaleString).add(suffixText);
                                        }
                                        untranslated = langT10.untranslated("{" + enumParam + "@SU}");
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
                                                untranslated = (onlyName133 : LocaleString).add(suffixText);
                                            case Active(_):
                                                var onlyName134: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName134 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName135: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName135 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName136: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName136 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                untranslated = "";
                                            case Consumable(_):
                                                var onlyName137: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName137 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName138: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName138 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName139: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName139 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName140: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName140 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName141: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName141 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName142: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName142 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName143: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName143 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName144: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated = (onlyName144 : LocaleString).add(suffixText);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText2.set_text(untranslated);
                this.descText.set_text(GetText.inlineL113(Lang.t, "U35_INCOMPATIBLE_SKIN", null));
                if ((cast this.lockedSprite.getShader(Glitch) : Glitch) == null) {
                    (cast this.lockedSprite.addShader(this.glitchShader) : Glitch);
                }
                this.lockedSprite.set_visible(true);
            } else {
                var nameText3: Text = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    skin = null;
                } else {
                    skin = this.skins[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem3: tool.InventItem = tool.InventItem.fromItem(skin.id, null);
                var tier:String = null;
                var rpShortName = false;
                var untranslated2: String;
                if (fromItem3.hasAffix("Legendary")) {
                    var langT11: GetText = Lang.t;
                    var kind18: tool.InventItemKind = fromItem3.kind;
                    switch (kind18) {
                        case Weapon(_):
                            var onlyName145: String = fromItem3.getOnlyName(rpShortName);
                            if (fromItem3.hasLevels()) {
                                str = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                str = "";
                            }
                            str = (onlyName145 : LocaleString).add(str);
                        case Active(_):
                            var onlyName146: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName146 : LocaleString).add(suffixText);
                        case Talisman(_):
                            var onlyName147: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName147 : LocaleString).add(suffixText);
                        case BagItem(_):
                            var onlyName148: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName148 : LocaleString).add(suffixText);
                        case __D_Passive:
                            str = "";
                        case Consumable(_):
                            var onlyName149: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName149 : LocaleString).add(suffixText);
                        case PreciousLoot(_):
                            var onlyName150: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName150 : LocaleString).add(suffixText);
                        case Meta(_):
                            var onlyName151: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName151 : LocaleString).add(suffixText);
                        case Perk(_):
                            var onlyName152: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName152 : LocaleString).add(suffixText);
                        case Skin(_):
                            var onlyName153: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName153 : LocaleString).add(suffixText);
                        case Head(_):
                            var onlyName154: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName154 : LocaleString).add(suffixText);
                        case Aspect(_):
                            var onlyName155: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName155 : LocaleString).add(suffixText);
                        case BossRushStatueUnlock(_):
                            var onlyName156: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            str = (onlyName156 : LocaleString).add(suffixText);
                    }
                    untranslated2 = langT11.untranslated("{" + str + "@LE}");
                } else {
                    if (fromItem3.hasAffix("Colorless")) {
                        var langT12: GetText = Lang.t;
                        var kind19: tool.InventItemKind = fromItem3.kind;
                        switch (kind19) {
                            case Weapon(_):
                                var onlyName157: String = fromItem3.getOnlyName(rpShortName);
                                if (fromItem3.hasLevels()) {
                                    enumParam = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    enumParam = "";
                                }
                                enumParam = (onlyName157 : LocaleString).add(enumParam);
                            case Active(_):
                                var onlyName158: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName158 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName159: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName159 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName160: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName160 : LocaleString).add(suffixText);
                            case __D_Passive:
                                enumParam = "";
                            case Consumable(_):
                                var onlyName161: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName161 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName162: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName162 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName163: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName163 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName164: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName164 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName165: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName165 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName166: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName166 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName167: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName167 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName168: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam = (onlyName168 : LocaleString).add(suffixText);
                        }
                        untranslated2 = langT12.untranslated("{" + enumParam + "@CL}");
                    } else {
                        var flag3: Bool;
                        if (tier == null) {
                            if (fromItem3._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind20: tool.InventItemKind = fromItem3.kind;
                                switch (kind20) {
                                    case Weapon(var2178):
                                        enumParam = var2178;
                                        str = var2178;
                                    case Active(var2179):
                                        enumParam = var2179;
                                        str = var2179;
                                    case Talisman(var2180):
                                        enumParam = var2180;
                                        str = var2180;
                                    case BagItem(var2181):
                                        enumParam = var2181;
                                        str = var2181;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var2183):
                                        enumParam = var2183;
                                        str = var2183;
                                    case PreciousLoot(var2184):
                                        enumParam = var2184;
                                        str = var2184;
                                    case Meta(var2185):
                                        enumParam = var2185;
                                        str = var2185;
                                    case Perk(var2186):
                                        enumParam = var2186;
                                        str = var2186;
                                    case Skin(var2187):
                                        enumParam = var2187;
                                        str = var2187;
                                    case Head(var2188):
                                        enumParam = var2188;
                                        str = var2188;
                                    case Aspect(var2189):
                                        enumParam = var2189;
                                        str = var2189;
                                    case BossRushStatueUnlock(var2190):
                                        enumParam = var2190;
                                        str = var2190;
                                }
                                fromItem3._itemData = dataItem5.byId.get(str);
                            }
                            flag3 = fromItem3._itemData.tier1 != (str = null);
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            if (fromItem3._itemData == null) {
                                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind21: tool.InventItemKind = fromItem3.kind;
                                switch (kind21) {
                                    case Weapon(var2201):
                                        enumParam = var2201;
                                        str = var2201;
                                    case Active(var2202):
                                        enumParam = var2202;
                                        str = var2202;
                                    case Talisman(var2203):
                                        enumParam = var2203;
                                        str = var2203;
                                    case BagItem(var2204):
                                        enumParam = var2204;
                                        str = var2204;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var2206):
                                        enumParam = var2206;
                                        str = var2206;
                                    case PreciousLoot(var2207):
                                        enumParam = var2207;
                                        str = var2207;
                                    case Meta(var2208):
                                        enumParam = var2208;
                                        str = var2208;
                                    case Perk(var2209):
                                        enumParam = var2209;
                                        str = var2209;
                                    case Skin(var2210):
                                        enumParam = var2210;
                                        str = var2210;
                                    case Head(var2211):
                                        enumParam = var2211;
                                        str = var2211;
                                    case Aspect(var2212):
                                        enumParam = var2212;
                                        str = var2212;
                                    case BossRushStatueUnlock(var2213):
                                        enumParam = var2213;
                                        str = var2213;
                                }
                                fromItem3._itemData = dataItem6.byId.get(str);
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
                                            str2 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            str2 = "";
                                        }
                                        str2 = (onlyName169 : LocaleString).add(str2);
                                    case Active(_):
                                        var onlyName170: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName170 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName171: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName171 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName172: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName172 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        str2 = "";
                                    case Consumable(_):
                                        var onlyName173: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName173 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName174: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName174 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName175: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName175 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName176: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName176 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName177: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName177 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName178: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName178 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName179: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName179 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName180: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        str2 = (onlyName180 : LocaleString).add(suffixText);
                                }
                                untranslated2 = langT13.untranslated("{" + str2 + "@LE}");
                            } else {
                                if (fromItem3.hasAffix("Colorless")) {
                                    var langT14: GetText = Lang.t;
                                    var kind23: tool.InventItemKind = fromItem3.kind;
                                    switch (kind23) {
                                        case Weapon(_):
                                            var onlyName181: String = fromItem3.getOnlyName(deepShort);
                                            if (fromItem3.hasLevels()) {
                                                str2 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                str2 = "";
                                            }
                                            str2 = (onlyName181 : LocaleString).add(str2);
                                        case Active(_):
                                            var onlyName182: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName182 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName183: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName183 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName184: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName184 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            str2 = "";
                                        case Consumable(_):
                                            var onlyName185: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName185 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName186: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName186 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName187: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName187 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName188: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName188 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName189: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName189 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName190: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName190 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName191: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName191 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName192: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str2 = (onlyName192 : LocaleString).add(suffixText);
                                    }
                                    untranslated2 = langT14.untranslated("{" + str2 + "@CL}");
                                } else {
                                    var flag4: Bool;
                                    if (tier13 == null) {
                                        if (fromItem3._itemData == null) {
                                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind24: tool.InventItemKind = fromItem3.kind;
                                            switch (kind24) {
                                                case Weapon(var2462):
                                                    str2 = var2462;
                                                    enumParam = var2462;
                                                case Active(var2463):
                                                    str2 = var2463;
                                                    enumParam = var2463;
                                                case Talisman(var2464):
                                                    str2 = var2464;
                                                    enumParam = var2464;
                                                case BagItem(var2465):
                                                    str2 = var2465;
                                                    enumParam = var2465;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(var2467):
                                                    str2 = var2467;
                                                    enumParam = var2467;
                                                case PreciousLoot(var2468):
                                                    str2 = var2468;
                                                    enumParam = var2468;
                                                case Meta(var2469):
                                                    str2 = var2469;
                                                    enumParam = var2469;
                                                case Perk(var2470):
                                                    str2 = var2470;
                                                    enumParam = var2470;
                                                case Skin(var2471):
                                                    str2 = var2471;
                                                    enumParam = var2471;
                                                case Head(var2472):
                                                    str2 = var2472;
                                                    enumParam = var2472;
                                                case Aspect(var2473):
                                                    str2 = var2473;
                                                    enumParam = var2473;
                                                case BossRushStatueUnlock(var2474):
                                                    str2 = var2474;
                                                    enumParam = var2474;
                                            }
                                            fromItem3._itemData = dataItem7.byId.get(enumParam);
                                        }
                                        flag4 = fromItem3._itemData.tier1 != (enumParam = null);
                                    } else {
                                        flag4 = false;
                                    }
                                    if (flag4) {
                                        if (fromItem3._itemData == null) {
                                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind25: tool.InventItemKind = fromItem3.kind;
                                            switch (kind25) {
                                                case Weapon(enumParam3490):
                                                    enumParam = enumParam3490;
                                                case Active(enumParam3491):
                                                    enumParam = enumParam3491;
                                                case Talisman(enumParam3492):
                                                    enumParam = enumParam3492;
                                                case BagItem(enumParam3493):
                                                    enumParam = enumParam3493;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam3494):
                                                    enumParam = enumParam3494;
                                                case PreciousLoot(enumParam3495):
                                                    enumParam = enumParam3495;
                                                case Meta(enumParam3496):
                                                    enumParam = enumParam3496;
                                                case Perk(enumParam3497):
                                                    enumParam = enumParam3497;
                                                case Skin(enumParam3498):
                                                    enumParam = enumParam3498;
                                                case Head(enumParam3499):
                                                    enumParam = enumParam3499;
                                                case Aspect(enumParam3500):
                                                    enumParam = enumParam3500;
                                                case BossRushStatueUnlock(enumParam3501):
                                                    enumParam = enumParam3501;
                                            }
                                            fromItem3._itemData = dataItem8.byId.get(enumParam);
                                        }
                                        untranslated2 = fromItem3.getHtmlName(fromItem3._itemData.tier1);
                                    } else {
                                        if (tier13 == "Brutality") {
                                            var langT15: GetText = Lang.t;
                                            var kind26: tool.InventItemKind = fromItem3.kind;
                                            switch (kind26) {
                                                case Weapon(_):
                                                    var onlyName193: String = fromItem3.getOnlyName(deepShort);
                                                    if (fromItem3.hasLevels()) {
                                                        str2 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        str2 = "";
                                                    }
                                                    str2 = (onlyName193 : LocaleString).add(str2);
                                                case Active(_):
                                                    var onlyName194: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName194 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName195: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName195 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName196: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName196 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    str2 = "";
                                                case Consumable(_):
                                                    var onlyName197: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName197 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName198: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName198 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName199: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName199 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName200: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName200 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName201: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName201 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName202: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName202 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName203: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName203 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName204: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str2 = (onlyName204 : LocaleString).add(suffixText);
                                            }
                                            untranslated2 = langT15.untranslated("{" + str2 + "@BR}");
                                        } else {
                                            if (tier13 == "Tactic") {
                                                var langT16: GetText = Lang.t;
                                                var kind27: tool.InventItemKind = fromItem3.kind;
                                                switch (kind27) {
                                                    case Weapon(_):
                                                        var onlyName205: String = fromItem3.getOnlyName(deepShort);
                                                        if (fromItem3.hasLevels()) {
                                                            str2 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            str2 = "";
                                                        }
                                                        str2 = (onlyName205 : LocaleString).add(str2);
                                                    case Active(_):
                                                        var onlyName206: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName206 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var onlyName207: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName207 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var onlyName208: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName208 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        str2 = "";
                                                    case Consumable(_):
                                                        var onlyName209: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName209 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var onlyName210: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName210 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var onlyName211: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName211 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var onlyName212: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName212 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var onlyName213: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName213 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var onlyName214: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName214 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var onlyName215: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName215 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName216: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        str2 = (onlyName216 : LocaleString).add(suffixText);
                                                }
                                                untranslated2 = langT16.untranslated("{" + str2 + "@TA}");
                                            } else {
                                                if (tier13 == "Survival") {
                                                    var langT17: GetText = Lang.t;
                                                    var kind28: tool.InventItemKind = fromItem3.kind;
                                                    switch (kind28) {
                                                        case Weapon(_):
                                                            var onlyName217: String = fromItem3.getOnlyName(deepShort);
                                                            if (fromItem3.hasLevels()) {
                                                                str2 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                str2 = "";
                                                            }
                                                            str2 = (onlyName217 : LocaleString).add(str2);
                                                        case Active(_):
                                                            var onlyName218: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName218 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName219: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName219 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName220: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName220 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            str2 = "";
                                                        case Consumable(_):
                                                            var onlyName221: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName221 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName222: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName222 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName223: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName223 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName224: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName224 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName225: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName225 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName226: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName226 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName227: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName227 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName228: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            str2 = (onlyName228 : LocaleString).add(suffixText);
                                                    }
                                                    untranslated2 = langT17.untranslated("{" + str2 + "@SU}");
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
                                                            untranslated2 = (onlyName229 : LocaleString).add(suffixText);
                                                        case Active(_):
                                                            var onlyName230: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName230 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName231: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName231 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName232: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName232 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            untranslated2 = "";
                                                        case Consumable(_):
                                                            var onlyName233: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName233 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName234: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName234 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName235: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName235 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName236: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName236 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName237: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName237 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName238: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName238 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName239: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName239 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName240: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            untranslated2 = (onlyName240 : LocaleString).add(suffixText);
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
                                            enumParam = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            enumParam = "";
                                        }
                                        enumParam = (onlyName241 : LocaleString).add(enumParam);
                                    case Active(_):
                                        var onlyName242: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName242 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName243: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName243 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName244: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName244 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        enumParam = "";
                                    case Consumable(_):
                                        var onlyName245: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName245 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName246: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName246 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName247: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName247 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName248: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName248 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName249: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName249 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName250: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName250 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName251: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName251 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName252: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam = (onlyName252 : LocaleString).add(suffixText);
                                }
                                untranslated2 = langT18.untranslated("{" + enumParam + "@BR}");
                            } else {
                                if (tier == "Tactic") {
                                    var langT19: GetText = Lang.t;
                                    var kind31: tool.InventItemKind = fromItem3.kind;
                                    switch (kind31) {
                                        case Weapon(_):
                                            var onlyName253: String = fromItem3.getOnlyName(rpShortName);
                                            if (fromItem3.hasLevels()) {
                                                enumParam = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                enumParam = "";
                                            }
                                            enumParam = (onlyName253 : LocaleString).add(enumParam);
                                        case Active(_):
                                            var onlyName254: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName254 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName255: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName255 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName256: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName256 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            enumParam = "";
                                        case Consumable(_):
                                            var onlyName257: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName257 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName258: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName258 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName259: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName259 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName260: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName260 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName261: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName261 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName262: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName262 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName263: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName263 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName264: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            enumParam = (onlyName264 : LocaleString).add(suffixText);
                                    }
                                    untranslated2 = langT19.untranslated("{" + enumParam + "@TA}");
                                } else {
                                    if (tier == "Survival") {
                                        var langT20: GetText = Lang.t;
                                        var kind32: tool.InventItemKind = fromItem3.kind;
                                        switch (kind32) {
                                            case Weapon(_):
                                                var onlyName265: String = fromItem3.getOnlyName(rpShortName);
                                                if (fromItem3.hasLevels()) {
                                                    enumParam = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    enumParam = "";
                                                }
                                                enumParam = (onlyName265 : LocaleString).add(enumParam);
                                            case Active(_):
                                                var onlyName266: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName266 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName267: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName267 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName268: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName268 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                enumParam = "";
                                            case Consumable(_):
                                                var onlyName269: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName269 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName270: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName270 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName271: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName271 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName272: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName272 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName273: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName273 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName274: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName274 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName275: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName275 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName276: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                enumParam = (onlyName276 : LocaleString).add(suffixText);
                                        }
                                        untranslated2 = langT20.untranslated("{" + enumParam + "@SU}");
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
                                                untranslated2 = (onlyName277 : LocaleString).add(suffixText);
                                            case Active(_):
                                                var onlyName278: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName278 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName279: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName279 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName280: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName280 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                untranslated2 = "";
                                            case Consumable(_):
                                                var onlyName281: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName281 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName282: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName282 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName283: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName283 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName284: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName284 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName285: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName285 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName286: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName286 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName287: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName287 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName288: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                untranslated2 = (onlyName288 : LocaleString).add(suffixText);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText3.set_text(untranslated2);
                this.descText.set_text(tool.InventItem.fromItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.skins[super.getEntryAt(this.curX, this.curY).i]).id, null).getGameplayDesc(null));
                this.lockedSprite.set_visible(false);
            }
        }
        if (super.getEntryAt(this.curX, this.curY) == null) {
            skin3 = null;
        } else {
            skin3 = this.skins[super.getEntryAt(this.curX, this.curY).i];
        }
        this.heroHead.heroHasHead = skin3.showHead;
        this.updateTextsPosition();
    }

    public override function getTitleText(): String {
        return GetText.inlineL113(Lang.t, "Sélectionnez votre style", null);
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
        var globalRightFlow: h2d.col.Point = Main.ME.localToGlobal(this.rightFlow);
        var globalRightFlowCenterX: Float = globalRightFlow.x + this.rightFlow.get_outerWidth() / 2.0;
        var globalRightFlowCenterY: Float = globalRightFlow.y + this.rightFlow.get_outerHeight() / 2.0;
        var skinContainer2: h2d.Object = this.skinContainer;
        var pixelScale: Float = this.get_pixelScale();
        skinContainer2.scaleX = pixelScale;
        skinContainer2.scaleY = pixelScale;
        var skinContainer3: h2d.Object = this.skinContainer;
        skinContainer3.x = globalRightFlowCenterX;
        var skinContainer4: h2d.Object = this.skinContainer;
        var y2: Float = globalRightFlowCenterY + Std.int(this.get_pixelScale() * 26.0);
        skinContainer4.y = y2;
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
            var maxWidthWanted: Float = this.rightFlow.get_innerWidth() - Std.int(this.get_pixelScale() * 10.0);
            descText2.maxWidthWanted = maxWidthWanted;
            descText2.onResize();
            nameText2.maxWidthWanted = maxWidthWanted;
            nameText2.onResize();
        }
        var nameText3: Text = this.nameText;
        var nameText4: Text = this.nameText;
        var x: Float = globalRightFlowCenterX - Std.int(nameText4.get_textWidth() * nameText4.scaleX) / 2.0;
        var y: Float = globalRightFlow.y + Std.int(this.get_pixelScale() * 10.0);
        nameText3.x = x;
        nameText3.y = y;
        var descText4: Text = this.descText;
        var descText5: Text = this.descText;
        var x2: Float = globalRightFlowCenterX - Std.int(descText5.get_textWidth() * descText5.scaleX) / 2.0;
        var value: Float = globalRightFlow.y + this.rightFlow.get_innerHeight();
        var descText3: Text = this.descText;
        var y2: Float = value - Std.int(descText3.get_textHeight() * descText3.scaleY) - Std.int(this.get_pixelScale() * 10.0);
        descText4.x = x2;
        descText4.y = y2;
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
        var exists: Bool = this.animationTracks.exists(trackName);
        if (!exists) {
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
        var exists: Bool = this.animationTracks.exists(trackName);
        if (!exists) {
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
