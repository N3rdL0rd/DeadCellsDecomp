// This file has been completely decompiled.
package en.hero;

import level.LevelMap;
import libs.RandDeck;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Cooldown.Weapon;
import en.Active;
class Beheaded extends en.Hero {
    public static function create(game: pr.Game): en.hero.Beheaded {
        var e: en.hero.Beheaded = new en.hero.Beheaded(game);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [65095, 60929, 38538];

    public var debuffedFlyingSwords: Array<en.pet.FlyingSword>;

    public function new(game: pr.Game) {
        this.debuffedFlyingSwords = ([] : Array<en.pet.FlyingSword>);
        super(game, "Beheaded");
        this.weaponsManager = new tool.hero.weap.BeheadedWeaponsManager(this);
        this.mainSkillsManager = new tool.hero.mainSkills.BeheadedMainSkillsManager(this, game);
        this.activeSkillsManager = new tool.hero.activeSkills.BeheadedActiveSkillsManager(this);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.hero.Beheaded);

    public override function wakeup(lvl: pr.Level, cx: Int, cy: Int): Void {
        super.wakeup(lvl, cx, cy);
        var var9: User = (this._level == null ? null : this._level.game.user);
        var9.userSignals.itemUnlocked.add(this.onUnlockItem, null, null, null);
    }

    public override function onUnlockItem(kind: String): Void {
        super.onUnlockItem(kind);
        if (kind != "BlackHoleGreen" && tool.HeadCheckHelper.checkItemsUnlockedHeads(null)) {
            this._level.game.log.head("BlackHoleGreen");
        }
    }

    public override function createHead(): tool.HeroHead {
        return new tool.heroHeads.BeheadedHead();
    }

    public override function init(): Void {
        this.runAnims = ["run", "runB", "runDance", "runInjured", "runBInjured"].copy();
        super.init();
    }

    public function getRunAnimId(): String {
        if (!this.cd.fastCheck.exists(1560281088) && !this.cd.fastCheck.exists(826277888)) {
            if (super.getLifeRatio() <= 0.33) {
                return (super.hasAnySpeedBuff() ? "runBInjured" : "runInjured");
            }
            return (super.hasAnySpeedBuff() ? "runB" : "run");
        }
        return "runDance";
    }

    public override function initAnims(): Void {
        super.initAnims();
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/" + super.getSkinInfo().model + "_tracks.json"));
        var defaultAnimGroup: String = "idle";
        var spriteLib: SpriteLib = Assets.getHeroLib(super.getSkinInfo());
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(defaultAnimGroup);
        super.initSprite(spriteLib, defaultAnimGroup, 0.5, 0.5, Const.DP_ROOM_MAIN_HERO, true, null, normalTexture);
        this.spr.blendMode = h2d.BlendMode.None;
        this.spr.get_anim().registerStateAnim("atkSpin", 16, null, () -> this.affects[62].length > 0);
        this.spr.get_anim().registerStateAnim("rollEnd", 15, 0.6, function(): Bool {
            var var2: LevelMap;
            var var35: LevelMap;
            var arg0Cx: Int;
            var var37: Int;
            var arg0Yr: Float;
            var var8: LevelMap;
            var groundYr: Float;
            var var18: Bool;
            var var62: Int;
            var var26: Bool;
            var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (var18) {
                var26 = this.affects[3].length > 0 && this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("rollEnd") : LibGroup).anim.length / 60.0 * 0.5;
            } else {
                var26 = false;
            }
            if(var26){var var92=this._level==null?null:this._level.map;    var arg0Cx2: Int = this.cx;    var arg0Cy: Int = this.cy;    return !(arg0Cx2 >= 0 && arg0Cx2 < var92.wid && arg0Cy >= 0 && arg0Cy < var92.hei && var92.collisions[arg0Cx2 + arg0Cy * var92.wid] & 64 != 0);}return false;
        });
        this.spr.get_anim().registerStateAnim("dash", 13, null, function(): Bool {
            if(this.affects[3].length>0)return this.affects[61].length>0;return false;
        });
        this.spr.get_anim().registerStateAnim("rolling", 12, null, () -> this.affects[3].length > 0);
        this.spr.get_anim().registerStateAnim("jumpDown", 11, null, function(): Bool {
            var var8: LevelMap;
            var var33: LevelMap;
            var arg0Cx: Int;
            var var36: Int;
            var arg0Yr: Float;
            var groundYr: Float;
            var var22: Bool;
            var var60: LevelMap;
            var var63: Int;
            var var78: Bool;
            if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.collisionMode != CollisionMode.Pully) {
                var22 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var78 = !var22;
            } else {
                var78 = false;
            }
            if (var78 && this.dy >= 0.0) {
                return !this.cd.fastCheck.exists(734003200);
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("jumpUp", 10, null, function(): Bool {
            var var8: LevelMap;
            var var32: LevelMap;
            var arg0Cx: Int;
            var var35: Int;
            var arg0Yr: Float;
            var var12: LevelMap;
            var var12: LevelMap;
            var groundYr: Float;
            var var22: Bool;
            var var59: LevelMap;
            var var61: Int;
            var var62: Int;
            var var62: Int;
            if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.collisionMode != CollisionMode.Pully) {var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));return !ground;}return false;
        });
        this.spr.get_anim().registerStateAnim("climbIdleB", 9, null, function(): Bool {
            if(this.collisionMode==CollisionMode.Pully){var c=this.collisionMode==CollisionMode.Ladder||this.collisionMode==CollisionMode.WallGrab;return !c;}return false;
        });
        this.spr.get_anim().registerStateAnim("land", 7, null, () -> this.cd.fastCheck.exists(65011712));
        this.spr.get_anim().registerStateAnim("stun", 6, null, function(): Bool {
            var var2: LevelMap;
            var arg0Cx: Int;
            var var29: Int;
            var arg0Yr: Float;
            var var8: LevelMap;
            var groundYr: Float;
            var var18: Bool;
            var var54: Int;
            var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (var18) {
                if (this.affects[8].length > 0) {
                    return this.getHighestAffectDurationS(8) > 0.15;
                }
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("crouch", 5, null, function(): Bool {
            if(this.affects[3].length<=0)return this.affects[0].length>0;return true;
        });
        this.spr.get_anim().registerStateAnim("walk", 4, null, function(): Bool {
            var var2: LevelMap;
            var var29: LevelMap;
            var arg0Cx: Int;
            var var31: Int;
            var arg0Yr: Float;
            var var8: LevelMap;
            var groundYr: Float;
            var var18: Bool;
            var var54: LevelMap;
            var var56: Int;
            var var57: Int;
            var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var var23: Bool;
            if(var18||this.cd.fastCheck.exists(1562378240)){var dx=this.dx;var23=(dx<0.?-dx:dx)>=this.runSpd*0.1;}else var23=false;
            if (var23) {
                return this.cd.fastCheck.exists(222298112);
            }
            return false;
        });
        for(id in this.runAnims){
            this.spr.get_anim().registerStateAnim(id, 2, null, () -> {
                var runAnimId=this.getRunAnimId();
                if(id==runAnimId){
                    var dx=this.dx;
                    var var148:Bool;
                    if((dx<0.?-dx:dx)>=this.runSpd*0.25 || this.affects[68].length>0){
                        var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        var148=ground||this.cd.fastCheck.exists(1562378240);
                    }else var148=false;
                    if(var148){
                        var controller2=this.controller;
                        var var152=Main.ME.options.invertPlayerMovements?-1:1;
                        var var540:Bool;
                        var movementSticks: Array<Int> = controller2.getMovementSticks(null);
                        var rpButton = 11;
                        var rpButton2 = 13;
                        var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
                        var var166: Float;
                        if (controller2.isInputLocked()) {
                            var166 = 0.0;
                        } else if (controller2.parent.isHeld(rpButton)) {
                            var166 = -1.0 * var152;
                        } else if (controller2.parent.isHeld(rpButton2)) {
                            var166 = 1.0 * var152;
                        } else if (controller2.parent.gc == null) {
                            var166 = 0.0;
                        } else {
                            var rpSum: Float = 0.0;
                            for (rpStick in movementSticks) {
                                rpSum += controller2.parent.gc.stickValue(rpStick, leftDeadZone2);
                            }
                            var166 = rpSum * var152;
                        }
                        if (!(var166 < 0.0)) {
                            var controller3: tool.Controller.ControllerAccess = this.controller;
                            var var339: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
                            var rpButton3 = 11;
                            var rpButton4 = 13;
                            var leftDeadZone3: Null<Float> = controller3.leftDeadZone;
                            var var356: Float;
                            if (controller3.isInputLocked()) {
                                var356 = 0.0;
                            } else if (controller3.parent.isHeld(rpButton3)) {
                                var356 = -1.0 * var339;
                            } else if (controller3.parent.isHeld(rpButton4)) {
                                var356 = 1.0 * var339;
                            } else if (controller3.parent.gc == null) {
                                var356 = 0.0;
                            } else {
                                var rpSum2: Float = 0.0;
                                for (rpStick2 in movementSticks2) {
                                    rpSum2 += controller3.parent.gc.stickValue(rpStick2, leftDeadZone3);
                                }
                                var356 = rpSum2 * var339;
                            }
                            var540 = var356 > 0.0;
                        } else {
                            var540 = true;
                        }
                        if (!var540) {
                            return this._level.game.hasCinematic();
                        }
                        return true;
                    }return false;}return false;});
        }
        this.spr.get_anim().registerStateAnim("wallRun", 3, 1.5, function(): Bool {
            if(this.collisionMode==CollisionMode.WallGrab){var dy=this.dy+this.bdy;return (dy<0.?-dy:dy)>=0.1;}return false;
        });
        this.spr.get_anim().registerStateAnim("wallIdle", 2, null, () -> this.collisionMode == CollisionMode.WallGrab);
        this.spr.get_anim().registerStateAnim("climbIdleA", 1, null, () -> (this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) && this.climbPhase);
        this.spr.get_anim().registerStateAnim("climbIdleB", 1, null, () -> (this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) && !this.climbPhase);
        this.spr.get_anim().registerStateAnim("headPopLoop", 1, null, function(): Bool {
            var var2: LevelMap;
            var var27: LevelMap;
            var var27: LevelMap;
            var arg0Cx: Int;
            var var29: Int;
            var arg0Yr: Float;
            var var8: LevelMap;
            var groundYr: Float;
            var var18: Bool;
            var var52: LevelMap;
            var var52: LevelMap;
            var var54: Int;
            var var55: Int;
            var var55: Int;
            var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            return var18 && (pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>).length > 0;
        });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("dash", "crouch", "endDashCrouch", null, null, null);
        this.spr.get_anim().registerTransition("dash", "idle", "endDashCrouch", null, null, null);
        this.spr.get_anim().registerTransition("jumpUp", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("rollEnd", "idle", "rollIdle", 0.6, null, null);
        this.spr.get_anim().registerTransition("idle", "interact", "idleInteract", 2.5, null, null);
        this.spr.get_anim().registerTransition("interact", "idle", "interactIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("idle", "crouchInteract", "idleCrouchInteract", 2.5, null, null);
        this.spr.get_anim().registerTransition("crouchInteract", "idle", "crouchInteractIdle", cast 1, null, null);
        this.spr.get_anim().registerTransition("idle", "knocking", "idleKnocking", 1.5, null, null);
        this.spr.get_anim().registerTransition("knocking", "idle", "knockingIdle", 1.25, null, null);
        this.spr.get_anim().registerTransition("idle", "remain", "idleRemain", null, null, null);
        this.spr.get_anim().registerTransition("remain", "idle", "remainIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "stairs", "idleStairs", 1.5, null, null);
        this.spr.get_anim().registerTransition("idle", "castA", "idleCastA", 1.5, null, null);
        this.spr.get_anim().registerTransition("castA", "idle", "castAIdle", 1.5, null, null);
        for (id in this.runAnims) {
            var anim2: AnimManager = this.spr.get_anim();
            var var357_src = ["castA"];
            var var35 = ["idle", id];
            var var352: Null<Float> = 1.5;
            if (var352 == null) {
                var352 = 1.0;
            }
            for (var357 in var357_src) {
                for (var362 in var35) {
                    anim2.registerTransition(var357, var362, "castAIdle", var352, false, null);
                }
            }
            var anim3: AnimManager = this.spr.get_anim();
            var var390_src = ["land"];
            var var382: Array<String> = ["idle", id];
            var var384:Null<Float> = 1.5;
            if (var384 == null) {
                var384 = 1.0;
            }
            for (var390 in var390_src) {
                for (var396 in var382) {
                    anim3.registerTransition(var390, var396, "rise", var384, false, null);
                }
            }
            var anim4: AnimManager = this.spr.get_anim();
            var var425_src = ["crouch"];
            var var417: Array<String> = ["idle", id];
            var var419: Null<Float> = 1.5;
            if (var419 == null) {
                var419 = 1.0;
            }
            for (var425 in var425_src) {
                for (var431 in var417) {
                    anim4.registerTransition(var425, var431, "rise", var419, false, null);
                }
            }
            var anim5: AnimManager = this.spr.get_anim();
            var var460_src = ["endClimb"];
            var var452: Array<String> = ["idle", id];
            var var454: Null<Float> = 1.25;
            if (var454 == null) {
                var454 = 1.0;
            }
            for (var460 in var460_src) {
                for (var466 in var452) {
                    anim5.registerTransition(var460, var466, "rise", var454, false, null);
                }
            }
            this.spr.get_anim().registerTransition("dash", id, "endDashRun", null, null, null);
            this.spr.get_anim().registerTransition(id, "jumpDown", "jumpTransition", null, null, null);
            this.spr.get_anim().registerTransition(id, "idle", "runIdle", 1.25, null, () -> this.runFrames >= 15.0);
            this.spr.get_anim().registerTransition("idle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("runIdle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("rollEnd", id, "rollRun", 0.75, null, null);
            var anim6=this.spr.get_anim();
            var var539_src = ["blockDashShield"];
            var var530: Array<String> = ["idle", id];
            var var533: Null<Float> = cast 2;
            if (var533 == null) {
                var533 = 1.0;
            }
            for (var539 in var539_src) {
                for (var545 in var530) {
                    anim6.registerTransition(var539, var545, "blockEndDashShield", var533, false, null);
                }
            }
            var anim7: AnimManager = this.spr.get_anim();
            var var575_src = ["atkPunchA"];
            var var566: Array<String> = ["idle", id];
            var var569: Null<Float> = cast 2;
            if (var569 == null) {
                var569 = 1.0;
            }
            for (var575 in var575_src) {
                for (var581 in var566) {
                    anim7.registerTransition(var575, var581, "fightIdle", var569, false, null);
                }
            }
            var anim8: AnimManager = this.spr.get_anim();
            var var611_src = ["atkPunchB"];
            var var602: Array<String> = ["idle", id];
            var var605: Null<Float> = cast 2;
            if (var605 == null) {
                var605 = 1.0;
            }
            for (var611 in var611_src) {
                for (var617 in var602) {
                    anim8.registerTransition(var611, var617, "fightIdle", var605, false, null);
                }
            }
            var anim9: AnimManager = this.spr.get_anim();
            var var647_src = ["atkPunchC"];
            var var638: Array<String> = ["idle", id];
            var var641: Null<Float> = cast 2;
            if (var641 == null) {
                var641 = 1.0;
            }
            for (var647 in var647_src) {
                for (var653 in var638) {
                    anim9.registerTransition(var647, var653, "fightIdle", var641, false, null);
                }
            }
            var anim10: AnimManager = this.spr.get_anim();
            var var683_src = ["comboKickA"];
            var var674: Array<String> = ["idle", id];
            var var677: Null<Float> = cast 2;
            if (var677 == null) {
                var677 = 1.0;
            }
            for (var683 in var683_src) {
                for (var689 in var674) {
                    anim10.registerTransition(var683, var689, "fightIdle", var677, false, null);
                }
            }
            var anim11: AnimManager = this.spr.get_anim();
            var var719_src = ["comboKickB"];
            var var710: Array<String> = ["idle", id];
            var var713: Null<Float> = cast 2;
            if (var713 == null) {
                var713 = 1.0;
            }
            for (var719 in var719_src) {
                for (var725 in var710) {
                    anim11.registerTransition(var719, var725, "fightIdle", var713, false, null);
                }
            }
            var anim12: AnimManager = this.spr.get_anim();
            var var755_src = ["comboKickC"];
            var var746: Array<String> = ["idle", id];
            var var749: Null<Float> = cast 2;
            if (var749 == null) {
                var749 = 1.0;
            }
            for (var755 in var755_src) {
                for (var761 in var746) {
                    anim12.registerTransition(var755, var761, "fightIdle", var749, false, null);
                }
            }
        }
    }

    public override function initSpeechDeck(): Void {
        if (super.hasSkin("king", null)) {
            this.speechSfxDeck = new RandDeck(null);
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king1.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king2.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king3.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king4.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king5.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king6.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king7.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king8.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.shuffle();
        } else {
            this.speechSfxDeck = null;
        }
        super.initSpeechDeck();
    }

    public override function removeTemporaryItems(): Void {
        super.removeTemporaryItems();
        var debuffedFlyingSwords2: Array<en.pet.FlyingSword> = cast this.debuffedFlyingSwords;
        debuffedFlyingSwords2.splice(0, debuffedFlyingSwords2.length);
        if (this.inventory.hasItem("NotFlyingSword")) {
            var var21: Array<en.pet.FlyingSword> = ([] : Array<en.pet.FlyingSword>);
            for (var17 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43084) : Array<en.pet.FlyingSword>)) {
                if (var17.parent == this && var17.life > 0 && !var17.destroyed && var17.cd != null && var17.cd.fastCheck.exists(230686720)) {
                    var21.push(var17);
                }
            }
            this.debuffedFlyingSwords = var21;
            for (flyingSword in this.debuffedFlyingSwords) {
                flyingSword.removeOverrideWeapon(false);
            }
        }
    }

    public override function reapplyTemporaryItems(): Void {
        super.reapplyTemporaryItems();
        for (flyingSword in this.debuffedFlyingSwords) {
            if (flyingSword.life > 0 && !flyingSword.destroyed && this.inventory.getByPermanentId(flyingSword.item.permanentId) != null) {
                flyingSword.overrideEquipedWeapon(false);
            }
        }
        this.debuffedFlyingSwords = ([] : Array<en.pet.FlyingSword>);
    }

    public override function hasWeaponEquipped(id: String): Bool {
        var var11: String;
        var var13: Bool;
        var notFlyingSwordWeapon: tool.Cooldown.Weapon = this.weaponsManager.findInMain(tool.weap.NotFlyingSword);
        if (notFlyingSwordWeapon != null) {
            var notFlyingSword: tool.weap.NotFlyingSword = (cast notFlyingSwordWeapon : tool.weap.NotFlyingSword);
            if (notFlyingSword != null && notFlyingSword.swordPet != null) {
                var item: tool.InventItem;
                item = notFlyingSword.swordPet.getStoredWeaponItem();
                if (item != null) {
                    var itemKind: tool.InventItemKind;
                    itemKind = item.kind;
                    switch (itemKind) {
                        case Weapon(enumParam28):
                            var11 = enumParam28;
                        case Active(enumParam29):
                            var11 = enumParam29;
                        case Talisman(enumParam30):
                            var11 = enumParam30;
                        case BagItem(enumParam31):
                            var11 = enumParam31;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam32):
                            var11 = enumParam32;
                        case PreciousLoot(enumParam33):
                            var11 = enumParam33;
                        case Meta(enumParam34):
                            var11 = enumParam34;
                        case Perk(enumParam35):
                            var11 = enumParam35;
                        case Skin(enumParam36):
                            var11 = enumParam36;
                        case Head(enumParam37):
                            var11 = enumParam37;
                        case Aspect(enumParam38):
                            var11 = enumParam38;
                        case BossRushStatueUnlock(enumParam39):
                            var11 = enumParam39;
                    }
                    var13 = var11 == id;
                } else {
                    var13 = false;
                }
                if (var13) {
                    return true;
                }
            }
        }
        return super.hasWeaponEquipped(id);
    }

    public override function moveControlled(): Bool {
        if (!super.moveControlled()) {
            return this.cd.fastCheck.exists(1241513984);
        }
        return true;
    }

    public override function globalShieldFx(): Void {
        var activeSkillsManager2: tool.hero.HeroActiveSkillsManager = this.activeSkillsManager;
        if (activeSkillsManager2.hero._level == null || activeSkillsManager2.hero._level.getRunningPowers(pow.BubbleShieldPower, activeSkillsManager2.hero, null, cast activeSkillsManager2.__atkRunningPowers).length <= 0) {
            super.globalShieldFx();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var6: Bool;
        if (super.hasAnySpeedBuff() && !super.isChargingSkill()) {
            var var3 = this.dx + this.bdx;
            if (!((var3 < 0.0 ? -var3 : var3) >= 0.1)) {
                var var64: Float = this.dy + this.bdy;
                var6 = (var64 < 0.0 ? -var64 : var64) >= 0.1;
            } else {
                var6 = true;
            }
        } else {
            var6 = false;
        }
        var var84: Bool;
        if (var6) {
            var cd2: tool.Cooldown = this.cd;
            var var3 = 0.06 * this.cd.baseFps;
            var var12: Bool;
            var var5: Float;
            if (cd2.fastCheck.exists(1577058304)) {
                var12 = true;
            } else {
                var5 = Math.ffloor(var3 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1577058304);
                if (!(get2 != null && var5 < get2.frames && false)) {
                    if (var5 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var5;
                        } else {
                            var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(1577058304, var5);
                            cd2.fastCheck.set(1577058304, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            var84 = !var12;
        } else {
            var84 = false;
        }
        if (var84) {
            if ((1.0 + this.speedComboRun * (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + (this.affects[116].length > 0 ? super.getHighestAffectValue(116) : 0.0) + (this.affects[72].length > 0 ? this.runSpeedOnTrap : 0.0) + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul()) >= 1.0 + this.speedComboRun) {
                var var3 = pr.Game.ME.ftime % 30.0 / 30.0;
                var var147: Float = ((16380422 : UInt) >>> 16 : UInt);
                var var5: Float = var147 + ((((16405765 : UInt) >>> 16 : UInt)) - var147) * var3;
                var var159: Float = ((16380422 : UInt) >>> 8 & 255 : UInt);
                var var167: Float = var159 + ((((16405765 : UInt) >>> 8 & 255 : UInt)) - var159) * var3;
                var var171: Float = ((16380422 : UInt) & 255 : UInt);
                var var27: Float = var171 + ((((16405765 : UInt) & 255 : UInt)) - var171) * var3;
                tool.OnionSkin.fromEntity(this, null, Std.int((var5 > 0.0 ? var5 + 0.5 : (var5 < 0.0 ? var5 - 0.5 : 0.0))) << 16 | Std.int((var167 > 0.0 ? var167 + 0.5 : (var167 < 0.0 ? var167 - 0.5 : 0.0))) << 8 | Std.int((var27 > 0.0 ? var27 + 0.5 : (var27 < 0.0 ? var27 - 0.5 : 0.0))), 0.25);
                var var246: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var var51: Bool;
                if (var246) {
                    var var248: Float = this.dx + this.bdx;
                    var51 = (var248 < 0.0 ? -var248 : var248) >= 0.1;
                } else {
                    var51 = false;
                }
                if (var51) {
                    this._level.fx.groundSparks(this, 16477444, 3);
                }
            } else {
                tool.OnionSkin.fromEntity(this, null, 2665431, 0.15);
                var var326 = (1.0 + this.speedComboRun * (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + (this.affects[116].length > 0 ? super.getHighestAffectValue(116) : 0.0) + (this.affects[72].length > 0 ? this.runSpeedOnTrap : 0.0) + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul()) / (1.0 + this.speedComboRun);
                var var5: Float = ((13643567 : UInt) >>> 16 : UInt);
                var var336: Float = var5 + ((((7165407 : UInt) >>> 16 : UInt)) - var5) * var326;
                var var342: Float = ((13643567 : UInt) >>> 8 & 255 : UInt);
                var var351: Float = var342 + ((((7165407 : UInt) >>> 8 & 255 : UInt)) - var342) * var326;
                var var355: Float = ((13643567 : UInt) & 255 : UInt);
                var var359: Float = var355 + ((((7165407 : UInt) & 255 : UInt)) - var355) * var326;
                tool.OnionSkin.fromEntity(this, null, Std.int((var336 > 0.0 ? var336 + 0.5 : (var336 < 0.0 ? var336 - 0.5 : 0.0))) << 16 | Std.int((var351 > 0.0 ? var351 + 0.5 : (var351 < 0.0 ? var351 - 0.5 : 0.0))) << 8 | Std.int((var359 > 0.0 ? var359 + 0.5 : (var359 < 0.0 ? var359 - 0.5 : 0.0))), 0.05 + 0.15 * (1.0 + this.speedComboRun * (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + (this.affects[116].length > 0 ? super.getHighestAffectValue(116) : 0.0) + (this.affects[72].length > 0 ? this.runSpeedOnTrap : 0.0) + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul()) / (1.0 + this.speedComboRun));
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var464: Float = 0.06 * this.cd.baseFps;
        var var468: Bool;
        if (cd3.fastCheck.exists(1577058304)) {
            var468 = true;
        } else {
            cd3._setF(1577058304, var464, false);
            var468 = false;
        }
        if (!var468 && super.hasAnySpeedBuff()) {
            if ((1.0 + this.speedComboRun * (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + (this.affects[116].length > 0 ? super.getHighestAffectValue(116) : 0.0) + (this.affects[72].length > 0 ? this.runSpeedOnTrap : 0.0) + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul()) < 1.0 + this.speedComboRun) {
                tool.OnionSkin.fromEntity(this, null, 6984927, 0.25);
            }
        }
        if (this.cd.fastCheck.exists(1260388352) && !this.cd._hasSetF(1579155456, 0.06 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 13138521);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (!a.hasTag(27)) {
            this._level.game.data.gameFlags.set("NotFlawlessRun", 1);
            this._level.game.data.gameFlags.set("FlawlessBiome", 0);
        }
    }

    public override function displayCursePopup(count: Int, reason: String, hidePopup: Bool = false): Void {
        var customHeadItem: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("BlackHoleWhite");
        var var12: Bool = this._level.game.isTraining();
        if (!var12) {
            var var16: User = (this._level == null ? null : this._level.game.user);
            var12 = var16.itemMeta.hasUnlockedItem(customHeadItem.id);
            if (!var12 && this.curseCounter >= cast(customHeadItem.props.count, Int)) {
                var var27: User = (this._level == null ? null : this._level.game.user);
                var27.itemMeta.unlockItem(customHeadItem.id);
                this._level.game.log.head(customHeadItem.id);
            }
        }
        super.displayCursePopup(count, reason, hidePopup);
    }

    public override function addCells(v: Int, noStats: Bool = false): Void {
        super.addCells(v, noStats);
        if (tool.HeadCheckHelper.checkAmount(this.cells, "CellHead")) {
            this._level.game.log.head("CellHead");
        }
    }

    public override function onDie(): Void {
        super.onDie();
        if (this.affects[90].length > 0 && tool.HeadCheckHelper.unlockHead("BlobbyFlame")) {
            this._level.game.log.head("BlobbyFlame");
        }
        if (this.lastAtkData != null && this.lastAtkData.dmgType == DamageType.DarkMatter && tool.HeadCheckHelper.unlockHead("BlobbyFlameMalaise")) {
            this._level.game.log.head("BlobbyFlameMalaise");
        }
        if (this.lastAtkData != null && this.lastAtkData.source != null && Std.is(this.lastAtkData.source, en.ltrap.Lava) && tool.HeadCheckHelper.unlockHead("BlobbyFlameMagma")) {
            this._level.game.log.head("BlobbyFlameMagma");
        }
    }

    public override function addMoney(v: Int, noStats: Bool = false): Void {
        super.addMoney(v, noStats);
        if (!this._level.game.isTraining() && tool.HeadCheckHelper.checkAmount(this._level.game.data.money, "BlowTorchGold")) {
            this._level.game.log.head("BlowTorchGold");
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.hero.Beheaded.__eclids;
    }

    public override function getCLID(): Int {
        return en.hero.Beheaded.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.debuffedFlyingSwords = ([] : Array<en.pet.FlyingSword>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
