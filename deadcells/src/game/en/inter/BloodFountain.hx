// This file has been completely decompiled.
package en.inter;

import cine.dlcp.BloodFountainTrigger;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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
                var group: LibGroup;
                group = slib.groups.get("bloodFountainFlow_noblood");
                flag = group.frames.length > 0 && group.frames[0] != null;
            }
        }
        if (flag) {
            var hSprite: HSprite = this._level.slib.h_get("bloodFountainFlow_noblood", 0, 0.5, 1, this.spr);
            this.bloodFlow = hSprite;
        } else {
            var hSprite2: HSprite = this._level.slib.h_get("bloodFountainFlow", 0, 0.5, 1, this.spr);
            this.bloodFlow = hSprite2;
        }
        if (this.bloodFlowActive) {
            this.bloodFlow.get_anim().play(this.bloodFlow.groupName, null, null).loop(null);
            var anim: AnimManager = this.bloodFlow.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = 0.1;
            }
            this._level.lAudio.addAmbientPoint(hxd.Res.sfx.env.blood_fountain_loop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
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
            by.popError(Lang.t._("Eliminez d'abord les ennemis proches !"), null);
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
                e.addActivate(Lang.t._("Examiner"), null, null);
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
                var group: LibGroup;
                group = slib2.groups.get("BloodFountainStart_noblood");
                flag = group.frames.length > 0 && group.frames[0] != null;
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
                var group: LibGroup;
                group = slib3.groups.get("bloodFountainFlow_noblood");
                flag2 = group.frames.length > 0 && group.frames[0] != null;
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
