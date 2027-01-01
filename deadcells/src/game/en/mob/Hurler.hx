// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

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
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 R Finger2");
        }
        return null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Hurler.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Hurler0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransitions(["walk", "idle"], ["loadAtkA"], "idleLoadAtkA");
        this.spr.get_anim().registerTransitions(["walk", "idle"], ["loadAtkB"], "idleLoadAtkB");
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.atlas.Hurler_tracks);
        var hSprite: HSprite = Assets.gameElements.h_get("explosiveBarrel", 0, 0.5, 0.5);
        this.barrelSpr = hSprite;
        this._level.scroller.addChildAt(this.barrelSpr, Const.DP_ROOM_BACK);
        var barrelSpr: HSprite = this.barrelSpr;
        var scaleX: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        barrelSpr.scaleX = scaleX;
        barrelSpr.scaleY = scaleX;
        this.barrelSpr.set_visible(false);
        var mInf = Data.mob.byId.get("ExplosiveBarrel");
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
            var levelMap: LevelMap = this.getLevelMap();
            if (levelMap.hasColl(x, this.cy)) {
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
            barrel.cd.setF("hurlerBarrel" + this.__uid, 99999.0 * barrel.cd.baseFps, false);
        };
        melee.dynOnInterrupt = function(_arg: Float) {
            return this.barrelSpr.set_visible(false);
        };
        var inf = super.getOldSkillInfos("hurl");
        this.hurl = super.createOldMobSkill(inf);
        this.hurl.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.distance, null, null);
        this.hurl.canUse = () -> this.aTarget != null && this.aTarget.cy >= this.cy;
        this.hurl.dynOnChargeStart = function() {
            this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
            this.hurl.playChargeSfx(null, null);
        };
        this.hurl.dynOnExecute = function(_arg: Float): Void {
            this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
            var x: Int = this.cx + this.dir * Math.round(cast(inf.props.x, Float));
            var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, x, this.cy - Math.round(cast(inf.props.y, Float)), false, false);
            barrel.init();
            barrel.activate();
            barrel.dir = this.dir;
            barrel.bounce(true);
            barrel.setAffectS(5, 0.1);
            this.hurl.playReleaseSfx(null, null);
            barrel.cd.setF("hurlerBarrel" + this.__uid, 99999.0 * barrel.cd.baseFps, false);
        };
    }

    public override function inDetectArea(e: Entity): Bool {
        if (!super.inDetectArea(e)) {
            return this.hurl.getTouchingAreaFor(e) != null
                && e.getRoom() != null
                && (e.getRoom() != this.getRoom()
                    ? e.getRoom().isConnected(this.getRoom())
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
        if (this.life <= 0 && atk.source != null && Std.is(atk.source, en.inter.ExplosiveBarrel) && atk.source.cd.has("hurlerBarrel" + this.__uid)) {
            Achievements.setAchievement(EAchievement.FEAT_KILLWITH_BARREL);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Hurler.__eclids;
    }
}
