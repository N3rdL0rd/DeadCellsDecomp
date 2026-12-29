// This file has been completely decompiled.
package ui;

import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import ui.Text;

class Loading extends h2d.Layers {
    public static var LLD: { var desc: String; var level: String; };

    public var w: Int;
    public var h: Int;
    public var bgMask: h2d.Graphics;
    public var loadingFlow: h2d.Flow;
    public var spr: HSprite;
    public var text: Text;
    public var lvlContent: h2d.Object<Dynamic>;
    public var lvlBmp: h2d.Bitmap;
    public var lvlFlow: h2d.Flow;
    public var subFlow: h2d.Flow;
    public var lvlName: Text;
    public var lvlDesc: Text;
    public var lvlTexts: Array<Text>;
    public var lines: Array<h2d.Graphics>;
    public var tgCorners: h2d.TileGroup;
    public var cornerTile: h2d.Tile;

    public function new(p: h2d.Object<Dynamic>) {
        super(p);
        this.bgMask = new h2d.Graphics(null);
        super.addChildAt(this.bgMask, 0);
        this.loadingFlow = new h2d.Flow(null);
        this.loadingFlow.set_verticalAlign(h2d.FlowAlign.Middle);
        super.addChildAt(this.loadingFlow, 100);
        var loadingFlow2: h2d.Flow = this.loadingFlow;
        var zzSmooth0: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.loading, "loading", 0, null);
        if (loadingFlow2 != null) {
            loadingFlow2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        hSprite.get_anim().play("loading", 99999, null);
        this.spr = hSprite;
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.33;
        }
        this.setColor(null);
    }

    public function addText(): Void {
        if (this.text != null) {
            var text2: Text = this.text;
            if (text2 != null && text2.parent != null) {
                text2.parent.removeChild(text2);
            }
        }
        this.text = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "Chargement...", null), null, this.loadingFlow, null);
    }

    public function setColor(col: Null<Int>): Void {
        this.bgMask.clear();
        this.bgMask.beginFill(col != null ? cast(col, Int) : 0);
        this.bgMask.drawRect(0.0, 0.0, 1.0, 1.0);
    }

    public function setDispData(data: { @:optional var bossRuneActivated: Null<Int>; @:optional var gameTimeS: Null<Float>; @:optional var level: String; }): Void {
        var level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = null;
        if (data != null) {
            level_ = Data.level.byId.get(data.level);
        }
        if (level_ != null && level_.group != 0 && level_.group != 1 && level_.id != "RichterCastle") {
            level_ = null;
        }
        if (this.lvlContent != null) {
            var lvlContent2: h2d.Object<Dynamic> = this.lvlContent;
            if (lvlContent2 != null && lvlContent2.parent != null) {
                lvlContent2.parent.removeChild(lvlContent2);
            }
        }
        this.lvlContent = null;
        this.lvlBmp = null;
        this.lvlFlow = null;
        this.subFlow = null;
        this.lvlName = null;
        this.lvlDesc = null;
        this.lvlTexts = null;
        this.tgCorners = null;
        this.lines = null;
        if (level_ == null) {
            this.setColor(null);
            return;
        }
        this.lvlContent = new h2d.Object<Dynamic>(null);
        super.addChildAt(this.lvlContent, 1);
        var color: Null<Int> = (level_.props.loadingColor == null ? 0 : level_.props.loadingColor);
        var tile: h2d.Tile = Assets.getLevelBanner(level_);
        if (tile == null && level_.group == 1) {
            var image: hxd.res.Image = (level_.dlc == "Purple" ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("textures/loadingScreens/CollectorPurple.png", hxd.res.Image); }) : hxd.res.Image) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("textures/loadingScreens/Collector.png", hxd.res.Image); }) : hxd.res.Image));
            tile = image.toTile().sub(0, 0, 640, 180);
            color = 531499;
        }
        if (tile != null) {
            this.lvlBmp = new h2d.Bitmap(tile, this.lvlContent);
        }
        this.setColor(color);
        this.lvlFlow = new h2d.Flow(this.lvlContent);
        this.lvlFlow.set_isVertical(true);
        this.lines = ([] : Array<h2d.Graphics>);
        this.lvlTexts = ([] : Array<Text>);
        this.lvlName = new Text(this.lvlFlow, false, true);
        var lvlName2: Text = this.lvlName;
        var caption: String;
        caption = Lang.t.get(level_.name, null).toUpperCase();
        lvlName2.set_text(caption);
        this.lvlName.set_textAlign(h2d.Align.Center);
        this.addLine();
        var descText: String = null;
        if (level_.loreDescriptions.length > 0) {
            descText = level_.loreDescriptions[Std.random(level_.loreDescriptions.length)].text;
        }
        if (descText == null && level_.group == 1) {
            var texts: Array<String> = ["Un voyage bien préparé, c'est la clé du succès !", "Même les héros ont besoin d'un peu de repos.", "Prendre soin de son équipement, c'est important.", "Les Mutations sont des alliées précieuses. Choisissez bien...", "Une arme bien affûtée fait toujours plus mal, il paraît.", "Enfin un peu de répit...", "Le réseau qui relie les différentes parties de l'île permet de rencontrer des gens pour le moins étonnant.", "Le Collecteur vous sera d'une aide précieuse...si vous arrivez jusqu'à lui !", "Les Cellules sont une monnaie rare. Vous pourriez presque mourir pour elles.", "Ils ne sont pas mignons, avec leurs gros sacs sur le dos ?", "Non, vraiment, ça ne sent pas meilleur ici que sur le reste de l'île.", "Qui voyage loin ménage sa monture.", "Une forge qui fonctionne grâce aux Cellules, c'est bien la première fois que je vois ça !", "Ce n'est pas très lumineux, mais au moins il n'y a pas de monstre ici.", "Le Mal-Être a peut-être épargné cette partie de l'île ?"];
            descText = texts[Std.random(texts.length)];
        }
        if (descText != null) {
            this.lvlDesc = new Text(this.lvlFlow, true, false);
            this.lvlDesc.set_text(Lang.t.get(descText, null));
            this.lvlDesc.set_textColor((level_.props.loadingDescColor == null ? Color.brightnessInt(cast(color, Int), 0.65) : cast(level_.props.loadingDescColor, Int)));
        }
        this.subFlow = new h2d.Flow(this.lvlFlow);
        if (data.gameTimeS != null) {
            var timeText: Text = new Text(this.subFlow, true, false);
            timeText.set_text(GetText.inlineL113(Lang.t, "Temps actuel : ::time::", { _time: Lang.ftime(cast(data.gameTimeS, Float), false, Main.ME.options.displayMilliseconds) }));
            this.lvlTexts.push(timeText);
        }
        if (data.bossRuneActivated != null && cast(data.bossRuneActivated, Int) > 0 && cast(data.bossRuneActivated, Int) < (cast Data.difficulty.all : Array<{ var aggressiveMobs: Bool; var approxUpMobTierRatio: Float; var bossExtraLife: Float; var carriedInfection: Bool; var cellDropMultiplier: Int; var difficultyLevel: Int; var eliteExtraLife: Float; var exitsLocked: Bool; var extraElitesPerLevel: Int; var extraLootLevel: Int; var extraMobDensity: Float; @:optional var forgeCaps: Dynamic; var fountainLockLevel: Int; var goldRatio: Float; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; @:optional var levelSettings: Array<{ @:optional var extraAtkTiers: Null<Int>; @:optional var extraLifeTier: Null<Int>; var level: String; var mobAtkTier: Int; @:optional var mobLifeTier: Null<Int>; }>; var levelsWithCursedMobsCap: Int; var maxUpLevelForStartItems: Int; @:optional var minAmuletLevel: Null<Int>; @:optional var name: String; }>).length) {
            var runeText: Text = new Text(this.subFlow, true, false);
            runeText.set_text(Lang.t.get((cast Data.difficulty.all : Array<{ var aggressiveMobs: Bool; var approxUpMobTierRatio: Float; var bossExtraLife: Float; var carriedInfection: Bool; var cellDropMultiplier: Int; var difficultyLevel: Int; var eliteExtraLife: Float; var exitsLocked: Bool; var extraElitesPerLevel: Int; var extraLootLevel: Int; var extraMobDensity: Float; @:optional var forgeCaps: Dynamic; var fountainLockLevel: Int; var goldRatio: Float; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; @:optional var levelSettings: Array<{ @:optional var extraAtkTiers: Null<Int>; @:optional var extraLifeTier: Null<Int>; var level: String; var mobAtkTier: Int; @:optional var mobLifeTier: Null<Int>; }>; var levelsWithCursedMobsCap: Int; var maxUpLevelForStartItems: Int; @:optional var minAmuletLevel: Null<Int>; @:optional var name: String; }>)[cast(data.bossRuneActivated, Int)].name, null));
            this.subFlow.getProperties(runeText).horizontalAlign = h2d.FlowAlign.Right;
            this.lvlTexts.push(runeText);
        }
        this.addLine();
        var assetsUi: SpriteLib = Assets.ui;
        if (assetsUi.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.tgCorners = new h2d.TileGroup(assetsUi.pages[0], this.lvlContent);
        var t: h2d.Tile = Assets.ui.getTile("gradientCorner");
        this.cornerTile = t;
        var tgCorners2: h2d.TileGroup = this.tgCorners;
        tgCorners2.content.addTransform(0, 0, 1.0, 1.0, 0.0, tgCorners2.curColor, t);
        var tgCorners3: h2d.TileGroup = this.tgCorners;
        tgCorners3.content.addTransform(2 * t.width, 0, -1.0, 1.0, 0.0, tgCorners3.curColor, t);
        var tgCorners4: h2d.TileGroup = this.tgCorners;
        tgCorners4.content.addTransform(0, 2 * t.height, 1.0, -1.0, 0.0, tgCorners4.curColor, t);
        var tgCorners5: h2d.TileGroup = this.tgCorners;
        tgCorners5.content.addTransform(2 * t.width, 2 * t.height, -1.0, -1.0, 0.0, tgCorners5.curColor, t);
        this.tgCorners.smooth = true;
        Loading.LLD = { level: data.level, desc: descText };
        this.onResize(this.w, this.h);
    }

    public function addLine(): Void {
        var l: h2d.Graphics = new h2d.Graphics(this.lvlFlow);
        l.beginFill(16777215, 0.4);
        l.drawRect(0.0, 0.0, 1.0, 1.0);
        l.endFill();
        this.lines.push(l);
    }

    public function showContent(): Void {
        this.loadingFlow.set_visible(true);
        if (this.lvlContent != null) {
            this.lvlContent.set_visible(true);
        }
    }

    public function hideContent(): Void {
        this.loadingFlow.set_visible(false);
        if (this.lvlContent != null) {
            this.lvlContent.set_visible(false);
        }
    }

    public function onResize(w: Int, h: Int): Void {
        this.w = w;
        this.h = h;
        var bgMask2: h2d.Graphics = this.bgMask;
        bgMask2.posChanged = true;
        bgMask2.scaleX = w;
        var bgMask3: h2d.Graphics = this.bgMask;
        bgMask3.posChanged = true;
        bgMask3.scaleY = h;
        var pixelScale: Float = (Main.ME != null ? Main.ME.pixelScale : 1.0);
        var spr2: HSprite = this.spr;
        var var11: Float = pixelScale * 0.5;
        spr2.posChanged = true;
        spr2.scaleX = var11;
        spr2.posChanged = true;
        spr2.scaleY = var11;
        if (this.text != null) {
            this.text.onResize();
        }
        this.loadingFlow.set_horizontalSpacing(Std.int(5.0 * pixelScale));
        this.loadingFlow.reflow();
        var loadingFlow2: h2d.Flow = this.loadingFlow;
        var var48: Int = Std.int(w * 0.94 - this.loadingFlow.get_outerWidth());
        loadingFlow2.posChanged = true;
        loadingFlow2.x = var48;
        var loadingFlow3: h2d.Flow = this.loadingFlow;
        var var59: Int = Std.int(h * 0.94 - this.loadingFlow.get_outerHeight());
        loadingFlow3.posChanged = true;
        loadingFlow3.y = var59;
        if (this.lvlBmp != null) {
            var lvlBmp2: h2d.Bitmap = this.lvlBmp;
            lvlBmp2.posChanged = true;
            lvlBmp2.scaleX = pixelScale;
            lvlBmp2.posChanged = true;
            lvlBmp2.scaleY = pixelScale;
            var lvlBmp3: h2d.Bitmap = this.lvlBmp;
            var var72: Int = Std.int(w - this.lvlBmp.tile.width * pixelScale) >> 1;
            lvlBmp3.posChanged = true;
            lvlBmp3.x = var72;
        }
        if (this.lvlFlow != null) {
            this.lvlFlow.set_maxWidth(w >> 1);
            this.subFlow.set_minWidth(this.subFlow.set_maxWidth(this.lvlFlow.maxWidth));
            var spacing: Int = Std.int(15.0 * pixelScale);
            this.lvlName.onResize();
            if (this.lvlDesc != null) {
                this.lvlDesc.onResize();
                var var91: Int;
                var91 = (this.lvlTexts.length == 0 ? 0 : spacing);
                this.lvlFlow.getProperties(this.lvlDesc).paddingBottom = var91;
            }
            for (t in this.lvlTexts) {
                t.onResize();
            }
            for (l in this.lines) {
                l.posChanged = true;
                l.scaleX = cast(this.lvlFlow.maxWidth, Int);
                l.posChanged = true;
                l.scaleY = pixelScale;
                var p: h2d.Flow.FlowProperties;
                p = this.lvlFlow.getProperties(l);
                p.paddingBottom = spacing;
                p.paddingTop = spacing;
            }
            this.lvlFlow.reflow();
            var lvlFlow2: h2d.Flow = this.lvlFlow;
            var var116: Int = w - this.lvlFlow.get_outerWidth() >> 1;
            lvlFlow2.posChanged = true;
            lvlFlow2.x = var116;
            if (this.lvlBmp != null) {
                var lvlFlow3: h2d.Flow;
                lvlFlow3 = this.lvlFlow;
                lvlFlow3.posChanged = true;
                lvlFlow3.y = this.lvlBmp.tile.height * pixelScale + spacing;
            } else {
                var lvlFlow4: h2d.Flow;
                lvlFlow4 = this.lvlFlow;
                var var134: Int;
                var134 = h - this.lvlFlow.get_outerHeight() >> 1;
                lvlFlow4.posChanged = true;
                lvlFlow4.y = var134;
            }
        }
        if (this.tgCorners != null) {
            var tgCorners2: h2d.TileGroup = this.tgCorners;
            tgCorners2.posChanged = true;
            tgCorners2.scaleX = w / (this.cornerTile.width * 2);
            var tgCorners3: h2d.TileGroup = this.tgCorners;
            tgCorners3.posChanged = true;
            tgCorners3.scaleY = h / (this.cornerTile.height * 2);
        }
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        if (this.allocated && this.loadingFlow.visible) {
            SpriteLib.TMOD = hxd.Timer.dt * hxd.Timer.wantedFPS;
        }
        super.sync(ctx);
    }
}
