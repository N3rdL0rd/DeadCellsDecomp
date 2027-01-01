// This file has been completely decompiled.
package en.deco;

import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GradientHiLo;

class BossRushTierHotel extends Entity {
    @:generated public static var __eclids: Array<Int> = [45844, 38538];

    @:s public var activated: Bool;
    public var brutalitySprite: HSprite;
    public var tacticSprite: HSprite;
    public var survivalSprite: HSprite;
    public var brutalityGlow: GradientHiLo;
    public var tacticGlow: GradientHiLo;
    public var survivalGlow: GradientHiLo;
    @:s public var brutalityButton: en.inter.button.BossRushTierButton;
    @:s public var tacticButton: en.inter.button.BossRushTierButton;
    @:s public var survivalButton: en.inter.button.BossRushTierButton;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.onScreenPadding = 120;
        var bossRushTierButton: en.inter.button.BossRushTierButton = new en.inter.button.BossRushTierButton(lvl, x - 3, y, "Brutality", this);
        bossRushTierButton.init();
        this.brutalityButton = bossRushTierButton;
        var bossRushTierButton2: en.inter.button.BossRushTierButton = new en.inter.button.BossRushTierButton(lvl, x, y, "Tactic", this);
        bossRushTierButton2.init();
        this.tacticButton = bossRushTierButton2;
        var bossRushTierButton3: en.inter.button.BossRushTierButton = new en.inter.button.BossRushTierButton(lvl, x + 3, y, "Survival", this);
        bossRushTierButton3.init();
        this.survivalButton = bossRushTierButton3;
        this.activated = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        super.initSprite(lib, "scrollerHotel", 0.5, cast 1, dpRoomBack, null, null, ImageExtender.toNormalMap(hxd.Res.atlas.bossRushZone_n));
        var lib2: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite: HSprite = lib2.h_get("scrollerHotelGlow", 0, 0.5, 1, this.spr);
        this.brutalitySprite = hSprite;
        var lib3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite2: HSprite = lib3.h_get("scrollerHotelGlow", 1, 0.5, 1, this.spr);
        this.tacticSprite = hSprite2;
        var lib4: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite3: HSprite = lib4.h_get("scrollerHotelGlow", 2, 0.5, 1, this.spr);
        this.survivalSprite = hSprite3;
        this.brutalityGlow = new GradientHiLo(0, 0, null);
        this.tacticGlow = new GradientHiLo(0, 0, null);
        this.survivalGlow = new GradientHiLo(0, 0, null);
        (cast this.brutalitySprite.addShader(this.brutalityGlow) : GradientHiLo);
        (cast this.tacticSprite.addShader(this.tacticGlow) : GradientHiLo);
        (cast this.survivalSprite.addShader(this.survivalGlow) : GradientHiLo);
        if (this._level.game.isBossRush() && this._level.game.bossRush.mainTier != null) {
            this.setActivated(this._level.game.bossRush.mainTier, true);
        }
        this.applyShaderColors();
    }

    public function applyShaderColors(): Void {
        var brutalityColor: Int = Main.ME.options.getTierColor("Brutality");
        var tacticColor: Int = Main.ME.options.getTierColor("Tactic");
        var survivalColor: Int = Main.ME.options.getTierColor("Survival");
        var activatedColor: Int = 2500647;
        var brutalityGlowHiColor__: h3d.Vector = this.brutalityGlow.hiColor;
        var n: Int = (this.activated ? -16777216 | activatedColor : -1);
        brutalityGlowHiColor__.x = (n >> 16 & 255) / 255.0;
        brutalityGlowHiColor__.y = (n >> 8 & 255) / 255.0;
        brutalityGlowHiColor__.z = (n & 255) / 255.0;
        brutalityGlowHiColor__.w = (n >>> 24) / 255.0;
        var brutalityGlowLoColor__: h3d.Vector = this.brutalityGlow.loColor;
        var brutalityColor2: Int = (this.activated ? 0 | activatedColor : brutalityColor);
        brutalityGlowLoColor__.x = (brutalityColor2 >> 16 & 255) / 255.0;
        brutalityGlowLoColor__.y = (brutalityColor2 >> 8 & 255) / 255.0;
        brutalityGlowLoColor__.z = (brutalityColor2 & 255) / 255.0;
        brutalityGlowLoColor__.w = (brutalityColor2 >>> 24) / 255.0;
        var tacticGlowHiColor__: h3d.Vector = this.tacticGlow.hiColor;
        var n2: Int = (this.activated ? -16777216 | activatedColor : 16777215);
        tacticGlowHiColor__.x = (n2 >> 16 & 255) / 255.0;
        tacticGlowHiColor__.y = (n2 >> 8 & 255) / 255.0;
        tacticGlowHiColor__.z = (n2 & 255) / 255.0;
        tacticGlowHiColor__.w = (n2 >>> 24) / 255.0;
        var tacticGlowLoColor__: h3d.Vector = this.tacticGlow.loColor;
        var tacticColor2: Int = (this.activated ? 0 | activatedColor : tacticColor);
        tacticGlowLoColor__.x = (tacticColor2 >> 16 & 255) / 255.0;
        tacticGlowLoColor__.y = (tacticColor2 >> 8 & 255) / 255.0;
        tacticGlowLoColor__.z = (tacticColor2 & 255) / 255.0;
        tacticGlowLoColor__.w = (tacticColor2 >>> 24) / 255.0;
        var survivalGlowHiColor__: h3d.Vector = this.survivalGlow.hiColor;
        var n3: Int = (this.activated ? -16777216 | activatedColor : 16777215);
        survivalGlowHiColor__.x = (n3 >> 16 & 255) / 255.0;
        survivalGlowHiColor__.y = (n3 >> 8 & 255) / 255.0;
        survivalGlowHiColor__.z = (n3 & 255) / 255.0;
        survivalGlowHiColor__.w = (n3 >>> 24) / 255.0;
        var survivalGlowLoColor__: h3d.Vector = this.survivalGlow.loColor;
        var survivalColor2: Int = (this.activated ? 0 | activatedColor : survivalColor);
        survivalGlowLoColor__.x = (survivalColor2 >> 16 & 255) / 255.0;
        survivalGlowLoColor__.y = (survivalColor2 >> 8 & 255) / 255.0;
        survivalGlowLoColor__.z = (survivalColor2 & 255) / 255.0;
        survivalGlowLoColor__.w = (survivalColor2 >>> 24) / 255.0;
    }

    public override function onApplyOptions(): Void {
        this.applyShaderColors();
    }

    public function setActivated(tier: String, onInit: Bool = false): Void {
        var pivot: SpritePivot;
        var currentGroup: LibGroup;
        var currentGroup2: LibGroup;
        var frame: FrameData;
        if (tier != "Brutality") {
            this.brutalityButton.setActivated();
            this.brutalitySprite.set_visible(false);
            if (!onInit) {
                this.destroyFx(-60.0);
            }
        }
        if (tier != "Tactic") {
            this.tacticButton.setActivated();
            this.tacticSprite.set_visible(false);
            if (!onInit) {
                this.destroyFx(0.0);
            }
        }
        if (tier != "Survival") {
            this.survivalButton.setActivated();
            this.survivalSprite.set_visible(false);
            if (!onInit) {
                this.destroyFx(60.0);
            }
        }
        if (!onInit) {
            this.activationFx(tier);
        }
        var tierCase: SwitchCases.TierCase = tier;
        var frame2: Int;
        switch (tierCase) {
            case Brutality: frame2 = 0;
            case Survival: frame2 = 2;
            case Tactic: frame2 = 1;
        }
        var spr: HSprite = this.spr;
        var rtVisualLibrary:SpriteLib = null;
        if (rtVisualLibrary != null) {
            if (rtVisualLibrary.pages == null || rtVisualLibrary.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr.allocated && spr.lib != null) {
                spr.lib.removeChild(spr);
            }
            spr.lib = rtVisualLibrary;
            if (spr.allocated) {
                spr.lib.addChild(spr);
            }
            if (spr.pivot.isUndefined) {
                pivot = spr.pivot;
                pivot.centerFactorX = spr.lib.defaultCenterX;
                pivot.centerFactorY = spr.lib.defaultCenterY;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
            }
        }
        if ("scrollerHotelActive" != spr.groupName) {
            spr.groupName = "scrollerHotelActive";
        }
        if (!spr.destroyed && spr.lib != null && spr.groupName != null) {
            var lib3: SpriteLib = spr.lib;
            var groupName2: String = spr.groupName;
            if (groupName2 == null) {
                currentGroup = lib3.currentGroup;
            } else {
                currentGroup = lib3.groups.get(groupName2);
            }
            spr.group = currentGroup;
            var lib2: SpriteLib = spr.lib;
            var groupName3: String = spr.groupName;
            if (groupName3 == null) {
                currentGroup2 = lib2.currentGroup;
            } else {
                currentGroup2 = lib2.groups.get(groupName3);
            }
            if (currentGroup2 == null) {
                frame = null;
            } else {
                frame = currentGroup2.frames[frame2];
            }
            spr.frameData = frame;
            if (spr.frameData == null) {
                throw 'Unknown frame: ${spr.groupName}($frame2)';
            }
            if (spr.rawTile == null) {
                spr.rawTile = spr.lib.pages[spr.frameData.page].clone();
            } else {
                spr.rawTile.setTexture(spr.lib.pages[spr.frameData.page].innerTex);
            }
            if (spr.lastPage != spr.frameData.page && spr.onPageChange != null) {
                spr.onPageChange();
            }
            spr.lastPage = spr.frameData.page;
            spr.setFrame(frame2);
        } else {
            spr.setEmptyTexture();
        }
        this.activated = !onInit;
        this.applyShaderColors();
    }

    public function destroyFx(offsetX: Float): Void {
        this._level.fx.dust((this.cx + this.xr) * 24.0 + offsetX, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 72.0, 36.0, 60, 1907990);
        this._level.fx.groundExplosionCompact((this.cx + this.xr) * 24.0 + offsetX, (this.cy + this.yr) * 24.0 - 48.0, 1907990);
    }

    public function activationFx(tier: String): Void {
        this._level.viewport.shakeS(6.0, 6.0, 1.0);
        Audio.ME.playJingle(hxd.Res.sfx.inter.bossrush_scrollaltar, cast 1);
        var spr: HSprite;
        var glow: GradientHiLo;
        switch (tier) {
            case "Survival":
                spr = this.survivalSprite;
                glow = this.survivalGlow;
            case "Tactic":
                spr = this.tacticSprite;
                glow = this.tacticGlow;
            default:
                spr = this.brutalitySprite;
                glow = this.brutalityGlow;
        }
        var tween: Tween = this.tw.createMs(spr.alpha, 0.0, TType.TEaseIn, 1000);
        tween.onEnd = function(): Void { spr.set_visible(false); };
        this.tw.createMs(glow.loColor.x, 1.0, TType.TBurnIn, 500.0);
        this.tw.createMs(glow.loColor.y, 1.0, TType.TBurnIn, 500.0);
        this.tw.createMs(glow.loColor.z, 1.0, TType.TBurnIn, 500.0);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossRushTierHotel.__eclids;
    }
}
