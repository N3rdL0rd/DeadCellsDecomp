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
        var get2: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "scrollerHotel", 0.5, cast 1, dpRoomBack, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/bossRushZone_n.png", hxd.res.Image) : hxd.res.Image)));
        var get3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        var smooth = null;
        var spr2: h2d.Object = this.spr;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(get3, "scrollerHotelGlow", n);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth != null) {
            hSprite.smooth = smooth;
        }
        this.brutalitySprite = hSprite;
        var get4: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n2: Null<Int> = 1;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        var smooth2 = null;
        var spr3: h2d.Object = this.spr;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(get4, "scrollerHotelGlow", n2);
        if (spr3 != null) {
            spr3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.tacticSprite = hSprite2;
        var get5: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n3: Null<Int> = 2;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        var smooth3 = null;
        var spr4: h2d.Object = this.spr;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite3: HSprite = new HSprite(get5, "scrollerHotelGlow", n3);
        if (spr4 != null) {
            spr4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (smooth3 != null) {
            hSprite3.smooth = smooth3;
        }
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
        var audioRecv = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playJingle((cast loader.loadCache("sfx/inter/bossrush_scrollaltar.wav", hxd.res.Sound) : hxd.res.Sound), cast 1);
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
        var tween: Tween = this.tw.create_(function(): Dynamic { return spr.alpha; }, function(_setV: Dynamic): Void { spr.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseIn, cast 1000);
        tween.onEnd = function(): Void { spr.set_visible(false); };
        this.tw.create_(function(): Dynamic { return glow.loColor.x; }, function(_setV: Dynamic): Void { glow.loColor.x = cast(_setV, Float); }, null, 1.0, TType.TBurnIn, 500.0);
        this.tw.create_(function(): Dynamic { return glow.loColor.y; }, function(_setV: Dynamic): Void { glow.loColor.y = cast(_setV, Float); }, null, 1.0, TType.TBurnIn, 500.0);
        this.tw.create_(function(): Dynamic { return glow.loColor.z; }, function(_setV: Dynamic): Void { glow.loColor.z = cast(_setV, Float); }, null, 1.0, TType.TBurnIn, 500.0);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossRushTierHotel.__eclids;
    }
}
