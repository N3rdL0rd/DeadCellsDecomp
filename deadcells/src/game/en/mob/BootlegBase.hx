// This file has been completely decompiled.
package en.mob;
class BootlegBase extends en.Mob implements en.interfaces.INecromancable {
    public static function create(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int, revealImmediatly: Bool): en.mob.BootlegBase {
        var e: en.mob.BootlegBase = new en.mob.BootlegBase(lvl, x, y, k, dmgTier, lifeTier, revealImmediatly);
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

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BootlegBase);

    public override function initGfx(): Void {
        var model: String;
        super.initGfx();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var id2: String = this._infos.id;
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
        var cdInst: tool.Cooldown.CdInst;
        super.reveal();
        this.rescaleBootLeg();
        var cd2: tool.Cooldown = this.cd;
        var var33: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(505413632);
        if (get2 == null || !(var33 < get2.frames) || !false) {
            if (var33 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var33;
                } else {
                    cdInst = new tool.Cooldown.CdInst(505413632, var33);
                    cd2.fastCheck.set(505413632, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.revealDurationS, 14305573, 1501552);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_rising.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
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
        var var29: Float = (_necro.cx + _necro.xr) * 24.0;
        var var39: Float = (_necro.cy + _necro.yr) * 24.0 - _necro.hei * 0.5;
        var headX: Float = this.get_headX();
        var headY: Float = this.get_headY();
        if (_necro._infos == null) {
            _necro._infos = Data.mob.byId.get(_necro.type);
        }
        var glowInnerColor2: Null<Int> = _necro._infos.glowInnerColor;
        if (_necro._infos == null) {
            _necro._infos = Data.mob.byId.get(_necro.type);
        }
        fx2.lightningBolt(var29, var39, headX, headY, 0.5, cast(glowInnerColor2, Int), cast(_necro._infos.glowOuterColor, Int), null, null, null);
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
        var var21: Bool;
        var var62: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var79: Bool;
        if (this.soulHead != null && !this.soulHead.eyeVisible) {
            this.soulHead.eyeVisible = true;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.soulHead.eyeColor = cast(this._infos.props.color, Int);
        }
        if (this.soulHead != null) {
            var soulHead2: en.SmallSoul = this.soulHead;
            var var38: Int = (this.dir >= 0 ? 1 : -1);
            if (soulHead2.onDirChange != null && soulHead2.dir != var38) {
                soulHead2.onDirChange(var38);
            }
            soulHead2.dir = var38;
        }
        super.postUpdate();
        if (this.hidden) {
            return;
        }
        if (this.soulHead != null) {
            this.soulHead.setPosPixel(this.get_headX() + this.dir * 2, this.get_headY() - 2.0);
        }
        if (this.cd.fastCheck.exists(505413632)) {
            var cd2: tool.Cooldown = this.cd;
            var var55: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(507510784)) {
                var21 = true;
            } else {
                var62 = Math.ffloor(var55 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(507510784);
                if (get2 == null || !(var62 < get2.frames) || !false) {
                    if (var62 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var62;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(507510784, var62);
                            cd2.fastCheck.set(507510784, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var21 = false;
            }
            var79 = !var21;
        } else {
            var79 = false;
        }
        if (var79) {
            this._level.fx.riseFromGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cd._getRatio(505413632), null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegBase.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.BootlegBase.__clid;
    }
}
