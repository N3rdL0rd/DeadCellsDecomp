// This file has been completely decompiled.
package en.mob;

import libs.Rand;
import libs.RandList;

class BootlegRandom {
    public static var variantHistory: Array<en.mob.Variant> = [];
    public static var rand: Rand = new Rand(Std.random(99999));

    public static function create(level: pr.Level, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int = -1, preventReveal: Bool = false): en.Mob {
        var createFunc: ((pr.Level, Int, Int, Int, Int, Bool) -> en.Mob);
        if (lifeTier < 0) {
            lifeTier = dmgTier;
        }
        var variant: en.mob.Variant = en.mob.BootlegRandom.chooseVariant(null);
        switch (variant) {
            case Sword:
                createFunc = en.mob.BootlegSwordsman.create;
            case Shovel:
                createFunc = en.mob.BootlegShovelman.create;
            case Bow:
                createFunc = en.mob.BootlegBowman.create;
            case Homunculus:
                createFunc = en.mob.BootlegHomunculus.create;
        }
        var bootlegRandomRand: Rand = en.mob.BootlegRandom.rand;
        var seed: Float = (bootlegRandomRand.seed * 16807.0) % 2147483647.0;
        bootlegRandomRand.seed = seed;
        var pick: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
        var shouldWake: Bool = pick < cast((cast Data.mob.byId.get("BootlegRandom") : Rows.MobRow).props.prct, Float);
        var reveal: Bool = !preventReveal && shouldWake;
        return createFunc(level, cx, cy, dmgTier, lifeTier, reveal);
    }

    public static function chooseVariant(historySize: Null<Int> = 5): en.mob.Variant {
        var variantList: RandList<en.mob.Variant> = new RandList(null, cast null);
        var variants: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (item in en.mob.BootlegRandom.variantHistory) {
            if (item == en.mob.Variant.Sword) {
                variants.push(item);
            }
        }
        var diff: Int = cast(historySize, Int) - variants.length;
        variantList.add(en.mob.Variant.Sword, ((diff < 0 ? 0 : diff) : Int));
        var variants2: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (item2 in en.mob.BootlegRandom.variantHistory) {
            if (item2 == en.mob.Variant.Shovel) {
                variants2.push(item2);
            }
        }
        var diff2: Int = cast(historySize, Int) - variants2.length;
        variantList.add(en.mob.Variant.Shovel, ((diff2 < 0 ? 0 : diff2) : Int));
        var variants3: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (item3 in en.mob.BootlegRandom.variantHistory) {
            if (item3 == en.mob.Variant.Bow) {
                variants3.push(item3);
            }
        }
        var diff3: Int = cast(historySize, Int) - variants3.length;
        variantList.add(en.mob.Variant.Bow, ((diff3 < 0 ? 0 : diff3) : Int));
        var variants4: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (item4 in en.mob.BootlegRandom.variantHistory) {
            if (item4 == en.mob.Variant.Homunculus) {
                variants4.push(item4);
            }
        }
        var diff4: Int = cast(historySize, Int) - variants4.length;
        variantList.add(en.mob.Variant.Homunculus, ((diff4 < 0 ? 0 : diff4) : Int));
        var ret: en.mob.Variant = variantList.draw(null);
        en.mob.BootlegRandom.variantHistory.push(ret);
        if (en.mob.BootlegRandom.variantHistory.length > cast(historySize, Int)) {
            en.mob.BootlegRandom.variantHistory.shift();
        }
        if (ret == null) {
            ret = en.mob.Variant.Sword;
        }
        return ret;
    }
}

