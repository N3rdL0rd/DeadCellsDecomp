// This file has been completely decompiled.
package ui.sel;

import ui.sel.GridSelector;
import ui.HUD;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import shader.ColorMap;
import shader.DirLighted;
import shader.GlowKey;
import shader.NormalMap;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Text;
import ui.icon.Icon;

class HeadSelector extends GridSelector {
    public var heroSpr: HSprite;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;
    public var headContainer: h2d.Object<Dynamic>;
    public var heads: Array<{ var head: tool.HeroHead; var id: String; }>;
    public var userSkin: String;
    public var userHead: String;
    public var curHeadId: Int;
    public var rightFlowHei: Int;
    public var rightFlowWid: Int;
    public var nameText: Text;
    public var descText: Text;
    public var hintText: Text;
    public var lockedSprite: HSprite;

    public function new() {
        this.rightFlowWid = 192;
        this.rightFlowHei = 192;
        this.userSkin = pr.Game.ME.user.heroSkin;
        this.userHead = pr.Game.ME.user.heroHeadSkin;
        super();
    }

    public override function get_wid(): Int {
        return 6;
    }

    public override function setControlLabel(): Void {
        var cond: (Void -> Bool) = null;
        super.createControlLabel([cast { acts: [14], label: Lang.t.get("Valider", null), cond: cond }, cast { acts: [16], label: Lang.t.get("Retour", null), cond: cond }]);
    }

    public override function pauseGame(): Void {
        HUD.ME.hide(null);
    }

