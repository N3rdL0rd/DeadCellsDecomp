// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_9652 {
    Ctx(arg0: SpriteLib, arg1: HSprite, arg2: en.inter.CarmillaMask);
}

enum __ClosureCtx_9654 {
    Ctx(arg0: HSprite, arg1: en.inter.CarmillaMask);
}

enum __ClosureCtx_9656 {
    Ctx(arg0: en.Hero, arg1: GameCinematic);
}

class CarmillaMask extends en.Interactive {
    public static var __eclids: Array<Int> = [12763, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.CarmillaMask);

    public var activated: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.activated = false;
        super(lvl, x, y);
        super.initLife(1000.0, null);
        this.ignoreDetection = true;
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        this.hei = 72.0;
        this.radius = 48.0;
        super.disableAllPhysics();
        this.bumpResistance = 1.0;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Examiner", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.canBeActivated(this._level.game.hero)) {
            return;
        }
        var loreAtlas: SpriteLib = this._level.lDisp.level.slib;
        var var47: Bool;
        if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
            var frame: Int = 0;
            if (!(frame >= 0 && loreAtlas.groups.exists("carmillaPixelAnimLoop_noblood"))) {
                var47 = false;
            } else {
                var get2: LibGroup;
                get2 = loreAtlas.groups.get("carmillaPixelAnimLoop_noblood");
                var47 = get2.frames.length > frame && get2.frames[frame] != null;
            }
        } else {
            var47 = false;
        }
        var blood: HSprite;
        if (var47) {
            var rtSpriteSmooth21: Null<Bool> = null;
            var spr2: h2d.Object<Dynamic> = this.spr;
            blood = new HSprite(loreAtlas, "carmillaPixelAnim_noblood", 0, null);
            if (spr2 != null) {
                spr2.addChild(blood);
            }
            var bloodPivot2: SpritePivot = blood.pivot;
            bloodPivot2.centerFactorX = 0.0;
            bloodPivot2.centerFactorY = 0.0;
            bloodPivot2.usingFactor = true;
            bloodPivot2.isUndefined = false;
            if (rtSpriteSmooth21 != null) {
                blood.smooth = rtSpriteSmooth21;
            }
        } else {
            var rtSpriteSmooth35: Null<Bool> = null;
            var spr3: h2d.Object<Dynamic> = this.spr;
            blood = new HSprite(loreAtlas, "carmillaPixelAnim", 0, null);
            if (spr3 != null) {
                spr3.addChild(blood);
            }
            var bloodPivot3: SpritePivot = blood.pivot;
            bloodPivot3.centerFactorX = 0.0;
            bloodPivot3.centerFactorY = 0.0;
            bloodPivot3.usingFactor = true;
            bloodPivot3.isUndefined = false;
            if (rtSpriteSmooth35 != null) {
                blood.smooth = rtSpriteSmooth35;
            }
        }
        var h: en.Hero = this._level.game.hero;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(() -> gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 - 24.0, this.dir, (null : Null<Float>), null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function(): Void { h.spr.get_anim().play("idleInteract", null, null).play("interact", 99999, true); }, 0, null);
        gc.cm.__add(function() {}, 850, null);
        gc.cm.__add(function() {
        var play2: AnimManager = blood.get_anim().play(blood.groupName, 1, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.2;
        }
    }, 0, null);
        gc.cm.__add(function() {
        var bloodPivot: SpritePivot = blood.pivot;
        bloodPivot.centerFactorX = 0.5;
        bloodPivot.centerFactorY = 1.0;
        bloodPivot.usingFactor = true;
        bloodPivot.isUndefined = false;
    }, 0, null);
        gc.cm.__add(function(): Void {
            blood.get_anim().stack[0].onEnd = () -> this.startBloodLoop(loreAtlas);
        }, 0, null);
        gc.cm.__add(function(): Void {
            var var1: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            var var20: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            blood.posChanged = true;
            blood.x = var1;
            blood.posChanged = true;
            blood.y = var20;
        }, 0, null);
        gc.cm.__add(function(): Void {
            this._level.scroller.addChildAt(blood, Const.DP_ROOM_BACK_DECO);
        }, 0, null);
        gc.cm.__add(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/purpleDLC_bloodFountain_active.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 0, null);
        gc.cm.__add(function() {}, 300, null);
        gc.cm.__add(function(): Void { this._level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/purpleDLC_bloodFountain_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null); }, 0, null);
        gc.cm.__add(function(): Void {
            var play2: AnimManager = h.spr.get_anim().play("idleHoulala", null, null);
            var var15: Null<Int> = 2;
            if (var15 == null) {
                var15 = 1;
            }
            play2.play("houlala", var15, true);
            play2.play("houlalaIdle", 1, true);
            play2.onEnd(() -> gc.cm.signal("anim"));
        }, 0, null);
        gc.cm.__add(() -> this._level.fx.attackAnnounce(h), 0, null);
        gc.cm.__add(() -> {
        h.bump((h == null ? this.dir : ((this.cx + this.xr) * 24.0 > (h.cx + h.xr) * 24.0 ? -1 : 1)) * 0.5, -0.3, null);
        return;
    }, 0, null);
        gc.cm.__add(function() {}, 0, "anim");
        gc.cm.__add(function(): Void {
            h.spr.get_anim().play("lookAtHimself", null, null).onEnd(() -> gc.cm.signal("anim1"));
        }, 0, null);
        gc.cm.__add(function() {}, 0, "anim1");
        if (!(((this._level == null ? null : this._level.game.user)).itemMeta.hasRevealedItem("Simon"))) {
            if (!((this._level == null ? null : this._level.game.user)).itemMeta.hasUnlockedItem("Simon")) {
                gc.cm.__add(function() {
        ((this._level == null ? null : this._level.game.user)).itemMeta.revealItem("Simon", true);
    }, 0, null);
                gc.cm.__add(() -> this._level.game.log.blueprint("Simon", "Always", true, false), 0, null);
            }
        }
        gc.cm.__add(() -> this._level.viewport.track(h, null), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        gc.disableBars();
        this.activated = true;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return !this.activated;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var loreAtlas: SpriteLib = this._level.lDisp.level.slib;
        super.initSprite(loreAtlas, "carmillaMask", 0.5, cast 1, Const.DP_ROOM_BACK_DECO, true, null, loreAtlas.getNormalMapFromGroup("carmillaMask"));
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps");
        if (this.activated) {
            var var51: Bool;
            if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
                var zero: Int = 0;
                if (!(zero >= 0 && loreAtlas.groups.exists("carmillaPixelAnimLoop_noblood"))) {
                    var51 = false;
                } else {
                    var get2: LibGroup;
                    get2 = loreAtlas.groups.get("carmillaPixelAnimLoop_noblood");
                    var51 = zero < get2.frames.length && get2.frames[zero] != null;
                }
            } else {
                var51 = false;
            }
            var blood: HSprite;
            if (var51) {
                var spr2: h2d.Object<Dynamic>;
                spr2 = this.spr;
                var smooth: Null<Bool> = null;
                var b: HSprite = new HSprite(loreAtlas, "carmillaPixelAnim_noblood", 0, null);
                blood = b;
                if (spr2 != null) {
                    spr2.addChild(blood);
                }
                var bloodPivot: SpritePivot;
                bloodPivot = blood.pivot;
                bloodPivot.centerFactorX = 0.0;
                bloodPivot.centerFactorY = 0.0;
                bloodPivot.usingFactor = true;
                bloodPivot.isUndefined = false;
                if (smooth != null) {
                    blood.smooth = smooth;
                }
            } else {
                var spr3: h2d.Object<Dynamic>;
                spr3 = this.spr;
                var smooth2: Null<Bool> = null;
                var b2: HSprite = new HSprite(loreAtlas, "carmillaPixelAnim", 0, null);
                blood = b2;
                if (spr3 != null) {
                    spr3.addChild(blood);
                }
                var bloodPivot2: SpritePivot;
                bloodPivot2 = blood.pivot;
                bloodPivot2.centerFactorX = 0.0;
                bloodPivot2.centerFactorY = 0.0;
                bloodPivot2.usingFactor = true;
                bloodPivot2.isUndefined = false;
                if (smooth2 != null) {
                    blood.smooth = smooth2;
                }
            }
            var bloodPivot3: SpritePivot = blood.pivot;
            bloodPivot3.centerFactorX = 0.5;
            bloodPivot3.centerFactorY = 1.0;
            bloodPivot3.usingFactor = true;
            bloodPivot3.isUndefined = false;
            blood.setFrame(blood.group.frames.length - 1);
            blood.posChanged = true;
            blood.x = this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0;
            blood.posChanged = true;
            blood.y = this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0;
            this._level.scroller.addChildAt(blood, Const.DP_ROOM_BACK_DECO);
            this.startBloodLoop(loreAtlas);
        }
    }

    public function startBloodLoop(loreAtlas: SpriteLib): Void {
        var var38: Bool;
        if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
            var zero: Int = 0;
            if (!(zero >= 0 && loreAtlas.groups.exists("carmillaPixelAnimLoop_noblood"))) {
                var38 = false;
            } else {
                var get2: LibGroup;
                get2 = loreAtlas.groups.get("carmillaPixelAnimLoop_noblood");
                var38 = zero < get2.frames.length && get2.frames[zero] != null;
            }
        } else {
            var38 = false;
        }
        var blood: HSprite;
        if (var38) {
            var spr2: h2d.Object<Dynamic> = this.spr;
            var smooth: Null<Bool> = null;
            blood = new HSprite(loreAtlas, "carmillaPixelAnimLoop_noblood", 0, null);
            if (spr2 != null) {
                spr2.addChild(blood);
            }
            var bloodPivot: SpritePivot = blood.pivot;
            bloodPivot.centerFactorX = 0.0;
            bloodPivot.centerFactorY = 0.0;
            bloodPivot.usingFactor = true;
            bloodPivot.isUndefined = false;
            if (smooth != null) {
                blood.smooth = smooth;
            }
            blood.get_anim().play("carmillaPixelAnimLoop_noblood", 99999, null);
        } else {
            var spr3: h2d.Object<Dynamic> = this.spr;
            var smooth2: Null<Bool> = null;
            blood = new HSprite(loreAtlas, "carmillaPixelAnimLoop", 0, null);
            if (spr3 != null) {
                spr3.addChild(blood);
            }
            var bloodPivot2: SpritePivot = blood.pivot;
            bloodPivot2.centerFactorX = 0.0;
            bloodPivot2.centerFactorY = 0.0;
            bloodPivot2.usingFactor = true;
            bloodPivot2.isUndefined = false;
            if (smooth2 != null) {
                blood.smooth = smooth2;
            }
            blood.get_anim().play("carmillaPixelAnimLoop", 99999, null);
        }
        var bloodPivot3: SpritePivot = blood.pivot;
        bloodPivot3.centerFactorX = 0.5;
        bloodPivot3.centerFactorY = 1.0;
        bloodPivot3.usingFactor = true;
        bloodPivot3.isUndefined = false;
        blood.get_anim().stack[0].speed = 0.1;
        blood.posChanged = true;
        blood.x = this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0;
        blood.posChanged = true;
        blood.y = this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0;
        this._level.scroller.addChildAt(blood, Const.DP_ROOM_BACK_DECO);
    }

    public override function fixedUpdate(): Void {
        this.dx = 0.0;
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CarmillaMask.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.CarmillaMask.__clid;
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.CarmillaMask.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.activated = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.activated = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_23431(): Void {
    }

    public static function __anon_23433(): Void {
    }

    public static function __anon_23436(loreAtlas: __ClosureCtx_9652): Void {
        (switch (loreAtlas) { case __ClosureCtx_9652.Ctx(_, __param, _): __param; }).get_anim().stack[0].onEnd = () -> (switch (loreAtlas) { case __ClosureCtx_9652.Ctx(_, _, __param): __param; }).startBloodLoop((switch (loreAtlas) { case __ClosureCtx_9652.Ctx(__param, _, _): __param; }));
    }

    public static function __anon_23438(blood: __ClosureCtx_9654): Void {
        var var1: Float = ((switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; }).spr != null ? (switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; }).spr.x : ((switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; }).cx + (switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; }).xr) * 24.0);
        var var20: Float = ((switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; }).spr != null ? (switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; }).spr.y : ((switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; }).cy + (switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; }).yr) * 24.0);
        (switch (blood) { case __ClosureCtx_9654.Ctx(__param, _): __param; }).posChanged = true;
        (switch (blood) { case __ClosureCtx_9654.Ctx(__param, _): __param; }).x = var1;
        (switch (blood) { case __ClosureCtx_9654.Ctx(__param, _): __param; }).posChanged = true;
        (switch (blood) { case __ClosureCtx_9654.Ctx(__param, _): __param; }).y = var20;
    }

    public static function __anon_23439(blood: __ClosureCtx_9654): Void {
        (switch (blood) { case __ClosureCtx_9654.Ctx(_, __param): __param; })._level.scroller.addChildAt((switch (blood) { case __ClosureCtx_9654.Ctx(__param, _): __param; }), Const.DP_ROOM_BACK_DECO);
    }

    public static function __anon_23441(): Void {
    }

    public static function __anon_23443(h: __ClosureCtx_9656): Void {
        var play2: AnimManager = (switch (h) { case __ClosureCtx_9656.Ctx(__param, _): __param; }).spr.get_anim().play("idleHoulala", null, null);
        var var15: Null<Int> = 2;
        if (var15 == null) {
            var15 = 1;
        }
        play2.play("houlala", var15, true);
        play2.play("houlalaIdle", 1, true);
        play2.onEnd(() -> (switch (h) { case __ClosureCtx_9656.Ctx(_, __param): __param; }).cm.signal("anim"));
    }

    public static function __anon_23447(): Void {
    }

    public static function __anon_23448(h: __ClosureCtx_9656): Void {
        (switch (h) { case __ClosureCtx_9656.Ctx(__param, _): __param; }).spr.get_anim().play("lookAtHimself", null, null).onEnd(() -> (switch (h) { case __ClosureCtx_9656.Ctx(_, __param): __param; }).cm.signal("anim1"));
    }

    public static function __anon_23450(): Void {
    }
}
