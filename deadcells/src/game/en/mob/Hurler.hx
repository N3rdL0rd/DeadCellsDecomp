// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import level.LevelMap;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import tool.Cooldown.__ClosureCtx_13225;
class Hurler extends en.Mob {
    public static var __eclids: Array<Int> = [47957, 32068, 38538];
    public var jumpBack: tool.skill.OldMobSkill;
    public var hurl: tool.skill.OldMobSkill;
    public var barrelSpr: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Hurler", dmgTier, lifeTier);
        this.hei = 62.400000000000006;
        this.radius = 24.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Hurler {
        var e: en.mob.Hurler = new en.mob.Hurler(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 R Finger2");
        }
        return null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Hurler.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Hurler0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var112_src = ["walk", "idle"];
        var var31: Array<String> = ["loadAtkA"];
        for (var112 in var112_src) {
            for (var115 in var31) {
                anim.registerTransition(var112, var115, "idleLoadAtkA", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var136_src = ["walk", "idle"];
        var var133: Array<String> = ["loadAtkB"];
        for (var136 in var136_src) {
            for (var142 in var133) {
                anim2.registerTransition(var136, var142, "idleLoadAtkB", 1.0, false, null);
            }
        }
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Hurler_tracks.json", hxd.res.Resource); }));
        var var153: Null<Int> = 0;
        var var155: Null<Float> = 0.5;
        var var157: Null<Float> = 0.5;
        var smoothSprite = null;
        var parentSprite: h2d.Object = null;
        if (var157 == null) {
            var157 = 0.0;
        }
        if (var155 == null) {
            var155 = 0.0;
        }
        if (var153 == null) {
            var153 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "explosiveBarrel", var153);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var155, Float);
        pivot2.centerFactorY = cast(var157, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.barrelSpr = hSprite;
        this._level.scroller.addChildAt(this.barrelSpr, Const.DP_ROOM_BACK);
        var barrelSpr2: HSprite = this.barrelSpr;
        var var175: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        barrelSpr2.scaleX = var175;
        barrelSpr2.scaleY = var175;
        this.barrelSpr.set_visible(false);
        var mInf: Rows.MobRow = Data.mob.byId.get("ExplosiveBarrel");
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: cast(mInf.glowInnerColor, Int), outer: mInf.glowOuterColor }];
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.barrelSpr.addShader(glowShader) : GlowKey);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.jumpBack = super.addAttack_tool_skill_OldMobSkill(tool.skill.mobSkill.JumpBack, "jumpBack");
        var melee: tool.skill.mobSkill.Melee = super.addAttack_tool_skill_mobSkill_Melee(tool.skill.mobSkill.Melee, "melee");
        melee.fxAnim = "fxHurlerAtkA/fxHurlerAtkA";
        var meleeAtkAnim: (Void -> Void) = melee.dynOnAttackAnim;
        melee.dynOnAttackAnim = function() {
            meleeAtkAnim();
            return this.barrelSpr.set_visible(true);
        };
        melee.dynOnExecute = function(_arg: Float) {
            this.barrelSpr.set_visible(false);
            var x: Int = this.cx + this.dir * 2;
            var map: LevelMap = (this._level == null ? null : this._level.map);
            if (map.hasColl(x, this.cy)) {
                x -= this.dir;
            }
            var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, x, this.cy, false, false);
            barrel.init();
            barrel.activate();
            barrel.setAffectS(5, 0.1);
            this._level.fx.dirtExplosion(x * 24, (this.cy + this.yr) * 24.0, 24.0, 6507316, 6451334);
            this._level.fx.wood(x * 24, (this.cy + this.yr) * 24.0, 6, null);
            this._level.viewport.shakeS(0.0, 0.8, 0.5);
            this.queueAttack(this.jumpBack, false, null);
            barrel.cd._setF(1925185536 | (this.__uid & 2097151), 99999.0 * barrel.cd.baseFps, false);
        };
        melee.dynOnInterrupt = function(_arg: Float) {
            return this.barrelSpr.set_visible(false);
        };
        var inf = super.getOldSkillInfos("hurl");
        this.hurl = super.createOldMobSkill(inf);
        this.hurl.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.distance, null, null);
        this.hurl.canUse = () -> this.aTarget != null && this.aTarget.cy >= this.cy;
        this.hurl.dynOnChargeStart = function() {
            var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            this.hurl.playChargeSfx(null, null);
        };
        this.hurl.dynOnExecute = function(_arg: Float): Void {
            var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            var x: Int = this.cx + this.dir * Math.round(cast(inf.props.x, Float));
            var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, x, this.cy - Math.round(cast(inf.props.y, Float)), false, false);
            barrel.init();
            barrel.activate();
            var dir2: Int = this.dir >= 0 ? 1 : -1;
            if (barrel.onDirChange != null && barrel.dir != dir2) {
                barrel.onDirChange(dir2);
            }
            @:bypassAccessor barrel.dir = dir2;
            barrel.bounce(true);
            barrel.setAffectS(5, 0.1);
            this.hurl.playReleaseSfx(null, null);
            barrel.cd._setF(1925185536 | (this.__uid & 2097151), 99999.0 * barrel.cd.baseFps, false);
        };
    }

    public override function inDetectArea(e: Entity): Bool {
        if (!super.inDetectArea(e)) {
            return this.hurl.getTouchingAreaFor(e) != null
                && (e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) != null
                && ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) != (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy))
                    ? (e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)).isConnected(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy))
                    : true);
        }
        return true;
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.jumpBack.coolDownF > 0.0) {
            this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        }
    }

    public override function get_shootX(): Float {
        if (this.get_handTracks() == null) {
            return super.get_shootX();
        }
        var px: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return px + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public override function get_shootY(): Float {
        if (this.get_handTracks() == null) {
            return super.get_shootY();
        }
        var py: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return py + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var barrelSpr2: HSprite = this.barrelSpr;
        var shootX: Float = this.get_shootX();
        barrelSpr2.x = shootX;
        var barrelSpr3: HSprite = this.barrelSpr;
        var shootY: Float = this.get_shootY();
        barrelSpr3.y = shootY;
    }

    public override function destroy(): Void {
        super.destroy();
        this.barrelSpr.set_visible(false);
        this.barrelSpr = null;
    }

    public override function onDamage(atk: tool.atk.AttackData): Void {
        super.onDamage(atk);
        if (this.life <= 0 && atk.source != null && Std.is(atk.source, en.inter.ExplosiveBarrel) && atk.source.cd.fastCheck.exists(1925185536 | (this.__uid & 2097151))) {
            Achievements.setAchievement(EAchievement.FEAT_KILLWITH_BARREL);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Hurler.__eclids;
    }

    @:generated public static function __anon_28094(arg0: __ClosureCtx_13225, inf: Float): Void {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_13225.Ctx(_, __param): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_13225.Ctx(_, __param): __param; }).execAnimSpd, Float);
        }
        var x: Int = (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).dir * Math.round(cast((switch (arg0) { case __ClosureCtx_13225.Ctx(_, __param): __param; }).props.x, Float));
        var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel((switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; })._level, x, (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).cy - Math.round(cast((switch (arg0) { case __ClosureCtx_13225.Ctx(_, __param): __param; }).props.y, Float)), false, false);
        barrel.init();
        barrel.activate();
        var var68: Int = ((switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).dir >= 0 ? 1 : -1);
        if (barrel.onDirChange != null && barrel.dir != var68) {
            barrel.onDirChange(var68);
        }
        @:bypassAccessor barrel.dir = var68;
        barrel.bounce(true);
        barrel.setAffectS(5, 0.1);
        (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).hurl.playReleaseSfx(null, null);
        var barrelCd: tool.Cooldown = barrel.cd;
        var var85: Int = 1925185536 | ((switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).__uid & 2097151);
        barrelCd._setF(var85, 99999.0 * barrel.cd.baseFps, false);
    }
}