    public override function initGrid(): Void {
        this.heads = ([] : Array<{ var head: tool.HeroHead; var id: String; }>);
        var i: Int = 0;
        this.headContainer = new h2d.Object<Dynamic>(this.root);
        this.createHeroSpr();
        var get2: SpriteLib = Assets.lib.get("atlas/customHead.atlas");
        var var13: Null<Float> = 0.5;
        var var14: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var headContainer2: h2d.Object<Dynamic> = this.headContainer;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "noHead", 0, null);
        if (headContainer2 != null) {
            headContainer2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var13, Float);
        pivot2.centerFactorY = cast(var14, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.lockedSprite = hSprite;
        this.lockedSprite.set_visible(false);
        var availableHeads: Array<{ var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }> = (cast Data.customHead.all : Array<{ var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }>).copy();
        for (headInf in availableHeads) {
            var heroHead: tool.HeroHead = null;
            if (pr.Game.ME.user.itemMeta.hasUnlockedItem(headInf.item)) {
                heroHead = this.createHeroHead(headInf);
            }
            i++;
            this.heads.push({ id: headInf.item, head: heroHead });
        }
        this.heads.sort((a: { var head: tool.HeroHead; var id: String; }, b: { var head: tool.HeroHead; var id: String; }) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1));
        super.initEntries(this.heads.length);
        for (i in 0...this.heads.length) {
            if (this.heads[i].id == this.userHead) {
                this.curHeadId = i;
                break;
            }
        }
        super.disableScrollTweenOnce();
        super.selectEntry(this.entries[this.curHeadId]);
    }

    public function createHeroSpr(): Void {
        this.heroSpr = null;
        var userSkinInfos: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = (cast pr.Game.ME.user.getHeroSkinInfos());
        var get2: SpriteLib = Assets.lib.get("atlas/heroSkins.atlas");
        var var12: Null<Float> = 0.5;
        var var13: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var headContainer2: h2d.Object<Dynamic> = this.headContainer;
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var12 == null) {
            var12 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, userSkinInfos.model + "_idle", 0, null);
        if (headContainer2 != null) {
            headContainer2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var12, Float);
        pivot2.centerFactorY = cast(var13, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        this.heroSpr = hSprite;
        this.heroSpr.get_anim().play(userSkinInfos.model + "_idle", null, null).loop(null);
        this.heroSpr.get_anim().genSpeed = 0.5;
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/heroSkins_tracks.json"));
        (cast this.heroSpr.addShader(new DirLighted()) : DirLighted);
        var normalMap: h3d.mat.Texture = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/heroSkins0_n.png", hxd.res.Image); }) : hxd.res.Image));
        normalMap.set_filter(h3d.mat.Filter.Nearest);
        var normalShader: NormalMap = new NormalMap(normalMap);
        (cast this.heroSpr.addShader(normalShader) : NormalMap);
        var skinInfo: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = Cdb.getSkinInfo(userSkinInfos.item);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = tool.CdbTypeConverter.getGlowData(cast skinInfo);
        var glowShader: GlowKey = (cast this.heroSpr.getShader(GlowKey) : GlowKey);
        if (glowShader == null) {
            glowShader = new GlowKey(null);
            (cast this.heroSpr.addShader(glowShader) : GlowKey);
        }
        glowShader.setGlowDatas(colorsData);
        var map: h3d.mat.Texture = Assets.getHeroColorMap(userSkinInfos);
        if (map != null) {
            (cast this.heroSpr.addShader(new ColorMap(map)) : ColorMap);
        }
    }

    public function createHeroHead(headInf: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }): tool.HeroHead {
        var heroHead: tool.HeroHead = pr.Game.ME.hero.createHead();
        heroHead.forcedCustomHead = headInf;
        heroHead.init(pr.Game.ME.curLevel, this.headContainer, true);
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
        this.hintText = Assets.makeText(Lang.t.untranslated(""), null, null, null);
        this.hintText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.hintText);
    }

    public override function isEntryLocked(i: Int): Bool {
        return !pr.Game.ME.user.itemMeta.hasUnlockedItem(this.heads[i].id);
    }

    public function isEntryIncompatible(i: Int): Bool {
        var heroSkin = Main.ME.user.getHeroSkinInfos();
        if (heroSkin == null) {
            return false;
        }
        var headId = this.heads[i].id;
        var incompatibleHeads = heroSkin.incompatibleHeads;
        var index = 0;
        while (index < incompatibleHeads.length) {
            if (incompatibleHeads[index++].head == headId) {
                return true;
            }
        }
        return !heroSkin.head;
    }

    public override function getIconBmp(i: Int, p: h2d.Object<Dynamic>): h2d.Object<Dynamic> {
        var icon: Icon = Icon.createItemIcon(this.heads[i].id, p);
        if (this.isEntryIncompatible(i)) {
            icon.alpha = 0.3;
        }
        return icon;
    }

    public function setHeadVisibility(head: { var head: tool.HeroHead; var id: String; }, visible: Bool): Void {
        if (head == null) {
            return;
        }
        if (head.head != null) {
            head.head.heroHasHead = visible;
        }
    }

    public override function beforeUpdateSelection(): Void {
        var var2: { var head: tool.HeroHead; var id: String; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]);
        this.setHeadVisibility(var2, false);
    }

    public override function updateRightFlow(): Void {
        var var13: { var head: tool.HeroHead; var id: String; };
        var var353: { var head: tool.HeroHead; var id: String; };
        var var383: { var head: tool.HeroHead; var id: String; };
        var var1905: { var head: tool.HeroHead; var id: String; };
        var heroSkin: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; };
        var var1928: { var head: tool.HeroHead; var id: String; };
        var var3453: { var head: tool.HeroHead; var id: String; };
        var var3470: { var head: tool.HeroHead; var id: String; };
        var var3488: { var head: tool.HeroHead; var id: String; };
        if (this.isEntryLocked(super.getEntryAt(this.curX, this.curY).i)) {
            this.nameText.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ", null));
            var unknown = "???";
            this.descText.set_text(unknown);
            this.hintText.set_text(tool.InventItem.fromItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]).id, null).getGameplayDesc(null));
            if (super.getEntryAt(this.curX, this.curY) == null) {
                var353 = null;
            } else {
                var353 = this.heads[super.getEntryAt(this.curX, this.curY).i];
            }
            this.setHeadVisibility(var353, false);
            this.lockedSprite.get_anim().stopWithoutStateAnims(null, 0);
            this.lockedSprite.set_visible(!this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i));
        } else {
            var var25: String;
            var var26: String;
            var var27: String;
            if (this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var nameText2: Text = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var383 = null;
                } else {
                    var383 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem2: tool.InventItem = tool.InventItem.fromItem(var383.id, null);
                var tier:String = null;
                var rpShortName = false;
                var var397: String;
                if (fromItem2.hasAffix("Legendary")) {
                    var langT: GetText = Lang.t;
                    var kind2: tool.InventItemKind = fromItem2.kind;
                    switch (kind2) {
                        case Weapon(_):
                            var onlyName: String = fromItem2.getOnlyName(rpShortName);
                            if (fromItem2.hasLevels()) {
                                var25 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var25 = "";
                            }
                            var25 = (onlyName : LocaleString).add(var25);
                        case Active(_):
                            var onlyName2: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName2 : LocaleString).add(suffixText);
                        case Talisman(_):
                            var onlyName3: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName3 : LocaleString).add(suffixText);
                        case BagItem(_):
                            var onlyName4: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName4 : LocaleString).add(suffixText);
                        case __D_Passive:
                            var25 = "";
                        case Consumable(_):
                            var onlyName5: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName5 : LocaleString).add(suffixText);
                        case PreciousLoot(_):
                            var onlyName6: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName6 : LocaleString).add(suffixText);
                        case Meta(_):
                            var onlyName7: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName7 : LocaleString).add(suffixText);
                        case Perk(_):
                            var onlyName8: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName8 : LocaleString).add(suffixText);
                        case Skin(_):
                            var onlyName9: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName9 : LocaleString).add(suffixText);
                        case Head(_):
                            var onlyName10: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName10 : LocaleString).add(suffixText);
                        case Aspect(_):
                            var onlyName11: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName11 : LocaleString).add(suffixText);
                        case BossRushStatueUnlock(_):
                            var onlyName12: String = fromItem2.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem2.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName12 : LocaleString).add(suffixText);
                    }
                    var397 = langT.untranslated("{" + var25 + "@LE}");
                } else {
                    if (fromItem2.hasAffix("Colorless")) {
                        var langT2: GetText = Lang.t;
                        var kind3: tool.InventItemKind = fromItem2.kind;
                        switch (kind3) {
                            case Weapon(_):
                                var onlyName13: String = fromItem2.getOnlyName(rpShortName);
                                if (fromItem2.hasLevels()) {
                                    var26 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var26 = "";
                                }
                                var26 = (onlyName13 : LocaleString).add(var26);
                            case Active(_):
                                var onlyName14: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName14 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName15: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName15 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName16: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName16 : LocaleString).add(suffixText);
                            case __D_Passive:
                                var26 = "";
                            case Consumable(_):
                                var onlyName17: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName17 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName18: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName18 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName19: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName19 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName20: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName20 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName21: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName21 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName22: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName22 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName23: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName23 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName24: String = fromItem2.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem2.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName24 : LocaleString).add(suffixText);
                        }
                        var397 = langT2.untranslated("{" + var26 + "@CL}");
                    } else {
                        var var58: Bool;
                        if (tier == null) {
                            if (fromItem2._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind4: tool.InventItemKind = fromItem2.kind;
                                switch (kind4) {
                                    case Weapon(var631):
                                        var26 = var631;
                                        var25 = var631;
                                    case Active(var632):
                                        var26 = var632;
                                        var25 = var632;
                                    case Talisman(var633):
                                        var26 = var633;
                                        var25 = var633;
                                    case BagItem(var634):
                                        var26 = var634;
                                        var25 = var634;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(var636):
                                        var26 = var636;
                                        var25 = var636;
                                    case PreciousLoot(var637):
                                        var26 = var637;
                                        var25 = var637;
                                    case Meta(var638):
                                        var26 = var638;
                                        var25 = var638;
                                    case Perk(var639):
                                        var26 = var639;
                                        var25 = var639;
                                    case Skin(var640):
                                        var26 = var640;
                                        var25 = var640;
                                    case Head(var641):
                                        var26 = var641;
                                        var25 = var641;
                                    case Aspect(var642):
                                        var26 = var642;
                                        var25 = var642;
                                    case BossRushStatueUnlock(var643):
                                        var26 = var643;
                                        var25 = var643;
                                }
                                fromItem2._itemData = dataItem.byId.get(var25);
                            }
                            var58 = fromItem2._itemData.tier1 != (var25 = null);
                        } else {
                            var58 = false;
                        }
                        if (var58) {
                            if (fromItem2._itemData == null) {
                                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = fromItem2.kind;
                                switch (kind5) {
                                    case Weapon(var653):
                                        var26 = var653;
                                        var25 = var653;
                                    case Active(var654):
                                        var26 = var654;
                                        var25 = var654;
                                    case Talisman(var655):
                                        var26 = var655;
                                        var25 = var655;
                                    case BagItem(var656):
                                        var26 = var656;
                                        var25 = var656;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(var658):
                                        var26 = var658;
                                        var25 = var658;
                                    case PreciousLoot(var659):
                                        var26 = var659;
                                        var25 = var659;
                                    case Meta(var660):
                                        var26 = var660;
                                        var25 = var660;
                                    case Perk(var661):
                                        var26 = var661;
                                        var25 = var661;
                                    case Skin(var662):
                                        var26 = var662;
                                        var25 = var662;
                                    case Head(var663):
                                        var26 = var663;
                                        var25 = var663;
                                    case Aspect(var664):
                                        var26 = var664;
                                        var25 = var664;
                                    case BossRushStatueUnlock(var665):
                                        var26 = var665;
                                        var25 = var665;
                                }
                                fromItem2._itemData = dataItem2.byId.get(var25);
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
                                            var27 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var27 = "";
                                        }
                                        var27 = (onlyName25 : LocaleString).add(var27);
                                    case Active(_):
                                        var onlyName26: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName26 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName27: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName27 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName28: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName28 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var27 = "";
                                    case Consumable(_):
                                        var onlyName29: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName29 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName30: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName30 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName31: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName31 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName32: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName32 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName33: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName33 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName34: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName34 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName35: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName35 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName36: String = fromItem2.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName36 : LocaleString).add(suffixText);
                                }
                                var397 = langT3.untranslated("{" + var27 + "@LE}");
                            } else {
                                if (fromItem2.hasAffix("Colorless")) {
                                    var langT4: GetText = Lang.t;
                                    var kind7: tool.InventItemKind = fromItem2.kind;
                                    switch (kind7) {
                                        case Weapon(_):
                                            var onlyName37: String = fromItem2.getOnlyName(deepShort);
                                            if (fromItem2.hasLevels()) {
                                                var27 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var27 = "";
                                            }
                                            var27 = (onlyName37 : LocaleString).add(var27);
                                        case Active(_):
                                            var onlyName38: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName38 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName39: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName39 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName40: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName40 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var27 = "";
                                        case Consumable(_):
                                            var onlyName41: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName41 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName42: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName42 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName43: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName43 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName44: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName44 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName45: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName45 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName46: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName46 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName47: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName47 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName48: String = fromItem2.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName48 : LocaleString).add(suffixText);
                                    }
                                    var397 = langT4.untranslated("{" + var27 + "@CL}");
                                } else {
                                    var var85: Bool;
                                    if (tier12 == null) {
                                        if (fromItem2._itemData == null) {
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind8: tool.InventItemKind = fromItem2.kind;
                                            switch (kind8) {
                                                case Weapon(var913):
                                                    var27 = var913;
                                                    var26 = var913;
                                                case Active(var914):
                                                    var27 = var914;
                                                    var26 = var914;
                                                case Talisman(var915):
                                                    var27 = var915;
                                                    var26 = var915;
                                                case BagItem(var916):
                                                    var27 = var916;
                                                    var26 = var916;
                                                case __D_Passive:
                                                    var26 = null;
                                                case Consumable(var918):
                                                    var27 = var918;
                                                    var26 = var918;
                                                case PreciousLoot(var919):
                                                    var27 = var919;
                                                    var26 = var919;
                                                case Meta(var920):
                                                    var27 = var920;
                                                    var26 = var920;
                                                case Perk(var921):
                                                    var27 = var921;
                                                    var26 = var921;
                                                case Skin(var922):
                                                    var27 = var922;
                                                    var26 = var922;
                                                case Head(var923):
                                                    var27 = var923;
                                                    var26 = var923;
                                                case Aspect(var924):
                                                    var27 = var924;
                                                    var26 = var924;
                                                case BossRushStatueUnlock(var925):
                                                    var27 = var925;
                                                    var26 = var925;
                                            }
                                            fromItem2._itemData = dataItem3.byId.get(var26);
                                        }
                                        var85 = fromItem2._itemData.tier1 != (var26 = null);
                                    } else {
                                        var85 = false;
                                    }
                                    if (var85) {
                                        if (fromItem2._itemData == null) {
                                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind9: tool.InventItemKind = fromItem2.kind;
                                            switch (kind9) {
                                                case Weapon(enumParam3503):
                                                    var26 = enumParam3503;
                                                case Active(enumParam3504):
                                                    var26 = enumParam3504;
                                                case Talisman(enumParam3505):
                                                    var26 = enumParam3505;
                                                case BagItem(enumParam3506):
                                                    var26 = enumParam3506;
                                                case __D_Passive:
                                                    var26 = null;
                                                case Consumable(enumParam3507):
                                                    var26 = enumParam3507;
                                                case PreciousLoot(enumParam3508):
                                                    var26 = enumParam3508;
                                                case Meta(enumParam3509):
                                                    var26 = enumParam3509;
                                                case Perk(enumParam3510):
                                                    var26 = enumParam3510;
                                                case Skin(enumParam3511):
                                                    var26 = enumParam3511;
                                                case Head(enumParam3512):
                                                    var26 = enumParam3512;
                                                case Aspect(enumParam3513):
                                                    var26 = enumParam3513;
                                                case BossRushStatueUnlock(enumParam3514):
                                                    var26 = enumParam3514;
                                            }
                                            fromItem2._itemData = dataItem4.byId.get(var26);
                                        }
                                        var397 = fromItem2.getHtmlName(fromItem2._itemData.tier1);
                                    } else {
                                        if (tier12 == "Brutality") {
                                            var langT5: GetText = Lang.t;
                                            var kind10: tool.InventItemKind = fromItem2.kind;
                                            switch (kind10) {
                                                case Weapon(_):
                                                    var onlyName49: String = fromItem2.getOnlyName(deepShort);
                                                    if (fromItem2.hasLevels()) {
                                                        var27 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var27 = "";
                                                    }
                                                    var27 = (onlyName49 : LocaleString).add(var27);
                                                case Active(_):
                                                    var onlyName50: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName50 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName51: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName51 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName52: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName52 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    var27 = "";
                                                case Consumable(_):
                                                    var onlyName53: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName53 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName54: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName54 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName55: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName55 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName56: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName56 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName57: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName57 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName58: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName58 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName59: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName59 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName60: String = fromItem2.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem2.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName60 : LocaleString).add(suffixText);
                                            }
                                            var397 = langT5.untranslated("{" + var27 + "@BR}");
                                        } else {
                                            if (tier12 == "Tactic") {
                                                var langT6: GetText = Lang.t;
                                                var kind11: tool.InventItemKind = fromItem2.kind;
                                                switch (kind11) {
                                                    case Weapon(_):
                                                        var onlyName61: String = fromItem2.getOnlyName(deepShort);
                                                        if (fromItem2.hasLevels()) {
                                                            var27 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var27 = "";
                                                        }
                                                        var27 = (onlyName61 : LocaleString).add(var27);
                                                    case Active(_):
                                                        var onlyName62: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName62 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var onlyName63: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName63 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var onlyName64: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName64 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        var27 = "";
                                                    case Consumable(_):
                                                        var onlyName65: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName65 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var onlyName66: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName66 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var onlyName67: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName67 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var onlyName68: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName68 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var onlyName69: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName69 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var onlyName70: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName70 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var onlyName71: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName71 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName72: String = fromItem2.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem2.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName72 : LocaleString).add(suffixText);
                                                }
                                                var397 = langT6.untranslated("{" + var27 + "@TA}");
                                            } else {
                                                if (tier12 == "Survival") {
                                                    var langT7: GetText = Lang.t;
                                                    var kind12: tool.InventItemKind = fromItem2.kind;
                                                    switch (kind12) {
                                                        case Weapon(_):
                                                            var onlyName73: String = fromItem2.getOnlyName(deepShort);
                                                            if (fromItem2.hasLevels()) {
                                                                var27 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var27 = "";
                                                            }
                                                            var27 = (onlyName73 : LocaleString).add(var27);
                                                        case Active(_):
                                                            var onlyName74: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName74 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName75: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName75 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName76: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName76 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            var27 = "";
                                                        case Consumable(_):
                                                            var onlyName77: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName77 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName78: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName78 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName79: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName79 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName80: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName80 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName81: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName81 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName82: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName82 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName83: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName83 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName84: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName84 : LocaleString).add(suffixText);
                                                    }
                                                    var397 = langT7.untranslated("{" + var27 + "@SU}");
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
                                                            var397 = (onlyName85 : LocaleString).add(suffixText);
                                                        case Active(_):
                                                            var onlyName86: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName86 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName87: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName87 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName88: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName88 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            var397 = "";
                                                        case Consumable(_):
                                                            var onlyName89: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName89 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName90: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName90 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName91: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName91 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName92: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName92 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName93: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName93 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName94: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName94 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName95: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName95 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName96: String = fromItem2.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem2.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var397 = (onlyName96 : LocaleString).add(suffixText);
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
                                            var26 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var26 = "";
                                        }
                                        var26 = (onlyName97 : LocaleString).add(var26);
                                    case Active(_):
                                        var onlyName98: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName98 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName99: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName99 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName100: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName100 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var26 = "";
                                    case Consumable(_):
                                        var onlyName101: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName101 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName102: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName102 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName103: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName103 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName104: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName104 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName105: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName105 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName106: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName106 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName107: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName107 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName108: String = fromItem2.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem2.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName108 : LocaleString).add(suffixText);
                                }
                                var397 = langT8.untranslated("{" + var26 + "@BR}");
                            } else {
                                if (tier == "Tactic") {
                                    var langT9: GetText = Lang.t;
                                    var kind15: tool.InventItemKind = fromItem2.kind;
                                    switch (kind15) {
                                        case Weapon(_):
                                            var onlyName109: String = fromItem2.getOnlyName(rpShortName);
                                            if (fromItem2.hasLevels()) {
                                                var26 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var26 = "";
                                            }
                                            var26 = (onlyName109 : LocaleString).add(var26);
                                        case Active(_):
                                            var onlyName110: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName110 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName111: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName111 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName112: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName112 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var26 = "";
                                        case Consumable(_):
                                            var onlyName113: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName113 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName114: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName114 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName115: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName115 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName116: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName116 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName117: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName117 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName118: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName118 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName119: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName119 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName120: String = fromItem2.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem2.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName120 : LocaleString).add(suffixText);
                                    }
                                    var397 = langT9.untranslated("{" + var26 + "@TA}");
                                } else {
                                    if (tier == "Survival") {
                                        var langT10: GetText = Lang.t;
                                        var kind16: tool.InventItemKind = fromItem2.kind;
                                        switch (kind16) {
                                            case Weapon(_):
                                                var onlyName121: String = fromItem2.getOnlyName(rpShortName);
                                                if (fromItem2.hasLevels()) {
                                                    var26 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var26 = "";
                                                }
                                                var26 = (onlyName121 : LocaleString).add(var26);
                                            case Active(_):
                                                var onlyName122: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName122 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName123: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName123 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName124: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName124 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var26 = "";
                                            case Consumable(_):
                                                var onlyName125: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName125 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName126: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName126 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName127: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName127 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName128: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName128 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName129: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName129 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName130: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName130 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName131: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName131 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName132: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName132 : LocaleString).add(suffixText);
                                        }
                                        var397 = langT10.untranslated("{" + var26 + "@SU}");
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
                                                var397 = (onlyName133 : LocaleString).add(suffixText);
                                            case Active(_):
                                                var onlyName134: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName134 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName135: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName135 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName136: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName136 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var397 = "";
                                            case Consumable(_):
                                                var onlyName137: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName137 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName138: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName138 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName139: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName139 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName140: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName140 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName141: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName141 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName142: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName142 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName143: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName143 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName144: String = fromItem2.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem2.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var397 = (onlyName144 : LocaleString).add(suffixText);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText2.set_text(var397);
                this.descText.set_text(GetText.inlineL113(Lang.t, "U35_INCOMPATIBLE_HEAD", null));
                var blank = "";
                this.hintText.set_text(blank);
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var1905 = null;
                } else {
                    var1905 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                this.setHeadVisibility(var1905, false);
                this.lockedSprite.get_anim().play("noHead", null, null).loop(null);
                this.lockedSprite.get_anim().genSpeed = 0.5;
                heroSkin = (cast Main.ME.user.getHeroSkinInfos());
                this.lockedSprite.set_visible(heroSkin == null || heroSkin.head);
            } else {
                var nameText3: Text = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var1928 = null;
                } else {
                    var1928 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem3: tool.InventItem = tool.InventItem.fromItem(var1928.id, null);
                var tier:String = null;
                var rpShortName = false;
                var var1942: String;
                if (fromItem3.hasAffix("Legendary")) {
                    var langT11: GetText = Lang.t;
                    var kind18: tool.InventItemKind = fromItem3.kind;
                    switch (kind18) {
                        case Weapon(_):
                            var onlyName145: String = fromItem3.getOnlyName(rpShortName);
                            if (fromItem3.hasLevels()) {
                                var25 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var25 = "";
                            }
                            var25 = (onlyName145 : LocaleString).add(var25);
                        case Active(_):
                            var onlyName146: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName146 : LocaleString).add(suffixText);
                        case Talisman(_):
                            var onlyName147: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName147 : LocaleString).add(suffixText);
                        case BagItem(_):
                            var onlyName148: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName148 : LocaleString).add(suffixText);
                        case __D_Passive:
                            var25 = "";
                        case Consumable(_):
                            var onlyName149: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName149 : LocaleString).add(suffixText);
                        case PreciousLoot(_):
                            var onlyName150: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName150 : LocaleString).add(suffixText);
                        case Meta(_):
                            var onlyName151: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName151 : LocaleString).add(suffixText);
                        case Perk(_):
                            var onlyName152: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName152 : LocaleString).add(suffixText);
                        case Skin(_):
                            var onlyName153: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName153 : LocaleString).add(suffixText);
                        case Head(_):
                            var onlyName154: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName154 : LocaleString).add(suffixText);
                        case Aspect(_):
                            var onlyName155: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName155 : LocaleString).add(suffixText);
                        case BossRushStatueUnlock(_):
                            var onlyName156: String = fromItem3.getOnlyName(rpShortName);
                            var suffixText: String;
                            if (fromItem3.hasLevels()) {
                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var25 = (onlyName156 : LocaleString).add(suffixText);
                    }
                    var1942 = langT11.untranslated("{" + var25 + "@LE}");
                } else {
                    if (fromItem3.hasAffix("Colorless")) {
                        var langT12: GetText = Lang.t;
                        var kind19: tool.InventItemKind = fromItem3.kind;
                        switch (kind19) {
                            case Weapon(_):
                                var onlyName157: String = fromItem3.getOnlyName(rpShortName);
                                if (fromItem3.hasLevels()) {
                                    var26 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var26 = "";
                                }
                                var26 = (onlyName157 : LocaleString).add(var26);
                            case Active(_):
                                var onlyName158: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName158 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName159: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName159 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName160: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName160 : LocaleString).add(suffixText);
                            case __D_Passive:
                                var26 = "";
                            case Consumable(_):
                                var onlyName161: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName161 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName162: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName162 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName163: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName163 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName164: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName164 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName165: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName165 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName166: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName166 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName167: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName167 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName168: String = fromItem3.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (fromItem3.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var26 = (onlyName168 : LocaleString).add(suffixText);
                        }
                        var1942 = langT12.untranslated("{" + var26 + "@CL}");
                    } else {
                        var var210: Bool;
                        if (tier == null) {
                            if (fromItem3._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind20: tool.InventItemKind = fromItem3.kind;
                                switch (kind20) {
                                    case Weapon(var2185):
                                        var26 = var2185;
                                        var25 = var2185;
                                    case Active(var2186):
                                        var26 = var2186;
                                        var25 = var2186;
                                    case Talisman(var2187):
                                        var26 = var2187;
                                        var25 = var2187;
                                    case BagItem(var2188):
                                        var26 = var2188;
                                        var25 = var2188;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(var2190):
                                        var26 = var2190;
                                        var25 = var2190;
                                    case PreciousLoot(var2191):
                                        var26 = var2191;
                                        var25 = var2191;
                                    case Meta(var2192):
                                        var26 = var2192;
                                        var25 = var2192;
                                    case Perk(var2193):
                                        var26 = var2193;
                                        var25 = var2193;
                                    case Skin(var2194):
                                        var26 = var2194;
                                        var25 = var2194;
                                    case Head(var2195):
                                        var26 = var2195;
                                        var25 = var2195;
                                    case Aspect(var2196):
                                        var26 = var2196;
                                        var25 = var2196;
                                    case BossRushStatueUnlock(var2197):
                                        var26 = var2197;
                                        var25 = var2197;
                                }
                                fromItem3._itemData = dataItem5.byId.get(var25);
                            }
                            var210 = fromItem3._itemData.tier1 != (var25 = null);
                        } else {
                            var210 = false;
                        }
                        if (var210) {
                            if (fromItem3._itemData == null) {
                                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind21: tool.InventItemKind = fromItem3.kind;
                                switch (kind21) {
                                    case Weapon(var2208):
                                        var26 = var2208;
                                        var25 = var2208;
                                    case Active(var2209):
                                        var26 = var2209;
                                        var25 = var2209;
                                    case Talisman(var2210):
                                        var26 = var2210;
                                        var25 = var2210;
                                    case BagItem(var2211):
                                        var26 = var2211;
                                        var25 = var2211;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(var2213):
                                        var26 = var2213;
                                        var25 = var2213;
                                    case PreciousLoot(var2214):
                                        var26 = var2214;
                                        var25 = var2214;
                                    case Meta(var2215):
                                        var26 = var2215;
                                        var25 = var2215;
                                    case Perk(var2216):
                                        var26 = var2216;
                                        var25 = var2216;
                                    case Skin(var2217):
                                        var26 = var2217;
                                        var25 = var2217;
                                    case Head(var2218):
                                        var26 = var2218;
                                        var25 = var2218;
                                    case Aspect(var2219):
                                        var26 = var2219;
                                        var25 = var2219;
                                    case BossRushStatueUnlock(var2220):
                                        var26 = var2220;
                                        var25 = var2220;
                                }
                                fromItem3._itemData = dataItem6.byId.get(var25);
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
                                            var27 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var27 = "";
                                        }
                                        var27 = (onlyName169 : LocaleString).add(var27);
                                    case Active(_):
                                        var onlyName170: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName170 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName171: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName171 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName172: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName172 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var27 = "";
                                    case Consumable(_):
                                        var onlyName173: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName173 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName174: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName174 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName175: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName175 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName176: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName176 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName177: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName177 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName178: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName178 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName179: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName179 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName180: String = fromItem3.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var27 = (onlyName180 : LocaleString).add(suffixText);
                                }
                                var1942 = langT13.untranslated("{" + var27 + "@LE}");
                            } else {
                                if (fromItem3.hasAffix("Colorless")) {
                                    var langT14: GetText = Lang.t;
                                    var kind23: tool.InventItemKind = fromItem3.kind;
                                    switch (kind23) {
                                        case Weapon(_):
                                            var onlyName181: String = fromItem3.getOnlyName(deepShort);
                                            if (fromItem3.hasLevels()) {
                                                var27 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var27 = "";
                                            }
                                            var27 = (onlyName181 : LocaleString).add(var27);
                                        case Active(_):
                                            var onlyName182: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName182 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName183: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName183 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName184: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName184 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var27 = "";
                                        case Consumable(_):
                                            var onlyName185: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName185 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName186: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName186 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName187: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName187 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName188: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName188 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName189: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName189 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName190: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName190 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName191: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName191 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName192: String = fromItem3.getOnlyName(deepShort);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var27 = (onlyName192 : LocaleString).add(suffixText);
                                    }
                                    var1942 = langT14.untranslated("{" + var27 + "@CL}");
                                } else {
                                    var var236: Bool;
                                    if (tier13 == null) {
                                        if (fromItem3._itemData == null) {
                                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind24: tool.InventItemKind = fromItem3.kind;
                                            switch (kind24) {
                                                case Weapon(var2469):
                                                    var27 = var2469;
                                                    var26 = var2469;
                                                case Active(var2470):
                                                    var27 = var2470;
                                                    var26 = var2470;
                                                case Talisman(var2471):
                                                    var27 = var2471;
                                                    var26 = var2471;
                                                case BagItem(var2472):
                                                    var27 = var2472;
                                                    var26 = var2472;
                                                case __D_Passive:
                                                    var26 = null;
                                                case Consumable(var2474):
                                                    var27 = var2474;
                                                    var26 = var2474;
                                                case PreciousLoot(var2475):
                                                    var27 = var2475;
                                                    var26 = var2475;
                                                case Meta(var2476):
                                                    var27 = var2476;
                                                    var26 = var2476;
                                                case Perk(var2477):
                                                    var27 = var2477;
                                                    var26 = var2477;
                                                case Skin(var2478):
                                                    var27 = var2478;
                                                    var26 = var2478;
                                                case Head(var2479):
                                                    var27 = var2479;
                                                    var26 = var2479;
                                                case Aspect(var2480):
                                                    var27 = var2480;
                                                    var26 = var2480;
                                                case BossRushStatueUnlock(var2481):
                                                    var27 = var2481;
                                                    var26 = var2481;
                                            }
                                            fromItem3._itemData = dataItem7.byId.get(var26);
                                        }
                                        var236 = fromItem3._itemData.tier1 != (var26 = null);
                                    } else {
                                        var236 = false;
                                    }
                                    if (var236) {
                                        if (fromItem3._itemData == null) {
                                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind25: tool.InventItemKind = fromItem3.kind;
                                            switch (kind25) {
                                                case Weapon(enumParam3515):
                                                    var26 = enumParam3515;
                                                case Active(enumParam3516):
                                                    var26 = enumParam3516;
                                                case Talisman(enumParam3517):
                                                    var26 = enumParam3517;
                                                case BagItem(enumParam3518):
                                                    var26 = enumParam3518;
                                                case __D_Passive:
                                                    var26 = null;
                                                case Consumable(enumParam3519):
                                                    var26 = enumParam3519;
                                                case PreciousLoot(enumParam3520):
                                                    var26 = enumParam3520;
                                                case Meta(enumParam3521):
                                                    var26 = enumParam3521;
                                                case Perk(enumParam3522):
                                                    var26 = enumParam3522;
                                                case Skin(enumParam3523):
                                                    var26 = enumParam3523;
                                                case Head(enumParam3524):
                                                    var26 = enumParam3524;
                                                case Aspect(enumParam3525):
                                                    var26 = enumParam3525;
                                                case BossRushStatueUnlock(enumParam3526):
                                                    var26 = enumParam3526;
                                            }
                                            fromItem3._itemData = dataItem8.byId.get(var26);
                                        }
                                        var1942 = fromItem3.getHtmlName(fromItem3._itemData.tier1);
                                    } else {
                                        if (tier13 == "Brutality") {
                                            var langT15: GetText = Lang.t;
                                            var kind26: tool.InventItemKind = fromItem3.kind;
                                            switch (kind26) {
                                                case Weapon(_):
                                                    var onlyName193: String = fromItem3.getOnlyName(deepShort);
                                                    if (fromItem3.hasLevels()) {
                                                        var27 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var27 = "";
                                                    }
                                                    var27 = (onlyName193 : LocaleString).add(var27);
                                                case Active(_):
                                                    var onlyName194: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName194 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName195: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName195 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName196: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName196 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    var27 = "";
                                                case Consumable(_):
                                                    var onlyName197: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName197 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName198: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName198 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName199: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName199 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName200: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName200 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName201: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName201 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName202: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName202 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName203: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName203 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName204: String = fromItem3.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (fromItem3.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var27 = (onlyName204 : LocaleString).add(suffixText);
                                            }
                                            var1942 = langT15.untranslated("{" + var27 + "@BR}");
                                        } else {
                                            if (tier13 == "Tactic") {
                                                var langT16: GetText = Lang.t;
                                                var kind27: tool.InventItemKind = fromItem3.kind;
                                                switch (kind27) {
                                                    case Weapon(_):
                                                        var onlyName205: String = fromItem3.getOnlyName(deepShort);
                                                        if (fromItem3.hasLevels()) {
                                                            var27 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var27 = "";
                                                        }
                                                        var27 = (onlyName205 : LocaleString).add(var27);
                                                    case Active(_):
                                                        var onlyName206: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName206 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var onlyName207: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName207 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var onlyName208: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName208 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        var27 = "";
                                                    case Consumable(_):
                                                        var onlyName209: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName209 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var onlyName210: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName210 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var onlyName211: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName211 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var onlyName212: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName212 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var onlyName213: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName213 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var onlyName214: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName214 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var onlyName215: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName215 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName216: String = fromItem3.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (fromItem3.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var27 = (onlyName216 : LocaleString).add(suffixText);
                                                }
                                                var1942 = langT16.untranslated("{" + var27 + "@TA}");
                                            } else {
                                                if (tier13 == "Survival") {
                                                    var langT17: GetText = Lang.t;
                                                    var kind28: tool.InventItemKind = fromItem3.kind;
                                                    switch (kind28) {
                                                        case Weapon(_):
                                                            var onlyName217: String = fromItem3.getOnlyName(deepShort);
                                                            if (fromItem3.hasLevels()) {
                                                                var27 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var27 = "";
                                                            }
                                                            var27 = (onlyName217 : LocaleString).add(var27);
                                                        case Active(_):
                                                            var onlyName218: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName218 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName219: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName219 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName220: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName220 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            var27 = "";
                                                        case Consumable(_):
                                                            var onlyName221: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName221 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName222: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName222 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName223: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName223 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName224: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName224 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName225: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName225 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName226: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName226 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName227: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName227 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName228: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var27 = (onlyName228 : LocaleString).add(suffixText);
                                                    }
                                                    var1942 = langT17.untranslated("{" + var27 + "@SU}");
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
                                                            var1942 = (onlyName229 : LocaleString).add(suffixText);
                                                        case Active(_):
                                                            var onlyName230: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName230 : LocaleString).add(suffixText);
                                                        case Talisman(_):
                                                            var onlyName231: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName231 : LocaleString).add(suffixText);
                                                        case BagItem(_):
                                                            var onlyName232: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName232 : LocaleString).add(suffixText);
                                                        case __D_Passive:
                                                            var1942 = "";
                                                        case Consumable(_):
                                                            var onlyName233: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName233 : LocaleString).add(suffixText);
                                                        case PreciousLoot(_):
                                                            var onlyName234: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName234 : LocaleString).add(suffixText);
                                                        case Meta(_):
                                                            var onlyName235: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName235 : LocaleString).add(suffixText);
                                                        case Perk(_):
                                                            var onlyName236: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName236 : LocaleString).add(suffixText);
                                                        case Skin(_):
                                                            var onlyName237: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName237 : LocaleString).add(suffixText);
                                                        case Head(_):
                                                            var onlyName238: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName238 : LocaleString).add(suffixText);
                                                        case Aspect(_):
                                                            var onlyName239: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName239 : LocaleString).add(suffixText);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName240: String = fromItem3.getOnlyName(deepShort);
                                                            var suffixText: String;
                                                            if (fromItem3.hasLevels()) {
                                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                suffixText = "";
                                                            }
                                                            var1942 = (onlyName240 : LocaleString).add(suffixText);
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
                                            var26 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var26 = "";
                                        }
                                        var26 = (onlyName241 : LocaleString).add(var26);
                                    case Active(_):
                                        var onlyName242: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName242 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName243: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName243 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName244: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName244 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var26 = "";
                                    case Consumable(_):
                                        var onlyName245: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName245 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName246: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName246 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName247: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName247 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName248: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName248 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName249: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName249 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName250: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName250 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName251: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName251 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName252: String = fromItem3.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (fromItem3.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var26 = (onlyName252 : LocaleString).add(suffixText);
                                }
                                var1942 = langT18.untranslated("{" + var26 + "@BR}");
                            } else {
                                if (tier == "Tactic") {
                                    var langT19: GetText = Lang.t;
                                    var kind31: tool.InventItemKind = fromItem3.kind;
                                    switch (kind31) {
                                        case Weapon(_):
                                            var onlyName253: String = fromItem3.getOnlyName(rpShortName);
                                            if (fromItem3.hasLevels()) {
                                                var26 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var26 = "";
                                            }
                                            var26 = (onlyName253 : LocaleString).add(var26);
                                        case Active(_):
                                            var onlyName254: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName254 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName255: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName255 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName256: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName256 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var26 = "";
                                        case Consumable(_):
                                            var onlyName257: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName257 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName258: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName258 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName259: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName259 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName260: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName260 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName261: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName261 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName262: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName262 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName263: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName263 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName264: String = fromItem3.getOnlyName(rpShortName);
                                            var suffixText: String;
                                            if (fromItem3.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var26 = (onlyName264 : LocaleString).add(suffixText);
                                    }
                                    var1942 = langT19.untranslated("{" + var26 + "@TA}");
                                } else {
                                    if (tier == "Survival") {
                                        var langT20: GetText = Lang.t;
                                        var kind32: tool.InventItemKind = fromItem3.kind;
                                        switch (kind32) {
                                            case Weapon(_):
                                                var onlyName265: String = fromItem3.getOnlyName(rpShortName);
                                                if (fromItem3.hasLevels()) {
                                                    var26 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var26 = "";
                                                }
                                                var26 = (onlyName265 : LocaleString).add(var26);
                                            case Active(_):
                                                var onlyName266: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName266 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName267: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName267 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName268: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName268 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var26 = "";
                                            case Consumable(_):
                                                var onlyName269: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName269 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName270: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName270 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName271: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName271 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName272: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName272 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName273: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName273 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName274: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName274 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName275: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName275 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName276: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var26 = (onlyName276 : LocaleString).add(suffixText);
                                        }
                                        var1942 = langT20.untranslated("{" + var26 + "@SU}");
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
                                                var1942 = (onlyName277 : LocaleString).add(suffixText);
                                            case Active(_):
                                                var onlyName278: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName278 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName279: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName279 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName280: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName280 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var1942 = "";
                                            case Consumable(_):
                                                var onlyName281: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName281 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName282: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName282 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName283: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName283 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName284: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName284 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName285: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName285 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName286: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName286 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName287: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName287 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName288: String = fromItem3.getOnlyName(rpShortName);
                                                var suffixText: String;
                                                if (fromItem3.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var1942 = (onlyName288 : LocaleString).add(suffixText);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText3.set_text(var1942);
                this.descText.set_text(tool.InventItem.fromItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]).id, null).getAmbiantDesc());
                this.hintText.set_text(tool.InventItem.fromItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]).id, null).getGameplayDesc(null));
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var3488 = null;
                } else {
                    var3488 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                this.setHeadVisibility(var3488, true);
                this.lockedSprite.set_visible(false);
            }
        }
        this.updateTextsPosition();
    }

    public override function getTitleText(): String {
        return GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_UI_TITLE", null);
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
        var headContainer2: h2d.Object<Dynamic> = this.headContainer;
        var pixelScale: Float = this.get_pixelScale();
        headContainer2.posChanged = true;
        headContainer2.scaleX = pixelScale;
        headContainer2.posChanged = true;
        headContainer2.scaleY = pixelScale;
        var headContainer3: h2d.Object<Dynamic> = this.headContainer;
        headContainer3.posChanged = true;
        headContainer3.x = globalRightFlowCenterX;
        var headContainer4: h2d.Object<Dynamic> = this.headContainer;
        var var92: Float = globalRightFlowCenterY + Std.int(this.get_pixelScale() * 26.0);
        headContainer4.posChanged = true;
        headContainer4.y = var92;
        this.updateTextsPosition(true);
    }

    public function updateTextsPosition(resize: Bool = false): Void {
        var globalRightFlow: h2d.col.Point = Main.ME.localToGlobal(this.rightFlow);
        var globalRightFlowCenterX: Float = globalRightFlow.x + this.rightFlow.get_outerWidth() / 2.0;
        var globalRightFlowCenterY: Float = globalRightFlow.y + this.rightFlow.get_outerHeight() / 2.0;
        if (resize) {
            var nameText2: Text = this.nameText;
            var hintText2: Text = this.hintText;
            var descText2: Text = this.descText;
            var var43: Float = this.rightFlow.get_innerWidth() - Std.int(this.get_pixelScale() * 10.0);
            descText2.maxWidthWanted = var43;
            descText2.onResize();
            hintText2.maxWidthWanted = var43;
            hintText2.onResize();
            nameText2.maxWidthWanted = var43;
            nameText2.onResize();
            this.nameText.onResize();
            this.descText.onResize();
            this.hintText.onResize();
        }
        var nameText3: Text = this.nameText;
        var nameText4: Text = this.nameText;
        var var55: Float = globalRightFlowCenterX - Std.int(nameText4.get_textWidth() * nameText4.scaleX) / 2.0;
        var var61: Float = globalRightFlow.y + Std.int(this.get_pixelScale() * 10.0);
        nameText3.posChanged = true;
        nameText3.x = var55;
        nameText3.posChanged = true;
        nameText3.y = var61;
        var descText3: Text = this.descText;
        var descText4: Text = this.descText;
        var var73: Float = globalRightFlowCenterX - Std.int(descText4.get_textWidth() * descText4.scaleX) / 2.0;
        var var78: Float = globalRightFlow.y + this.rightFlow.get_innerHeight();
        var descText5: Text = this.descText;
        var var86: Float = var78 - Std.int(descText5.get_textHeight() * descText5.scaleY);
        var hintText3: Text = this.hintText;
        var var98: Float = var86 - Std.int(hintText3.get_textHeight() * hintText3.scaleY) - 2 * Std.int(this.get_pixelScale() * 10.0);
        descText3.posChanged = true;
        descText3.x = var73;
        descText3.posChanged = true;
        descText3.y = var98;
        var hintText4: Text = this.hintText;
        var hintText5: Text = this.hintText;
        var var111: Float = globalRightFlowCenterX - Std.int(hintText5.get_textWidth() * hintText5.scaleX) / 2.0;
        var var116: Float = globalRightFlow.y + this.rightFlow.get_innerHeight();
        var hintText6: Text = this.hintText;
        var var131: Float = var116 - Std.int(hintText6.get_textHeight() * hintText6.scaleY) - Std.int(this.get_pixelScale() * 10.0);
        hintText4.posChanged = true;
        hintText4.x = var111;
        hintText4.posChanged = true;
        hintText4.y = var131;
    }

    public override function onValidate(): Void {
        var curHead: { var head: tool.HeroHead; var id: String; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]);
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem(curHead.id) && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
            this.userHead = curHead.id;
            super.onValidate();
            return;
        }
    }

    public override function close(): Void {
        if (this.userHead != pr.Game.ME.user.heroHeadSkin) {
            pr.Game.ME.hero.heroHead.dispose();
            var user2: User = Main.ME.user;
            var var45: String = this.userHead;
            if (var45 == null) {
                var45 = "BaseFlame";
            }
            try {
                if ((cast Data.item.byId.get(var45) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) == null) {
                    var45 = "BaseFlame";
                }
            } catch (get2:Dynamic) {
                var45 = "BaseFlame";
            }
            var group2: Int = (cast Data.item.byId.get(var45) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
            if (group2 != 14) {
                throw var45 + " is not a Skin ID !";
            }
            user2.heroHeadSkin = var45;
            pr.Game.ME.hero.heroHead = pr.Game.ME.hero.createHead();
            pr.Game.ME.hero.heroHead.init(pr.Game.ME.curLevel, null);
            var heroSkin: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = (cast Main.ME.user.getHeroSkinInfos());
            pr.Game.ME.hero.heroHead.heroHasHead = heroSkin == null || heroSkin.head;
        }
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        pr.Game.ME.curLevel.viewport.closeFocus();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        pr.Game.ME.hud.show(null);
        super.close();
    }

    public function getHeadX(): Float {
        var v: Float = this.heroSpr.x - this.heroSpr.frameData.realWid * this.heroSpr.pivot.centerFactorX;
        var b: Array<Int> = (this.animationTracks.get(this.heroSpr.groupName) : haxe.ds.StringMap<Dynamic>).get("headBone");
        if (b == null) {
            return 0.0;
        }
        v += (b : tool.AnimationTrack.AnimationTrack).x(this.heroSpr.frame);
        return v;
    }

    public function getHeadY(): Float {
        var v: Float = this.heroSpr.y - this.heroSpr.frameData.realHei * this.heroSpr.pivot.centerFactorY;
        var b: Array<Int> = (this.animationTracks.get(this.heroSpr.groupName) : haxe.ds.StringMap<Dynamic>).get("headBone");
        if (b == null) {
            return 0.0;
        }
        v += (b : tool.AnimationTrack.AnimationTrack).y(this.heroSpr.frame);
        return v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        for (h in this.heads) {
            var heroHead: tool.HeroHead;
            heroHead = h.head;
            if (heroHead != null) {
                heroHead.setForcedPos(this.getHeadX(), this.getHeadY() - 3.0);
                heroHead.updateHeadFx(this.ftime);
                heroHead.postUpdate();
            }
        }
        var lockedSprite2: HSprite = this.lockedSprite;
        var var19: Float = this.getHeadX() + 3.0;
        var headY: Float = this.getHeadY();
        lockedSprite2.posChanged = true;
        lockedSprite2.x = var19;
        lockedSprite2.posChanged = true;
        lockedSprite2.y = headY;
    }
}