class BootlegBase extends en.Mob implements en.interfaces.INecromancable {
    public static function create(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int, revealImmediatly: Bool): en.mob.BootlegRandom.BootlegBase {
        var e: en.mob.BootlegRandom.BootlegBase = new en.mob.BootlegRandom.BootlegBase(lvl, x, y, k, dmgTier, lifeTier, revealImmediatly);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [16926, 32068, 38538];

    public var soulHead: en.SmallSoul;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int, revealImmediatly: Bool) {
        super(lvl, x, y, k, dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        if (!revealImmediatly) {
            super.hide(1.5);
            super.setAffectS(5, 99999.0);
            super.setAffectS(80, 99999.0);
            super.setAffectS(81, 99999.0);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var id2: String = this._infos.id;
        var model: String;
        switch (id2) {
            case "BootlegBowman":
                model = "BootlegBeheadedBow";
            case "BootlegHomunculus":
                model = "BootlegBeheaded";
            case "BootlegShovelman":
                model = "BootlegBeheadedShovel";
            case "BootlegSwordsman":
                model = "BootlegBeheadedSword";
            default:
                throw "Mob kind should be a bootleg beheaded variant";
        }
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/" + model + "_tracks.json"));
        if (model != "BootlegBeheaded") {
            var smallSoul: en.SmallSoul = new en.SmallSoul(this._level, this.cx, this.cy, !this.hidden);
            smallSoul.init();
            this.soulHead = smallSoul;
            this.soulHead.parent = this;
        }
    }

    public override function init(): Void {
        super.init();
        this.rescaleBootLeg();
    }

    public override function preRevealAnim(r: Float): Void {
        this.spr.get_anim().play("bootlegRaise", null, null);
        this.spr.get_anim().setPlayRatio(r);
    }

    public function rescaleBootLeg(): Void {
        this.sprScaleX = 0.9 + Math.random() * 0.4;
        this.sprScaleY = this.sprScaleX;
        if (this.soulHead == null) {
            return;
        }
        this.soulHead.sprScaleX = this.sprScaleX;
        this.soulHead.sprScaleY = this.sprScaleX;
    }

    public override function reveal(): Void {
        super.reveal();
        this.rescaleBootLeg();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("risingFx", 1.5 * this.cd.baseFps, false);
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.revealDurationS, 14305573, 1501552);
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_rising, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
        if (this.soulHead != null) {
            this.soulHead.setActive(true);
        }
        super.removeAllAffects(5);
        super.removeAllAffects(80);
        super.removeAllAffects(81);
    }

    public override function canBeRevealedBy(hero: en.Hero): Bool {
        return false;
    }

    public function canStartNecromancy(): Bool {
        return this.hidden;
    }

    public function activateByNecromant(_necro: en.mob.Necromant): Entity {
        if (!this.canStartNecromancy()) {
            return null;
        }
        this.parent = _necro;
        this.reveal();
        super.setAffectS(79, 99999.0);
        super.setAttackTarget(_necro.aTarget);
        var fx2: Fx = this._level.fx;
        var _necroX: Float = (_necro.cx + _necro.xr) * 24.0;
        var _necroCenterY: Float = (_necro.cy + _necro.yr) * 24.0 - _necro.hei * 0.5;
        var headX: Float = this.get_headX();
        var headY: Float = this.get_headY();
        if (_necro._infos == null) {
            _necro._infos = Data.mob.byId.get(_necro.type);
        }
        var glowInnerColor: Null<Int> = _necro._infos.glowInnerColor;
        if (_necro._infos == null) {
            _necro._infos = Data.mob.byId.get(_necro.type);
        }
        fx2.lightningBolt(_necroX, _necroCenterY, headX, headY, 0.5, cast(glowInnerColor, Int), cast(_necro._infos.glowOuterColor, Int), null, null, null);
        return this;
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.soulHead != null) {
            this.soulHead.setActive(false);
            this.soulHead.destroy();
        }
    }

    public override function get_headX(): Float {
        if (this.life > 0 && !this.destroyed && this.spr != null && this.spr.frameData != null && this.spr.pivot != null && this.animationTracks != null) {
            var v: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
            var b: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("headBone");
            if (b == null) {
                return 0.0;
            }
            v += (b : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
            if (v == 0.0) {
                return super.get_headX();
            }
            return v;
        }
        return super.get_headX();
    }

    public override function get_headY(): Float {
        if (this.life > 0 && !this.destroyed && this.spr != null && this.spr.frameData != null && this.spr.pivot != null && this.animationTracks != null) {
            var height: Float = this.spr.frameData.realHei * this.spr.pivot.centerFactorY * (1.0 + (this.sprScaleY - 1.0) * this.spr.pivot.centerFactorY);
            var v: Float = this.spr.y - height;
            var b: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("headBone");
            if (b == null) {
                return 0.0;
            }
            v += (b : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
            if (v == 0.0) {
                return super.get_headY();
            }
            return v;
        }
        return super.get_headY();
    }

    public override function postUpdate(): Void {
        if (this.soulHead != null && !this.soulHead.eyeVisible) {
            this.soulHead.eyeVisible = true;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.soulHead.eyeColor = cast(this._infos.props.color, Int);
        }
        if (this.soulHead != null) {
            var soulHead: en.SmallSoul = this.soulHead;
            var dir: Int = (this.dir >= 0 ? 1 : -1);
            if (soulHead.onDirChange != null && soulHead.dir != dir) {
                soulHead.onDirChange(dir);
            }
            @:bypassAccessor soulHead.dir = dir;
        }
        super.postUpdate();
        if (this.hidden) {
            return;
        }
        if (this.soulHead != null) {
            this.soulHead.setPosPixel(this.get_headX() + this.dir * 2, this.get_headY() - 2.0);
        }
        if (this.cd.has("risingFx") && !this.cd.hasSetF("riseFx", 0.06 * this.cd.baseFps, false)) {
            this._level.fx.riseFromGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cd._getRatio(this.cd.key("risingFx")), null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegRandom.BootlegBase.__eclids;
    }
}
