// This file has been completely decompiled.
package en.deco;

import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GradientHiLo;

class BossRushTierHotel extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.BossRushTierHotel);
    public static var __eclids: Array<Int> = [45844, 38538];

    public var activated: Bool;
    public var brutalitySprite: HSprite;
    public var tacticSprite: HSprite;
    public var survivalSprite: HSprite;
    public var brutalityGlow: GradientHiLo;
    public var tacticGlow: GradientHiLo;
    public var survivalGlow: GradientHiLo;
    public var brutalityButton: en.inter.button.BossRushTierButton;
    public var tacticButton: en.inter.button.BossRushTierButton;
    public var survivalButton: en.inter.button.BossRushTierButton;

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
        var var6: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "scrollerHotel", 0.5, cast 1, var6, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/bossRushZone_n.png", hxd.res.Image) : hxd.res.Image)));
        var get3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var59: Null<Int> = 0;
        var var61: Null<Float> = 0.5;
        var var63: Null<Float> = cast 1;
        var smooth = null;
        var spr2: h2d.Object<Dynamic> = this.spr;
        if (var63 == null) {
            var63 = 0.0;
        }
        if (var61 == null) {
            var61 = 0.0;
        }
        if (var59 == null) {
            var59 = 0;
        }
        var hSprite: HSprite = new HSprite(get3, "scrollerHotelGlow", var59, null);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var61, Float);
        pivot2.centerFactorY = cast(var63, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth != null) {
            hSprite.smooth = smooth;
        }
        this.brutalitySprite = hSprite;
        var get4: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var77: Null<Int> = 1;
        var var79: Null<Float> = 0.5;
        var var33: Null<Float> = cast 1;
        var smooth2 = null;
        var spr3: h2d.Object<Dynamic> = this.spr;
        if (var33 == null) {
            var33 = 0.0;
        }
        if (var79 == null) {
            var79 = 0.0;
        }
        if (var77 == null) {
            var77 = 0;
        }
        var hSprite2: HSprite = new HSprite(get4, "scrollerHotelGlow", var77, null);
        if (spr3 != null) {
            spr3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var79, Float);
        pivot3.centerFactorY = cast(var33, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.tacticSprite = hSprite2;
        var get5: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var96: Null<Int> = 2;
        var var98: Null<Float> = 0.5;
        var var41: Null<Float> = cast 1;
        var smooth3 = null;
        var spr4: h2d.Object<Dynamic> = this.spr;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var98 == null) {
            var98 = 0.0;
        }
        if (var96 == null) {
            var96 = 0;
        }
        var hSprite3: HSprite = new HSprite(get5, "scrollerHotelGlow", var96, null);
        if (spr4 != null) {
            spr4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var98, Float);
        pivot4.centerFactorY = cast(var41, Float);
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
        var brutalityGlowHiColor__: h3d.Vector = this.brutalityGlow.hiColor__;
        var var26: Int = (this.activated ? -16777216 | activatedColor : -1);
        brutalityGlowHiColor__.x = (var26 >> 16 & 255) / 255.0;
        brutalityGlowHiColor__.y = (var26 >> 8 & 255) / 255.0;
        brutalityGlowHiColor__.z = (var26 & 255) / 255.0;
        brutalityGlowHiColor__.w = (var26 >>> 24) / 255.0;
        var brutalityGlowLoColor__: h3d.Vector = this.brutalityGlow.loColor__;
        var var51: Int = (this.activated ? 0 | activatedColor : brutalityColor);
        brutalityGlowLoColor__.x = (var51 >> 16 & 255) / 255.0;
        brutalityGlowLoColor__.y = (var51 >> 8 & 255) / 255.0;
        brutalityGlowLoColor__.z = (var51 & 255) / 255.0;
        brutalityGlowLoColor__.w = (var51 >>> 24) / 255.0;
        var tacticGlowHiColor__: h3d.Vector = this.tacticGlow.hiColor__;
        var var80: Int = (this.activated ? -16777216 | activatedColor : 16777215);
        tacticGlowHiColor__.x = (var80 >> 16 & 255) / 255.0;
        tacticGlowHiColor__.y = (var80 >> 8 & 255) / 255.0;
        tacticGlowHiColor__.z = (var80 & 255) / 255.0;
        tacticGlowHiColor__.w = (var80 >>> 24) / 255.0;
        var tacticGlowLoColor__: h3d.Vector = this.tacticGlow.loColor__;
        var var109: Int = (this.activated ? 0 | activatedColor : tacticColor);
        tacticGlowLoColor__.x = (var109 >> 16 & 255) / 255.0;
        tacticGlowLoColor__.y = (var109 >> 8 & 255) / 255.0;
        tacticGlowLoColor__.z = (var109 & 255) / 255.0;
        tacticGlowLoColor__.w = (var109 >>> 24) / 255.0;
        var survivalGlowHiColor__: h3d.Vector = this.survivalGlow.hiColor__;
        var var138: Int = (this.activated ? -16777216 | activatedColor : 16777215);
        survivalGlowHiColor__.x = (var138 >> 16 & 255) / 255.0;
        survivalGlowHiColor__.y = (var138 >> 8 & 255) / 255.0;
        survivalGlowHiColor__.z = (var138 & 255) / 255.0;
        survivalGlowHiColor__.w = (var138 >>> 24) / 255.0;
        var survivalGlowLoColor__: h3d.Vector = this.survivalGlow.loColor__;
        var var167: Int = (this.activated ? 0 | activatedColor : survivalColor);
        survivalGlowLoColor__.x = (var167 >> 16 & 255) / 255.0;
        survivalGlowLoColor__.y = (var167 >> 8 & 255) / 255.0;
        survivalGlowLoColor__.z = (var167 & 255) / 255.0;
        survivalGlowLoColor__.w = (var167 >>> 24) / 255.0;
    }

    public override function onApplyOptions(): Void {
        this.applyShaderColors();
    }

    public function setActivated(tier: String, onInit: Bool = false): Void {
        var var11: Int = 0;
        var pivot2: SpritePivot;
        var var22: LibGroup;
        var var85: LibGroup;
        var var27: FrameData;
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
        var var1110: Int = switch (tier) {
            case "Brutality": 0;
            case "Survival": 2;
            case "Tactic": 1;
            default: var11;
        }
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
        if (spr2.groupName != "scrollerHotelActive") {
            spr2.groupName = "scrollerHotelActive";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var22 = lib3.currentGroup;
            } else {
                var22 = lib3.groups.get(groupName2);
            }
            spr2.group = var22;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var85 = lib2.currentGroup;
            } else {
                var85 = lib2.groups.get(groupName3);
            }
            if (var85 == null) {
                var27 = null;
            } else {
                var27 = var85.frames[var1110];
            }
            spr2.frameData = var27;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var1110)';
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
            spr2.setFrame(var1110);
        } else {
            spr2.setEmptyTexture();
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
        var tw2: Tweenie = this.tw;
        var var27: (Void -> Dynamic) = () -> spr.alpha;
        var var28: (Void -> Float);
        if (var27 == null) {
            var28 = null;
        } else {
            var28 = () -> cast(var27(), Float);
        }
        var var29: ((Dynamic) -> Void) = (_setV) -> spr.alpha = cast(_setV, Float);
        var var30: ((Float) -> Void);
        var30 = var29;
        var _tween: Tween = tw2.create_(var28, var30, null, 0.0, TType.TEaseIn, cast 1000);
        var ts: Tween = _tween;
        _tween.onEnd = () -> spr.set_visible(false);
        var tw3: Tweenie = this.tw;
        var var52: (Void -> Dynamic) = () -> glow.loColor__.x;
        var var53: (Void -> Float);
        if (var52 == null) {
            var53 = null;
        } else {
            var53 = () -> cast(var52(), Float);
        }
        var var54: ((Dynamic) -> Void) = (_setV) -> glow.loColor__.x = cast(_setV, Float);
        var var55: ((Float) -> Void);
        var55 = var54;
        _tween = tw3.create_(var53, var55, null, 1.0, TType.TBurnIn, 500.0);
        var tw4: Tweenie = this.tw;
        var var63: (Void -> Dynamic) = () -> glow.loColor__.y;
        var var64: (Void -> Float);
        if (var63 == null) {
            var64 = null;
        } else {
            var64 = () -> cast(var63(), Float);
        }
        var var65: ((Dynamic) -> Void) = (_setV) -> glow.loColor__.y = cast(_setV, Float);
        var var66: ((Float) -> Void);
        var66 = var65;
        _tween = tw4.create_(var64, var66, null, 1.0, TType.TBurnIn, 500.0);
        var tw5: Tweenie = this.tw;
        var var74: (Void -> Dynamic) = () -> glow.loColor__.z;
        var var75: (Void -> Float);
        if (var74 == null) {
            var75 = null;
        } else {
            var75 = () -> cast(var74(), Float);
        }
        var var76: ((Dynamic) -> Void) = (_setV) -> glow.loColor__.z = cast(_setV, Float);
        var var77: ((Float) -> Void);
        var77 = var76;
        _tween = tw5.create_(var75, var77, null, 1.0, TType.TBurnIn, 500.0);
    }

    public override function getCLID(): Int {
        return en.deco.BossRushTierHotel.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.activated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.brutalityButton);
        __ctx.addKnownRef(this.tacticButton);
        __ctx.addKnownRef(this.survivalButton);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("brutalityButton");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.button.BossRushTierButton"));
        schema.fieldsNames.push("tacticButton");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.button.BossRushTierButton"));
        schema.fieldsNames.push("survivalButton");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.button.BossRushTierButton"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.BossRushTierHotel.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.activated = __ctx.input.get(__ctx.inPos++) != 0;
        this.brutalityButton = (cast __ctx.getRef(en.inter.button.BossRushTierButton, en.inter.button.BossRushTierButton.__clid) : en.inter.button.BossRushTierButton);
        this.tacticButton = (cast __ctx.getRef(en.inter.button.BossRushTierButton, en.inter.button.BossRushTierButton.__clid) : en.inter.button.BossRushTierButton);
        this.survivalButton = (cast __ctx.getRef(en.inter.button.BossRushTierButton, en.inter.button.BossRushTierButton.__clid) : en.inter.button.BossRushTierButton);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossRushTierHotel.__eclids;
    }
}
