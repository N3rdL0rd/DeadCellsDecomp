// This file has been completely decompiled.
package en.inter;

import cine.dlcp.BloodFountainTrigger;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class BloodFountain extends en.Interactive {
    public static var __eclids: Array<Int> = [46755, 47977, 38538];

    @:s public var bloodFlowActive: Bool;
    public var bloodFlow: HSprite;

    public function new(_level: pr.Level, _cx: Int, _cy: Int) {
        super(_level, _cx, _cy);
        this.isAlwaysUpdated = true;
        this.radius = 96.0;
        var user: User = (this._level == null ? null : this._level.game.user);
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("activatedBloodFountain") ? story.counters.get("activatedBloodFountain") : 0);
        this.bloodFlowActive = counter == 1;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "bloodFountain", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        var flag: Bool;
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            flag = false;
        } else {
            var slib: SpriteLib = this._level.slib;
            if (!slib.groups.exists("bloodFountainFlow_noblood")) {
                flag = false;
            } else {
                var get2: LibGroup;
                get2 = slib.groups.get("bloodFountainFlow_noblood");
                flag = get2.frames.length > 0 && get2.frames[0] != null;
            }
        }
        if (flag) {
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
            var hSprite: HSprite = new HSprite(this._level.slib, "bloodFountainFlow_noblood", n);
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
            this.bloodFlow = hSprite;
        } else {
            var n2: Null<Int> = 0;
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
            var hSprite2: HSprite = new HSprite(this._level.slib, "bloodFountainFlow", n2);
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
            this.bloodFlow = hSprite2;
        }
        if (this.bloodFlowActive) {
            this.bloodFlow.get_anim().play(this.bloodFlow.groupName, null, null).loop(null);
            var anim: AnimManager = this.bloodFlow.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = 0.1;
            }
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.addAmbientPoint((cast loader.loadCache("sfx/env/blood_fountain_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
        }
        this.bloodFlow.set_visible(this.visible && this.bloodFlowActive);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return !this.bloodFlowActive;
    }

    public function triggerFountainCine(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.counters.set("activatedBloodFountain", 1);
        new BloodFountainTrigger(this);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        if (by.inDanger()) {
            by.popError(GetText.inlineL113(Lang.t, "Eliminez d'abord les ennemis proches !", null), null);
        } else {
            if (!this.bloodFlowActive) {
                this.triggerFountainCine();
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (!this.bloodFlowActive) {
            var h: en.Hero = this._level.game.hero;
            if (h != null && !h.inDanger()) {
                this.triggerFountainCine();
            } else {
                var e: LightTip;
                e = super.createLightTip(null);
                e.addActivate(GetText.inlineL113(Lang.t, "Examiner", null), null, null);
            }
        }
    }

    public function beginFlow(): Void {
        var shouldUseNoBlood: Bool = !(Main.ME != null && Main.ME.options.noBlood == false);
        this.bloodFlowActive = true;
        this.bloodFlow.set_visible(this.visible);
        var flag: Bool;
        if (shouldUseNoBlood) {
            var slib2: SpriteLib = this._level.slib;
            if (0 >= 0 && slib2.groups.exists("BloodFountainStart_noblood")) {
                var get2: LibGroup;
                get2 = slib2.groups.get("BloodFountainStart_noblood");
                flag = get2.frames.length > 0 && get2.frames[0] != null;
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.bloodFlow.get_anim().play("BloodFountainStart_noblood", null, null);
        } else {
            this.bloodFlow.get_anim().play("BloodFountainStart", null, null);
        }
        var anim: AnimManager = this.bloodFlow.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.25;
        }
        var flag2: Bool;
        if (shouldUseNoBlood) {
            var slib3: SpriteLib = this._level.slib;
            if (0 >= 0 && slib3.groups.exists("bloodFountainFlow_noblood")) {
                var get3: LibGroup;
                get3 = slib3.groups.get("bloodFountainFlow_noblood");
                flag2 = get3.frames.length > 0 && get3.frames[0] != null;
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.bloodFlow.get_anim().play("bloodFountainFlow_noblood", 99999, true);
        } else {
            this.bloodFlow.get_anim().play("bloodFountainFlow", 99999, true);
        }
        var anim2: AnimManager = this.bloodFlow.get_anim();
        if (!anim2.destroyed && anim2.stack.length > 0) {
            anim2.stack[anim2.stack.length - 1].speed = 0.1;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BloodFountain.__eclids;
    }
}
