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

    public var debuffedFlyingSwords: Array<en.pet.FlyingSword> = ([] : Array<en.pet.FlyingSword>);

    public function new(game: pr.Game) {
        super(game, "Beheaded");
        this.weaponsManager = new tool.hero.weap.BeheadedWeaponsManager(this);
        this.mainSkillsManager = new tool.hero.mainSkills.BeheadedMainSkillsManager(this, game);
        this.activeSkillsManager = new tool.hero.activeSkills.BeheadedActiveSkillsManager(this);
    }

    public override function wakeup(lvl: pr.Level, cx: Int, cy: Int): Void {
        super.wakeup(lvl, cx, cy);
        var user: User = (this._level == null ? null : this._level.game.user);
        user.userSignals.itemUnlocked.add(this.onUnlockItem, null, null, null);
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
            var levelMap: LevelMap;
            var value: LevelMap;
            var arg0Cx: Int;
            var n: Int;
            var arg0Yr: Float;
            var levelMap2: LevelMap;
            var groundYr: Float;
            var flag: Bool;
            var n2: Int;
            var flag2: Bool;
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag) {
                flag2 = this.affects[3].length > 0 && this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("rollEnd") : LibGroup).anim.length / 60.0 * 0.5;
            } else {
                flag2 = false;
            }
            if(flag2){var value2=this._level==null?null:this._level.map;    var arg0Cx2: Int = this.cx;    var arg0Cy: Int = this.cy;    return !(arg0Cx2 >= 0 && arg0Cx2 < value2.wid && arg0Cy >= 0 && arg0Cy < value2.hei && value2.collisions[arg0Cx2 + arg0Cy * value2.wid] & 64 != 0);}return false;
        });
        this.spr.get_anim().registerStateAnim("dash", 13, null, function(): Bool {
            if(this.affects[3].length>0)return this.affects[61].length>0;return false;
        });
        this.spr.get_anim().registerStateAnim("rolling", 12, null, () -> this.affects[3].length > 0);
        this.spr.get_anim().registerStateAnim("jumpDown", 11, null, function(): Bool {
            var levelMap2: LevelMap;
            var levelMap3: LevelMap;
            var arg0Cx: Int;
            var n3: Int;
            var arg0Yr: Float;
            var groundYr: Float;
            var flag3: Bool;
            var levelMap4: LevelMap;
            var n4: Int;
            var flag4: Bool;
            if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.collisionMode != CollisionMode.Pully) {
                flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                flag4 = !flag3;
            } else {
                flag4 = false;
            }
            if (flag4 && this.dy >= 0.0) {
                return !this.cd.fastCheck.exists(734003200);
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("jumpUp", 10, null, function(): Bool {
            var levelMap2: LevelMap;
            var levelMap5: LevelMap;
            var arg0Cx: Int;
            var value: Int;
            var arg0Yr: Float;
            var levelMap6: LevelMap;
            var levelMap6: LevelMap;
            var groundYr: Float;
            var flag3: Bool;
            var levelMap7: LevelMap;
            var n5: Int;
            var n2: Int;
            var n2: Int;
            if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.collisionMode != CollisionMode.Pully) {var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));return !ground;}return false;
        });
        this.spr.get_anim().registerStateAnim("climbIdleB", 9, null, function(): Bool {
            if(this.collisionMode==CollisionMode.Pully){var c=this.collisionMode==CollisionMode.Ladder||this.collisionMode==CollisionMode.WallGrab;return !c;}return false;
        });
        this.spr.get_anim().registerStateAnim("land", 7, null, () -> this.cd.fastCheck.exists(65011712));
        this.spr.get_anim().registerStateAnim("stun", 6, null, function(): Bool {
            var levelMap: LevelMap;
            var arg0Cx: Int;
            var n6: Int;
            var arg0Yr: Float;
            var levelMap2: LevelMap;
            var groundYr: Float;
            var flag: Bool;
            var n7: Int;
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag) {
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
            var levelMap: LevelMap;
            var n6: LevelMap;
            var arg0Cx: Int;
            var n8: Int;
            var arg0Yr: Float;
            var levelMap2: LevelMap;
            var groundYr: Float;
            var flag: Bool;
            var n7: LevelMap;
            var n9: Int;
            var n10: Int;
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag5: Bool;
            if(flag||this.cd.fastCheck.exists(1562378240)){var dx=this.dx;flag5=(dx<0.?-dx:dx)>=this.runSpd*0.1;}else flag5=false;
            if (flag5) {
                return this.cd.fastCheck.exists(222298112);
            }
            return false;
        });
        for(id in this.runAnims){
            this.spr.get_anim().registerStateAnim(id, 2, null, () -> {
                var runAnimId=this.getRunAnimId();
                if(id==runAnimId){
                    var dx=this.dx;
                    var exists:Bool;
                    if((dx<0.?-dx:dx)>=this.runSpd*0.25 || this.affects[68].length>0){
                        var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        exists=ground||this.cd.fastCheck.exists(1562378240);
                    }else exists=false;
                    if(exists){
                        var controller2=this.controller;
                        var value3=Main.ME.options.invertPlayerMovements?-1:1;
                        var flag6:Bool;
                        var movementSticks: Array<Int> = controller2.getMovementSticks(null);
                        var rpButton = 11;
                        var rpButton2 = 13;
                        var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
                        var value4: Float;
                        if (controller2.isInputLocked()) {
                            value4 = 0.0;
                        } else if (controller2.parent.isHeld(rpButton)) {
                            value4 = -1.0 * value3;
                        } else if (controller2.parent.isHeld(rpButton2)) {
                            value4 = 1.0 * value3;
                        } else if (controller2.parent.gc == null) {
                            value4 = 0.0;
                        } else {
                            var rpSum: Float = 0.0;
                            for (rpStick in movementSticks) {
                                rpSum += controller2.parent.gc.stickValue(rpStick, leftDeadZone2);
                            }
                            value4 = rpSum * value3;
                        }
                        if (!(value4 < 0.0)) {
                            var controller3: tool.Controller.ControllerAccess = this.controller;
                            var n11: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
                            var rpButton3 = 11;
                            var rpButton4 = 13;
                            var leftDeadZone3: Null<Float> = controller3.leftDeadZone;
                            var value5: Float;
                            if (controller3.isInputLocked()) {
                                value5 = 0.0;
                            } else if (controller3.parent.isHeld(rpButton3)) {
                                value5 = -1.0 * n11;
                            } else if (controller3.parent.isHeld(rpButton4)) {
                                value5 = 1.0 * n11;
                            } else if (controller3.parent.gc == null) {
                                value5 = 0.0;
                            } else {
                                var rpSum2: Float = 0.0;
                                for (rpStick2 in movementSticks2) {
                                    rpSum2 += controller3.parent.gc.stickValue(rpStick2, leftDeadZone3);
                                }
                                value5 = rpSum2 * n11;
                            }
                            flag6 = value5 > 0.0;
                        } else {
                            flag6 = true;
                        }
                        if (!flag6) {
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
            var levelMap: LevelMap;
            var levelMap8: LevelMap;
            var levelMap8: LevelMap;
            var arg0Cx: Int;
            var n6: Int;
            var arg0Yr: Float;
            var levelMap2: LevelMap;
            var groundYr: Float;
            var flag: Bool;
            var levelMap9: LevelMap;
            var levelMap9: LevelMap;
            var n7: Int;
            var n12: Int;
            var n12: Int;
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            return flag && (pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>).length > 0;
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
            var value6 = ["castA"];
            var value = ["idle", id];
            var value7: Null<Float> = 1.5;
            if (value7 == null) {
                value7 = 1.0;
            }
            for (item in value6) {
                for (item2 in value) {
                    anim2.registerTransition(item, item2, "castAIdle", value7, false, null);
                }
            }
            var anim3: AnimManager = this.spr.get_anim();
            var value8 = ["land"];
            var list: Array<String> = ["idle", id];
            var value9:Null<Float> = 1.5;
            if (value9 == null) {
                value9 = 1.0;
            }
            for (item3 in value8) {
                for (item4 in list) {
                    anim3.registerTransition(item3, item4, "rise", value9, false, null);
                }
            }
            var anim4: AnimManager = this.spr.get_anim();
            var value10 = ["crouch"];
            var list2: Array<String> = ["idle", id];
            var value11: Null<Float> = 1.5;
            if (value11 == null) {
                value11 = 1.0;
            }
            for (item5 in value10) {
                for (item6 in list2) {
                    anim4.registerTransition(item5, item6, "rise", value11, false, null);
                }
            }
            var anim5: AnimManager = this.spr.get_anim();
            var value12 = ["endClimb"];
            var list3: Array<String> = ["idle", id];
            var value13: Null<Float> = 1.25;
            if (value13 == null) {
                value13 = 1.0;
            }
            for (item7 in value12) {
                for (item8 in list3) {
                    anim5.registerTransition(item7, item8, "rise", value13, false, null);
                }
            }
            this.spr.get_anim().registerTransition("dash", id, "endDashRun", null, null, null);
            this.spr.get_anim().registerTransition(id, "jumpDown", "jumpTransition", null, null, null);
            this.spr.get_anim().registerTransition(id, "idle", "runIdle", 1.25, null, () -> this.runFrames >= 15.0);
            this.spr.get_anim().registerTransition("idle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("runIdle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("rollEnd", id, "rollRun", 0.75, null, null);
            var anim6=this.spr.get_anim();
            var value14 = ["blockDashShield"];
            var list4: Array<String> = ["idle", id];
            var value15: Null<Float> = cast 2;
            if (value15 == null) {
                value15 = 1.0;
            }
            for (item9 in value14) {
                for (item10 in list4) {
                    anim6.registerTransition(item9, item10, "blockEndDashShield", value15, false, null);
                }
            }
            var anim7: AnimManager = this.spr.get_anim();
            var value16 = ["atkPunchA"];
            var list5: Array<String> = ["idle", id];
            var value17: Null<Float> = cast 2;
            if (value17 == null) {
                value17 = 1.0;
            }
            for (item11 in value16) {
                for (item12 in list5) {
                    anim7.registerTransition(item11, item12, "fightIdle", value17, false, null);
                }
            }
            var anim8: AnimManager = this.spr.get_anim();
            var value18 = ["atkPunchB"];
            var list6: Array<String> = ["idle", id];
            var value19: Null<Float> = cast 2;
            if (value19 == null) {
                value19 = 1.0;
            }
            for (item13 in value18) {
                for (item14 in list6) {
                    anim8.registerTransition(item13, item14, "fightIdle", value19, false, null);
                }
            }
            var anim9: AnimManager = this.spr.get_anim();
            var value20 = ["atkPunchC"];
            var list7: Array<String> = ["idle", id];
            var value21: Null<Float> = cast 2;
            if (value21 == null) {
                value21 = 1.0;
            }
            for (item15 in value20) {
                for (item16 in list7) {
                    anim9.registerTransition(item15, item16, "fightIdle", value21, false, null);
                }
            }
            var anim10: AnimManager = this.spr.get_anim();
            var value22 = ["comboKickA"];
            var list8: Array<String> = ["idle", id];
            var value23: Null<Float> = cast 2;
            if (value23 == null) {
                value23 = 1.0;
            }
            for (item17 in value22) {
                for (item18 in list8) {
                    anim10.registerTransition(item17, item18, "fightIdle", value23, false, null);
                }
            }
            var anim11: AnimManager = this.spr.get_anim();
            var value24 = ["comboKickB"];
            var list9: Array<String> = ["idle", id];
            var value25: Null<Float> = cast 2;
            if (value25 == null) {
                value25 = 1.0;
            }
            for (item19 in value24) {
                for (item20 in list9) {
                    anim11.registerTransition(item19, item20, "fightIdle", value25, false, null);
                }
            }
            var anim12: AnimManager = this.spr.get_anim();
            var value26 = ["comboKickC"];
            var list10: Array<String> = ["idle", id];
            var value27: Null<Float> = cast 2;
            if (value27 == null) {
                value27 = 1.0;
            }
            for (item21 in value26) {
                for (item22 in list10) {
                    anim12.registerTransition(item21, item22, "fightIdle", value27, false, null);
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
        var debuffedFlyingSwords: Array<en.pet.FlyingSword> = cast this.debuffedFlyingSwords;
        debuffedFlyingSwords.splice(0, debuffedFlyingSwords.length);
        if (this.inventory.hasItem("NotFlyingSword")) {
            var debuffedFlyingSwords3: Array<en.pet.FlyingSword> = ([] : Array<en.pet.FlyingSword>);
            for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43084) : Array<en.pet.FlyingSword>)) {
                if (item.parent == this && item.life > 0 && !item.destroyed && item.cd != null && item.cd.fastCheck.exists(230686720)) {
                    debuffedFlyingSwords3.push(item);
                }
            }
            this.debuffedFlyingSwords = debuffedFlyingSwords3;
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
        var enumParam: String;
        var flag: Bool;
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
                            enumParam = enumParam28;
                        case Active(enumParam29):
                            enumParam = enumParam29;
                        case Talisman(enumParam30):
                            enumParam = enumParam30;
                        case BagItem(enumParam31):
                            enumParam = enumParam31;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam32):
                            enumParam = enumParam32;
                        case PreciousLoot(enumParam33):
                            enumParam = enumParam33;
                        case Meta(enumParam34):
                            enumParam = enumParam34;
                        case Perk(enumParam35):
                            enumParam = enumParam35;
                        case Skin(enumParam36):
                            enumParam = enumParam36;
                        case Head(enumParam37):
                            enumParam = enumParam37;
                        case Aspect(enumParam38):
                            enumParam = enumParam38;
                        case BossRushStatueUnlock(enumParam39):
                            enumParam = enumParam39;
                    }
                    flag = enumParam == id;
                } else {
                    flag = false;
                }
                if (flag) {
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
        var activeSkillsManager: tool.hero.HeroActiveSkillsManager = this.activeSkillsManager;
        if (activeSkillsManager.hero._level == null || activeSkillsManager.hero._level.getRunningPowers(pow.BubbleShieldPower, activeSkillsManager.hero, null, cast activeSkillsManager.__atkRunningPowers).length <= 0) {
            super.globalShieldFx();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (super.hasAnySpeedBuff() && !super.isChargingSkill()) {
            var value = this.dx + this.bdx;
            if (!((value < 0.0 ? -value : value) >= 0.1)) {
                var value2: Float = this.dy + this.bdy;
                flag = (value2 < 0.0 ? -value2 : value2) >= 0.1;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            var value = 0.06 * this.cd.baseFps;
            var flag3: Bool;
            var frames: Float;
            if (cd2.fastCheck.exists(1577058304)) {
                flag3 = true;
            } else {
                frames = Math.ffloor(value * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1577058304);
                if (!(get2 != null && frames < get2.frames && false)) {
                    if (frames <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1577058304, frames);
                            cd2.fastCheck.set(1577058304, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                flag3 = false;
            }
            flag2 = !flag3;
        } else {
            flag2 = false;
        }
        if (flag2) {
            if ((1.0 + this.speedComboRun * (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + (this.affects[116].length > 0 ? super.getHighestAffectValue(116) : 0.0) + (this.affects[72].length > 0 ? this.runSpeedOnTrap : 0.0) + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul()) >= 1.0 + this.speedComboRun) {
                var value = pr.Game.ME.ftime % 30.0 / 30.0;
                var value3: Float = ((16380422 : UInt) >>> 16 : UInt);
                var frames: Float = value3 + ((((16405765 : UInt) >>> 16 : UInt)) - value3) * value;
                var value4: Float = ((16380422 : UInt) >>> 8 & 255 : UInt);
                var value5: Float = value4 + ((((16405765 : UInt) >>> 8 & 255 : UInt)) - value4) * value;
                var value6: Float = ((16380422 : UInt) & 255 : UInt);
                var value7: Float = value6 + ((((16405765 : UInt) & 255 : UInt)) - value6) * value;
                tool.OnionSkin.fromEntity(this, null, Std.int((frames > 0.0 ? frames + 0.5 : (frames < 0.0 ? frames - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))), 0.25);
                var flag4: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var flag5: Bool;
                if (flag4) {
                    var value8: Float = this.dx + this.bdx;
                    flag5 = (value8 < 0.0 ? -value8 : value8) >= 0.1;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    this._level.fx.groundSparks(this, 16477444, 3);
                }
            } else {
                tool.OnionSkin.fromEntity(this, null, 2665431, 0.15);
                var value9 = (1.0 + this.speedComboRun * (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + (this.affects[116].length > 0 ? super.getHighestAffectValue(116) : 0.0) + (this.affects[72].length > 0 ? this.runSpeedOnTrap : 0.0) + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul()) / (1.0 + this.speedComboRun);
                var frames: Float = ((13643567 : UInt) >>> 16 : UInt);
                var value10: Float = frames + ((((7165407 : UInt) >>> 16 : UInt)) - frames) * value9;
                var value11: Float = ((13643567 : UInt) >>> 8 & 255 : UInt);
                var value12: Float = value11 + ((((7165407 : UInt) >>> 8 & 255 : UInt)) - value11) * value9;
                var value13: Float = ((13643567 : UInt) & 255 : UInt);
                var value14: Float = value13 + ((((7165407 : UInt) & 255 : UInt)) - value13) * value9;
                tool.OnionSkin.fromEntity(this, null, Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) << 16 | Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) << 8 | Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))), 0.05 + 0.15 * (1.0 + this.speedComboRun * (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= super.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + (this.affects[116].length > 0 ? super.getHighestAffectValue(116) : 0.0) + (this.affects[72].length > 0 ? this.runSpeedOnTrap : 0.0) + (this.affects[69].length > 0 ? 0.4 : 0.0) + (this.affects[71].length > 0 ? 0.2 : 0.0) + (this.affects[70].length > 0 ? 0.2 : 0.0) + this.activeSkillsManager.getRunSpeedMul()) / (1.0 + this.speedComboRun));
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var value15: Float = 0.06 * this.cd.baseFps;
        var flag6: Bool;
        if (cd3.fastCheck.exists(1577058304)) {
            flag6 = true;
        } else {
            cd3._setF(1577058304, value15, false);
            flag6 = false;
        }
        if (!flag6 && super.hasAnySpeedBuff()) {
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
        var customHeadItem: Rows.ItemRow2 = Data.item.byId.get("BlackHoleWhite");
        var isTraining: Bool = this._level.game.isTraining();
        if (!isTraining) {
            var user: User = (this._level == null ? null : this._level.game.user);
            isTraining = user.itemMeta.hasUnlockedItem(customHeadItem.id);
            if (!isTraining && this.curseCounter >= cast(customHeadItem.props.count, Int)) {
                var user2: User = (this._level == null ? null : this._level.game.user);
                user2.itemMeta.unlockItem(customHeadItem.id);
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
}
