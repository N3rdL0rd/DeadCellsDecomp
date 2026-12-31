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
    public var headContainer: h2d.Object;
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
        this.headContainer = new h2d.Object(this.root);
        this.createHeroSpr();
        var get2: SpriteLib = Assets.lib.get("atlas/customHead.atlas");
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var headContainer: h2d.Object = this.headContainer;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "noHead", 0, null);
        if (headContainer != null) {
            headContainer.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.lockedSprite = hSprite;
        this.lockedSprite.set_visible(false);
        var availableHeads: Array<{ var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }> = (cast Data.customHead.all : Array<{ var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }>).copy();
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
        var userSkinInfos: Rows.SkinRow = (cast pr.Game.ME.user.getHeroSkinInfos());
        var get2: SpriteLib = Assets.lib.get("atlas/heroSkins.atlas");
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var headContainer: h2d.Object = this.headContainer;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, userSkinInfos.model + "_idle", 0, null);
        if (headContainer != null) {
            headContainer.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.heroSpr = hSprite;
        this.heroSpr.get_anim().play(userSkinInfos.model + "_idle", null, null).loop(null);
        this.heroSpr.get_anim().genSpeed = 0.5;
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/heroSkins_tracks.json"));
        (cast this.heroSpr.addShader(new DirLighted()) : DirLighted);
        var normalMap: h3d.mat.Texture = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/heroSkins0_n.png", hxd.res.Image); }) : hxd.res.Image));
        normalMap.set_filter(h3d.mat.Data.Filter.Nearest);
        var normalShader: NormalMap = new NormalMap(normalMap);
        (cast this.heroSpr.addShader(normalShader) : NormalMap);
        var skinInfo: Rows.SkinRow = Cdb.getSkinInfo(userSkinInfos.item);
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

    public function createHeroHead(headInf: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }): tool.HeroHead {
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
        this.hintText = Assets.makeText(Lang.t.untranslated(""), null, null, null);
        this.hintText.set_textAlign(h2d.Text.Align.MultilineCenter);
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

    public override function getIconBmp(i: Int, p: h2d.Object): h2d.Object {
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
        var head2: { var head: tool.HeroHead; var id: String; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]);
        this.setHeadVisibility(head2, false);
    }

    public override function updateRightFlow(): Void {
        var info: { var head: tool.HeroHead; var id: String; };
        var head2: { var head: tool.HeroHead; var id: String; };
        var head3: { var head: tool.HeroHead; var id: String; };
        var head4: { var head: tool.HeroHead; var id: String; };
        var heroSkin: Rows.SkinRow;
        var head5: { var head: tool.HeroHead; var id: String; };
        var info2: { var head: tool.HeroHead; var id: String; };
        var info3: { var head: tool.HeroHead; var id: String; };
        var head6: { var head: tool.HeroHead; var id: String; };
        if (this.isEntryLocked(super.getEntryAt(this.curX, this.curY).i)) {
            this.nameText.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ", null));
            var unknown = "???";
            this.descText.set_text(unknown);
            this.hintText.set_text(tool.InventItem.fromItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]).id, null).getGameplayDesc(null));
            if (super.getEntryAt(this.curX, this.curY) == null) {
                head2 = null;
            } else {
                head2 = this.heads[super.getEntryAt(this.curX, this.curY).i];
            }
            this.setHeadVisibility(head2, false);
            this.lockedSprite.get_anim().stopWithoutStateAnims(null, 0);
            this.lockedSprite.set_visible(!this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i));
        } else {
            var str: String;
            var enumParam: String;
            var str2: String;
            if (this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                var nameText2: Text = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    head3 = null;
                } else {
                    head3 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem2: tool.InventItem = tool.InventItem.fromItem(head3.id, null);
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
                                    case Weapon(var631):
                                        enumParam = var631;
                                        str = var631;
                                    case Active(var632):
                                        enumParam = var632;
                                        str = var632;
                                    case Talisman(var633):
                                        enumParam = var633;
                                        str = var633;
                                    case BagItem(var634):
                                        enumParam = var634;
                                        str = var634;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var636):
                                        enumParam = var636;
                                        str = var636;
                                    case PreciousLoot(var637):
                                        enumParam = var637;
                                        str = var637;
                                    case Meta(var638):
                                        enumParam = var638;
                                        str = var638;
                                    case Perk(var639):
                                        enumParam = var639;
                                        str = var639;
                                    case Skin(var640):
                                        enumParam = var640;
                                        str = var640;
                                    case Head(var641):
                                        enumParam = var641;
                                        str = var641;
                                    case Aspect(var642):
                                        enumParam = var642;
                                        str = var642;
                                    case BossRushStatueUnlock(var643):
                                        enumParam = var643;
                                        str = var643;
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
                                    case Weapon(var653):
                                        enumParam = var653;
                                        str = var653;
                                    case Active(var654):
                                        enumParam = var654;
                                        str = var654;
                                    case Talisman(var655):
                                        enumParam = var655;
                                        str = var655;
                                    case BagItem(var656):
                                        enumParam = var656;
                                        str = var656;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var658):
                                        enumParam = var658;
                                        str = var658;
                                    case PreciousLoot(var659):
                                        enumParam = var659;
                                        str = var659;
                                    case Meta(var660):
                                        enumParam = var660;
                                        str = var660;
                                    case Perk(var661):
                                        enumParam = var661;
                                        str = var661;
                                    case Skin(var662):
                                        enumParam = var662;
                                        str = var662;
                                    case Head(var663):
                                        enumParam = var663;
                                        str = var663;
                                    case Aspect(var664):
                                        enumParam = var664;
                                        str = var664;
                                    case BossRushStatueUnlock(var665):
                                        enumParam = var665;
                                        str = var665;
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
                                                case Weapon(var913):
                                                    str2 = var913;
                                                    enumParam = var913;
                                                case Active(var914):
                                                    str2 = var914;
                                                    enumParam = var914;
                                                case Talisman(var915):
                                                    str2 = var915;
                                                    enumParam = var915;
                                                case BagItem(var916):
                                                    str2 = var916;
                                                    enumParam = var916;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(var918):
                                                    str2 = var918;
                                                    enumParam = var918;
                                                case PreciousLoot(var919):
                                                    str2 = var919;
                                                    enumParam = var919;
                                                case Meta(var920):
                                                    str2 = var920;
                                                    enumParam = var920;
                                                case Perk(var921):
                                                    str2 = var921;
                                                    enumParam = var921;
                                                case Skin(var922):
                                                    str2 = var922;
                                                    enumParam = var922;
                                                case Head(var923):
                                                    str2 = var923;
                                                    enumParam = var923;
                                                case Aspect(var924):
                                                    str2 = var924;
                                                    enumParam = var924;
                                                case BossRushStatueUnlock(var925):
                                                    str2 = var925;
                                                    enumParam = var925;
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
                                                case Weapon(enumParam3503):
                                                    enumParam = enumParam3503;
                                                case Active(enumParam3504):
                                                    enumParam = enumParam3504;
                                                case Talisman(enumParam3505):
                                                    enumParam = enumParam3505;
                                                case BagItem(enumParam3506):
                                                    enumParam = enumParam3506;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam3507):
                                                    enumParam = enumParam3507;
                                                case PreciousLoot(enumParam3508):
                                                    enumParam = enumParam3508;
                                                case Meta(enumParam3509):
                                                    enumParam = enumParam3509;
                                                case Perk(enumParam3510):
                                                    enumParam = enumParam3510;
                                                case Skin(enumParam3511):
                                                    enumParam = enumParam3511;
                                                case Head(enumParam3512):
                                                    enumParam = enumParam3512;
                                                case Aspect(enumParam3513):
                                                    enumParam = enumParam3513;
                                                case BossRushStatueUnlock(enumParam3514):
                                                    enumParam = enumParam3514;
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
                this.descText.set_text(GetText.inlineL113(Lang.t, "U35_INCOMPATIBLE_HEAD", null));
                var blank = "";
                this.hintText.set_text(blank);
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    head4 = null;
                } else {
                    head4 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                this.setHeadVisibility(head4, false);
                this.lockedSprite.get_anim().play("noHead", null, null).loop(null);
                this.lockedSprite.get_anim().genSpeed = 0.5;
                heroSkin = (cast Main.ME.user.getHeroSkinInfos());
                this.lockedSprite.set_visible(heroSkin == null || heroSkin.head);
            } else {
                var nameText3: Text = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    head5 = null;
                } else {
                    head5 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                var fromItem3: tool.InventItem = tool.InventItem.fromItem(head5.id, null);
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
                                    case Weapon(var2185):
                                        enumParam = var2185;
                                        str = var2185;
                                    case Active(var2186):
                                        enumParam = var2186;
                                        str = var2186;
                                    case Talisman(var2187):
                                        enumParam = var2187;
                                        str = var2187;
                                    case BagItem(var2188):
                                        enumParam = var2188;
                                        str = var2188;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var2190):
                                        enumParam = var2190;
                                        str = var2190;
                                    case PreciousLoot(var2191):
                                        enumParam = var2191;
                                        str = var2191;
                                    case Meta(var2192):
                                        enumParam = var2192;
                                        str = var2192;
                                    case Perk(var2193):
                                        enumParam = var2193;
                                        str = var2193;
                                    case Skin(var2194):
                                        enumParam = var2194;
                                        str = var2194;
                                    case Head(var2195):
                                        enumParam = var2195;
                                        str = var2195;
                                    case Aspect(var2196):
                                        enumParam = var2196;
                                        str = var2196;
                                    case BossRushStatueUnlock(var2197):
                                        enumParam = var2197;
                                        str = var2197;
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
                                    case Weapon(var2208):
                                        enumParam = var2208;
                                        str = var2208;
                                    case Active(var2209):
                                        enumParam = var2209;
                                        str = var2209;
                                    case Talisman(var2210):
                                        enumParam = var2210;
                                        str = var2210;
                                    case BagItem(var2211):
                                        enumParam = var2211;
                                        str = var2211;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var2213):
                                        enumParam = var2213;
                                        str = var2213;
                                    case PreciousLoot(var2214):
                                        enumParam = var2214;
                                        str = var2214;
                                    case Meta(var2215):
                                        enumParam = var2215;
                                        str = var2215;
                                    case Perk(var2216):
                                        enumParam = var2216;
                                        str = var2216;
                                    case Skin(var2217):
                                        enumParam = var2217;
                                        str = var2217;
                                    case Head(var2218):
                                        enumParam = var2218;
                                        str = var2218;
                                    case Aspect(var2219):
                                        enumParam = var2219;
                                        str = var2219;
                                    case BossRushStatueUnlock(var2220):
                                        enumParam = var2220;
                                        str = var2220;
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
                                                case Weapon(var2469):
                                                    str2 = var2469;
                                                    enumParam = var2469;
                                                case Active(var2470):
                                                    str2 = var2470;
                                                    enumParam = var2470;
                                                case Talisman(var2471):
                                                    str2 = var2471;
                                                    enumParam = var2471;
                                                case BagItem(var2472):
                                                    str2 = var2472;
                                                    enumParam = var2472;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(var2474):
                                                    str2 = var2474;
                                                    enumParam = var2474;
                                                case PreciousLoot(var2475):
                                                    str2 = var2475;
                                                    enumParam = var2475;
                                                case Meta(var2476):
                                                    str2 = var2476;
                                                    enumParam = var2476;
                                                case Perk(var2477):
                                                    str2 = var2477;
                                                    enumParam = var2477;
                                                case Skin(var2478):
                                                    str2 = var2478;
                                                    enumParam = var2478;
                                                case Head(var2479):
                                                    str2 = var2479;
                                                    enumParam = var2479;
                                                case Aspect(var2480):
                                                    str2 = var2480;
                                                    enumParam = var2480;
                                                case BossRushStatueUnlock(var2481):
                                                    str2 = var2481;
                                                    enumParam = var2481;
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
                                                case Weapon(enumParam3515):
                                                    enumParam = enumParam3515;
                                                case Active(enumParam3516):
                                                    enumParam = enumParam3516;
                                                case Talisman(enumParam3517):
                                                    enumParam = enumParam3517;
                                                case BagItem(enumParam3518):
                                                    enumParam = enumParam3518;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam3519):
                                                    enumParam = enumParam3519;
                                                case PreciousLoot(enumParam3520):
                                                    enumParam = enumParam3520;
                                                case Meta(enumParam3521):
                                                    enumParam = enumParam3521;
                                                case Perk(enumParam3522):
                                                    enumParam = enumParam3522;
                                                case Skin(enumParam3523):
                                                    enumParam = enumParam3523;
                                                case Head(enumParam3524):
                                                    enumParam = enumParam3524;
                                                case Aspect(enumParam3525):
                                                    enumParam = enumParam3525;
                                                case BossRushStatueUnlock(enumParam3526):
                                                    enumParam = enumParam3526;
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
                this.descText.set_text(tool.InventItem.fromItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]).id, null).getAmbiantDesc());
                this.hintText.set_text(tool.InventItem.fromItem((super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]).id, null).getGameplayDesc(null));
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    head6 = null;
                } else {
                    head6 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                this.setHeadVisibility(head6, true);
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
        var headContainer2: h2d.Object = this.headContainer;
        var pixelScale: Float = this.get_pixelScale();
        headContainer2.scaleX = pixelScale;
        headContainer2.scaleY = pixelScale;
        var headContainer3: h2d.Object = this.headContainer;
        headContainer3.x = globalRightFlowCenterX;
        var headContainer4: h2d.Object = this.headContainer;
        var y2: Float = globalRightFlowCenterY + Std.int(this.get_pixelScale() * 26.0);
        headContainer4.y = y2;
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
            var maxWidthWanted: Float = this.rightFlow.get_innerWidth() - Std.int(this.get_pixelScale() * 10.0);
            descText2.maxWidthWanted = maxWidthWanted;
            descText2.onResize();
            hintText2.maxWidthWanted = maxWidthWanted;
            hintText2.onResize();
            nameText2.maxWidthWanted = maxWidthWanted;
            nameText2.onResize();
            this.nameText.onResize();
            this.descText.onResize();
            this.hintText.onResize();
        }
        var nameText3: Text = this.nameText;
        var nameText4: Text = this.nameText;
        var x: Float = globalRightFlowCenterX - Std.int(nameText4.get_textWidth() * nameText4.scaleX) / 2.0;
        var y: Float = globalRightFlow.y + Std.int(this.get_pixelScale() * 10.0);
        nameText3.x = x;
        nameText3.y = y;
        var descText3: Text = this.descText;
        var descText4: Text = this.descText;
        var x2: Float = globalRightFlowCenterX - Std.int(descText4.get_textWidth() * descText4.scaleX) / 2.0;
        var value: Float = globalRightFlow.y + this.rightFlow.get_innerHeight();
        var descText5: Text = this.descText;
        var value2: Float = value - Std.int(descText5.get_textHeight() * descText5.scaleY);
        var hintText3: Text = this.hintText;
        var y2: Float = value2 - Std.int(hintText3.get_textHeight() * hintText3.scaleY) - 2 * Std.int(this.get_pixelScale() * 10.0);
        descText3.x = x2;
        descText3.y = y2;
        var hintText4: Text = this.hintText;
        var hintText5: Text = this.hintText;
        var x3: Float = globalRightFlowCenterX - Std.int(hintText5.get_textWidth() * hintText5.scaleX) / 2.0;
        var value3: Float = globalRightFlow.y + this.rightFlow.get_innerHeight();
        var hintText6: Text = this.hintText;
        var y3: Float = value3 - Std.int(hintText6.get_textHeight() * hintText6.scaleY) - Std.int(this.get_pixelScale() * 10.0);
        hintText4.x = x3;
        hintText4.y = y3;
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
            var user: User = Main.ME.user;
            var userHead: String = this.userHead;
            if (userHead == null) {
                userHead = "BaseFlame";
            }
            try {
                if ((cast Data.item.byId.get(userHead) : Rows.ItemRow2) == null) {
                    userHead = "BaseFlame";
                }
            } catch (get2:Dynamic) {
                userHead = "BaseFlame";
            }
            var group: Int = (cast Data.item.byId.get(userHead) : Rows.ItemRow2).group;
            if (group != 14) {
                throw userHead + " is not a Skin ID !";
            }
            @:bypassAccessor user.heroHeadSkin = userHead;
            pr.Game.ME.hero.heroHead = pr.Game.ME.hero.createHead();
            pr.Game.ME.hero.heroHead.init(pr.Game.ME.curLevel, null);
            var heroSkin: Rows.SkinRow = (cast Main.ME.user.getHeroSkinInfos());
            pr.Game.ME.hero.heroHead.heroHasHead = heroSkin == null || heroSkin.head;
        }
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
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
        var lockedSprite: HSprite = this.lockedSprite;
        var x: Float = this.getHeadX() + 3.0;
        var headY: Float = this.getHeadY();
        lockedSprite.x = x;
        lockedSprite.y = headY;
    }
}
