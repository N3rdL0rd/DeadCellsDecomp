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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BloodFountain);

    public var bloodFlowActive: Bool;
    public var bloodFlow: HSprite;

    public function new(_level: pr.Level, _cx: Int, _cy: Int) {
        super(_level, _cx, _cy);
        this.isAlwaysUpdated = true;
        this.radius = 96.0;
        var var10: User;
        if (this._level == null) {
            var10 = null;
        } else {
            var10 = this._level.game.user;
        }
        var story2: tool.StoryManager = var10.story;
        var var12: Null<Int>;
        if (story2.counters.exists("activatedBloodFountain")) {
            var12 = story2.counters.get("activatedBloodFountain");
        } else {
            var12 = 0;
        }
        this.bloodFlowActive = var12 == 1;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "bloodFountain", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        var var53: Bool;
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            var53 = false;
        } else {
            var slib2: SpriteLib = this._level.slib;
            if (!slib2.groups.exists("bloodFountainFlow_noblood")) {
                var53 = false;
            } else {
                var get2: LibGroup;
                get2 = slib2.groups.get("bloodFountainFlow_noblood");
                var53 = get2.frames.length > 0 && get2.frames[0] != null;
            }
        }
        if (var53) {
            var var58: Null<Int> = 0;
            var var60: Null<Float> = 0.5;
            var var62: Null<Float> = cast 1;
            var smooth = null;
            var spr2: h2d.Object<Dynamic> = this.spr;
            if (var62 == null) {
                var62 = 0.0;
            }
            if (var60 == null) {
                var60 = 0.0;
            }
            if (var58 == null) {
                var58 = 0;
            }
            var hSprite: HSprite = new HSprite(this._level.slib, "bloodFountainFlow_noblood", var58, null);
            if (spr2 != null) {
                spr2.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var60, Float);
            pivot2.centerFactorY = cast(var62, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (smooth != null) {
                hSprite.smooth = smooth;
            }
            this.bloodFlow = hSprite;
        } else {
            var var76: Null<Int> = 0;
            var var78: Null<Float> = 0.5;
            var var80: Null<Float> = cast 1;
            var smooth2 = null;
            var spr3: h2d.Object<Dynamic> = this.spr;
            if (var80 == null) {
                var80 = 0.0;
            }
            if (var78 == null) {
                var78 = 0.0;
            }
            if (var76 == null) {
                var76 = 0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, "bloodFountainFlow", var76, null);
            if (spr3 != null) {
                spr3.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var78, Float);
            pivot3.centerFactorY = cast(var80, Float);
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
        var var4: User;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        var4.story.counters.set("activatedBloodFountain", 1);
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
        var var15: Bool;
        if (shouldUseNoBlood) {
            var slib2: SpriteLib = this._level.slib;
            if (0 >= 0 && slib2.groups.exists("BloodFountainStart_noblood")) {
                var get2: LibGroup;
                get2 = slib2.groups.get("BloodFountainStart_noblood");
                var15 = get2.frames.length > 0 && get2.frames[0] != null;
            } else {
                var15 = false;
            }
        } else {
            var15 = false;
        }
        if (var15) {
            this.bloodFlow.get_anim().play("BloodFountainStart_noblood", null, null);
        } else {
            this.bloodFlow.get_anim().play("BloodFountainStart", null, null);
        }
        var anim: AnimManager = this.bloodFlow.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.25;
        }
        var var28: Bool;
        if (shouldUseNoBlood) {
            var slib3: SpriteLib = this._level.slib;
            if (0 >= 0 && slib3.groups.exists("bloodFountainFlow_noblood")) {
                var get3: LibGroup;
                get3 = slib3.groups.get("bloodFountainFlow_noblood");
                var28 = get3.frames.length > 0 && get3.frames[0] != null;
            } else {
                var28 = false;
            }
        } else {
            var28 = false;
        }
        if (var28) {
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

    public override function getCLID(): Int {
        return en.inter.BloodFountain.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.bloodFlowActive ? 1 : 0);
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
        schema.fieldsNames.push("bloodFlowActive");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BloodFountain.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.bloodFlowActive = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
