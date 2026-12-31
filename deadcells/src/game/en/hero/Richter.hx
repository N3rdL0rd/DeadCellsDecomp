// This file has been completely decompiled.
package en.hero;

import cine.RichterDeath;
import level.LevelMap;
import ui.HUD;
import libs.heaps.GamePad;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import shader.ColorBlend;
import shader.ColorMap;
import UserStats;

class Richter extends en.Hero {
    public static function create(game: pr.Game): en.hero.Richter {
        var e: en.hero.Richter = new en.hero.Richter(game);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [47917, 60929, 38538];

    public var wasRunning: Bool = false;

    public function new(game: pr.Game) {
        super(game, "Richter");
        this.cells = 0;
        this.curseCounter = 0;
        this.weaponsManager = new tool.hero.weap.RichterWeaponsManager(this);
        this.mainSkillsManager = new tool.hero.mainSkills.RichterMainSkillsManager(this, game);
        this.activeSkillsManager = new tool.hero.activeSkills.RichterActiveSkillsManager(this);
        this.gravityFrict = 0.95;
    }

    public override function init(): Void {
        this.inventory.removeAllEquipments();
        this.runAnims = ["run", "runB", "runDance", "runInjured", "runBInjured"].copy();
        super.init();
        super.fullHeal();
        Cdb.NO_RANDOM = true;
    }

    public override function dispose(): Void {
        super.dispose();
        Cdb.NO_RANDOM = false;
    }

    public function getRunAnimId(): String {
        return (super.getLifeRatio() <= 0.33 ? "runInjured" : "run");
    }

    public override function getSkinInfo(): Rows.SkinRow {
        var all = (cast (cast (Data.skin.all)) : Array<Rows.SkinRow>);
        var i: Int = 0;
        while (i < all.length) {
            var s = all[i++];
            if (s.item == "RichterROB") {
                return s;
            }
        }
        return null;
    }

    public override function initAnims(): Void {
        super.initAnims();
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/beheadedRichterROB_tracks.json"));
        var get2: SpriteLib = Assets.lib.get("atlas/beheadedRichterROB.atlas");
        var dpRoomMainHero: Int = Const.DP_ROOM_MAIN_HERO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, dpRoomMainHero, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beheadedRichterROB0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this.spr.get_anim().registerStateAnim("atkSpin", 16, null, () -> this.affects[62].length > 0);
        this.spr.get_anim().registerStateAnim("richterMode_tackle_end", 15, 0.6, function(): Bool {
            var ok=this.affects[3].length > 0 && this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("richterMode_tackle_end") : LibGroup).anim.length / 60.0 * 0.5;if(ok){var value=(this._level==null?null:this._level.map);    var arg0Cx: Int = this.cx;    var arg0Cy: Int = this.cy;    return !(arg0Cx >= 0 && arg0Cx < value.wid && arg0Cy >= 0 && arg0Cy < value.hei && value.collisions[arg0Cx + arg0Cy * value.wid] & 64 != 0);}return false;
        });
        this.spr.get_anim().registerStateAnim("richterMode_tackle_loop", 12, null, () -> this.affects[3].length > 0);
        this.spr.get_anim().registerStateAnim("jumpDown", 11, null, function(): Bool {
            var levelMap: LevelMap;
            var levelMap2: LevelMap;
            var arg0Cx: Int;
            var n: Int;
            var arg0Yr: Float;
            var groundYr: Float;
            var flag: Bool;
            var levelMap4: LevelMap;
            var n2: Int;
            var flag2: Bool;
            if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.collisionMode != CollisionMode.Pully) {
                flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                flag2 = !flag;
            } else {
                flag2 = false;
            }
            if (flag2 && this.dy >= 0.0) {
                return !this.cd.fastCheck.exists(734003200);
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("jumpUp", 10, null, function(): Bool {
            var levelMap: LevelMap;
            var levelMap5: LevelMap;
            var arg0Cx: Int;
            var n3: Int;
            var arg0Yr: Float;
            var levelMap6: LevelMap;
            var levelMap6: LevelMap;
            var groundYr: Float;
            var flag: Bool;
            var levelMap7: LevelMap;
            var n4: Int;
            var n5: Int;
            var n5: Int;
            if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.collisionMode != CollisionMode.Pully) {var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));return !ground;}return false;
        });
        this.spr.get_anim().registerStateAnim("climbIdleB", 9, null, function(): Bool {
            if(this.collisionMode==CollisionMode.Pully){var c=this.collisionMode==CollisionMode.Ladder||this.collisionMode==CollisionMode.WallGrab;return !c;}return false;
        });
        this.spr.get_anim().registerStateAnim("land", 7, null, () -> this.cd.fastCheck.exists(65011712));
        this.spr.get_anim().registerStateAnim("stun", 6, null, function(): Bool {
            var levelMap3: LevelMap;
            var arg0Cx: Int;
            var n6: Int;
            var arg0Yr: Float;
            var levelMap: LevelMap;
            var groundYr: Float;
            var flag3: Bool;
            var n7: Int;
            flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag3) {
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
            var levelMap3: LevelMap;
            var n6: LevelMap;
            var arg0Cx: Int;
            var n8: Int;
            var arg0Yr: Float;
            var levelMap: LevelMap;
            var groundYr: Float;
            var flag3: Bool;
            var n7: LevelMap;
            var n9: Int;
            var n10: Int;
            flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag4: Bool;
            if(flag3||this.cd.fastCheck.exists(1562378240)){var dx=this.dx;flag4=(dx<0.?-dx:dx)>=this.runSpd*0.1;}else flag4=false;
            if (flag4) {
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
                        var value2=Main.ME.options.invertPlayerMovements?-1:1;
                        var flag5:Bool;
                        var movementSticks: Array<Int> = controller2.getMovementSticks(null);
                        var rpButton = 11;
                        var rpButton2 = 13;
                        var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
                        var value3: Float;
                        if (controller2.isInputLocked()) {
                            value3 = 0.0;
                        } else if (controller2.parent.isHeld(rpButton)) {
                            value3 = -1.0 * value2;
                        } else if (controller2.parent.isHeld(rpButton2)) {
                            value3 = 1.0 * value2;
                        } else if (controller2.parent.gc == null) {
                            value3 = 0.0;
                        } else {
                            var rpSum: Float = 0.0;
                            for (rpStick in movementSticks) {
                                rpSum += controller2.parent.gc.stickValue(rpStick, leftDeadZone2);
                            }
                            value3 = rpSum * value2;
                        }
                        if (!(value3 < 0.0)) {
                            var controller3: tool.Controller.ControllerAccess = this.controller;
                            var n11: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
                            var rpButton3 = 11;
                            var rpButton4 = 13;
                            var leftDeadZone3: Null<Float> = controller3.leftDeadZone;
                            var value4: Float;
                            if (controller3.isInputLocked()) {
                                value4 = 0.0;
                            } else if (controller3.parent.isHeld(rpButton3)) {
                                value4 = -1.0 * n11;
                            } else if (controller3.parent.isHeld(rpButton4)) {
                                value4 = 1.0 * n11;
                            } else if (controller3.parent.gc == null) {
                                value4 = 0.0;
                            } else {
                                var rpSum2: Float = 0.0;
                                for (rpStick2 in movementSticks2) {
                                    rpSum2 += controller3.parent.gc.stickValue(rpStick2, leftDeadZone3);
                                }
                                value4 = rpSum2 * n11;
                            }
                            flag5 = value4 > 0.0;
                        } else {
                            flag5 = true;
                        }
                        if (!flag5) {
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
            var levelMap3: LevelMap;
            var levelMap8: LevelMap;
            var levelMap8: LevelMap;
            var arg0Cx: Int;
            var n6: Int;
            var arg0Yr: Float;
            var levelMap: LevelMap;
            var groundYr: Float;
            var flag3: Bool;
            var levelMap9: LevelMap;
            var levelMap9: LevelMap;
            var n7: Int;
            var n12: Int;
            var n12: Int;
            flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            return flag3 && (pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>).length > 0;
        });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("richterMode_tackle_loop", "crouch", "endDashCrouch", null, null, null);
        this.spr.get_anim().registerTransition("richterMode_tackle_loop", "idle", "endDashCrouch", null, null, null);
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
            var value5 = ["castA"];
            var list: Array<String> = ["idle", id];
            var value6: Null<Float> = 1.5;
            if (value6 == null) {
                value6 = 1.0;
            }
            for (item in value5) {
                for (item2 in list) {
                    anim2.registerTransition(item, item2, "castAIdle", value6, false, null);
                }
            }
            var anim3: AnimManager = this.spr.get_anim();
            var value7 = ["land"];
            var list2: Array<String> = ["idle", id];
            var value8: Null<Float> = 1.5;
            if (value8 == null) {
                value8 = 1.0;
            }
            for (item3 in value7) {
                for (item4 in list2) {
                    anim3.registerTransition(item3, item4, "rise", value8, false, null);
                }
            }
            var anim4: AnimManager = this.spr.get_anim();
            var value9 = ["crouch"];
            var list3: Array<String> = ["idle", id];
            var value10: Null<Float> = 1.5;
            if (value10 == null) {
                value10 = 1.0;
            }
            for (item5 in value9) {
                for (item6 in list3) {
                    anim4.registerTransition(item5, item6, "rise", value10, false, null);
                }
            }
            var anim5: AnimManager = this.spr.get_anim();
            var value11 = ["endClimb"];
            var list4: Array<String> = ["idle", id];
            var value12: Null<Float> = 1.25;
            if (value12 == null) {
                value12 = 1.0;
            }
            for (item7 in value11) {
                for (item8 in list4) {
                    anim5.registerTransition(item7, item8, "rise", value12, false, null);
                }
            }
            this.spr.get_anim().registerTransition("dash", id, "endDashRun", null, null, null);
            this.spr.get_anim().registerTransition(id, "jumpDown", "jumpTransition", null, null, null);
            this.spr.get_anim().registerTransition(id, "idle", "runIdle", 1.25, null, () -> this.runFrames >= 15.0);
            this.spr.get_anim().registerTransition("idle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("runIdle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("rollEnd", id, "rollRun", 0.75, null, null);
            var anim6: AnimManager = this.spr.get_anim();
            var value13 = ["blockDashShield"];
            var list5: Array<String> = ["idle", id];
            var value14: Null<Float> = cast 2;
            if (value14 == null) {
                value14 = 1.0;
            }
            for (item9 in value13) {
                for (flag5 in list5) {
                    anim6.registerTransition(item9, flag5, "blockEndDashShield", value14, false, null);
                }
            }
            var anim7: AnimManager = this.spr.get_anim();
            var value15 = ["atkPunchA"];
            var list6: Array<String> = ["idle", id];
            var value16: Null<Float> = cast 2;
            if (value16 == null) {
                value16 = 1.0;
            }
            for (item10 in value15) {
                for (item11 in list6) {
                    anim7.registerTransition(item10, item11, "fightIdle", value16, false, null);
                }
            }
            var anim8: AnimManager = this.spr.get_anim();
            var value17 = ["atkPunchB"];
            var list7: Array<String> = ["idle", id];
            var value18: Null<Float> = cast 2;
            if (value18 == null) {
                value18 = 1.0;
            }
            for (item12 in value17) {
                for (item13 in list7) {
                    anim8.registerTransition(item12, item13, "fightIdle", value18, false, null);
                }
            }
            var anim9: AnimManager = this.spr.get_anim();
            var value19 = ["atkPunchC"];
            var list8: Array<String> = ["idle", id];
            var value20: Null<Float> = cast 2;
            if (value20 == null) {
                value20 = 1.0;
            }
            for (item14 in value19) {
                for (item15 in list8) {
                    anim9.registerTransition(item14, item15, "fightIdle", value20, false, null);
                }
            }
            var anim10: AnimManager = this.spr.get_anim();
            var value21 = ["comboKickA"];
            var list9: Array<String> = ["idle", id];
            var value22: Null<Float> = cast 2;
            if (value22 == null) {
                value22 = 1.0;
            }
            for (item16 in value21) {
                for (item17 in list9) {
                    anim10.registerTransition(item16, item17, "fightIdle", value22, false, null);
                }
            }
            var anim11: AnimManager = this.spr.get_anim();
            var value23 = ["comboKickB"];
            var list10: Array<String> = ["idle", id];
            var value24: Null<Float> = cast 2;
            if (value24 == null) {
                value24 = 1.0;
            }
            for (item18 in value23) {
                for (item19 in list10) {
                    anim11.registerTransition(item18, item19, "fightIdle", value24, false, null);
                }
            }
            var anim12: AnimManager = this.spr.get_anim();
            var value25 = ["comboKickC"];
            var list11: Array<String> = ["idle", id];
            var value26: Null<Float> = cast 2;
            if (value26 == null) {
                value26 = 1.0;
            }
            for (item20 in value25) {
                for (item21 in list11) {
                    anim12.registerTransition(item20, item21, "fightIdle", value26, false, null);
                }
            }
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = null;
    }

    public override function onLevelChanged(oldLevel: pr.Level): Void {
        super.onLevelChanged(null);
        var flag: Null<Bool> = false;
        if (flag == null) {
            flag = true;
        }
        super.setInfection(0.0, flag);
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        var flag: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag && !this.cd.fastCheck.exists(734003200)) {
            this.frameWalkSpd *= 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var flag: Bool;
        if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
            if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                if (levelMap.collisions[cx2 + cy2 * levelMap.wid] & 8 != 0) {
                    if (levelMap.hasColl(cx2, cy2 + 1)) {
                        flag = cx2 >= 0 && cx2 < levelMap.wid && cy2 - 1 >= 0 && cy2 - 1 < levelMap.hei && levelMap.collisions[cx2 + (cy2 - 1) * levelMap.wid] & 512 != 0;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && this.dy >= 0.0 && this.yr < 0.5 && (this.ignoreGround == null || this.cy >= this.ignoreGround.untilY)) {
            this.cy--;
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            this.yr = levelMap2.getGroundYr(this.cx, this.cy);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var isRunning: Bool = super.isPlayingRunAnim();
        if (!isRunning) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(-1793064960);
        } else {
            if (!this.wasRunning) {
                this.cd._setS(-1793064960, 1.5, false);
            }
        }
        if (this.cd.fastCheck.exists(-1793064960) && !this.cd._hasSetS(1577058304, 0.06, false)) {
            var get5: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(-1793064960);
            var frames: Float = (get5 == null ? 0.0 : get5.frames);
            var timeLeft: Float = frames / this.cd.baseFps;
            this.createRichterOnionSkin(0.3, (timeLeft * 0.7 < 0.3 ? timeLeft * 0.7 : 0.3));
        }
        this.wasRunning = isRunning;
    }

    public function createRichterOnionSkin(alpha: Float = 0.3, sec: Float = 1.0): Void {
        var onionSkin: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, null, alpha, sec);
        onionSkin.blendMode = h2d.BlendMode.Alpha;
        onionSkin.ds = 0.0;
        var s: ColorMap = (cast this.spr.getShader(ColorMap) : ColorMap);
        if (s != null) {
            onionSkin.addAdditionnalShader(s);
        }
        onionSkin.addAdditionnalShader(new ColorBlend(0, 0.5));
    }

    public override function airControl(): Void {
    }

    public override function cliffGrab(): Void {
    }

    public override function canWallGrab(): Bool {
        return false;
    }

    public override function landStun(sec: Float, stun: Bool): Void {
        super.setAffectS(0, 0.016666666666666666);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(65011712, 1.0, false);
    }

    public override function canJumpThroughUp(): Bool {
        return false;
    }

    public override function onTouchWall(wDir: Int): Void {
        var flag: Bool;
        if (this.affects[3].length > 0) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n: Int = this.cx + wDir;
            var n2: Int = this.cy - 1;
            flag = !(levelMap.hasColl(n, n2));
        } else {
            flag = false;
        }
        if (flag && this.yr < 0.5) {
            this.cy--;
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            this.yr = levelMap2.getGroundYr(this.cx + wDir, this.cy);
        }
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.dx = 0.0;
    }

    public override function onPickupLoot(loot: en.Loot): Void {
        var activesManager: tool.hero.activeSkills.RichterActiveSkillsManager = (cast this.activeSkillsManager : tool.hero.activeSkills.RichterActiveSkillsManager);
        if (activesManager != null && Std.is(loot, en.loot.Heart)) {
            if (activesManager.hearts < tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS) {
                var heartValue: Int;
                heartValue = ((cast loot : en.loot.Heart).big ? 5 : 1);
                var n: Int;
                n = activesManager.hearts + heartValue;
                var maxHearts: Int;
                maxHearts = tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS;
                var n2: Int = (n < maxHearts ? n : maxHearts);
                activesManager.set_hearts(n2);
            }
            this.hudSetHearts(activesManager.hearts, tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS);
        }
    }

    public override function isExplorersInstinctActive(): Bool {
        var lvl: pr.Level = pr.Game.ME.subLevels[0];
        return super.isExplorersInstinctActive() && lvl.map.id != "RichterCastle";
    }

    public override function onDie(): Void {
        var userUserStats: UserStats;
        var lastAtkDataSource: en.Mob;
        var userUserStats2: UserStats;
        var userUserStats3: UserStats;
        var userUserStats4: UserStats;
        var userUserStats5: UserStats;
        this.onHeroDie();
        this.onDieDone = true;
        tool.log.LogUtils.logInformation("Hero died", cast { fileName: "src/en/hero/Richter.hx", lineNumber: 237, className: "en.hero.Richter", methodName: "onDie" });
        if (this.lastAtkData != null) {
            var atkData: tool.atk.AttackData = this.lastAtkData;
            if (atkData.source != null && Std.is(atkData.source, en.Mob)) {
                userUserStats = this._level.game.user.userStats;
                lastAtkDataSource = (cast this.lastAtkData.source : en.Mob);
                if (lastAtkDataSource._infos == null) {
                    lastAtkDataSource._infos = Data.mob.byId.get(lastAtkDataSource.type);
                }
                userUserStats.killedByMob(lastAtkDataSource._infos.id);
            } else {
                var atkData2: tool.atk.AttackData = this.lastAtkData;
                if (atkData2.source != null && Std.is(atkData2.source, en.LevelTrap)) {
                    if (this._level.isSecret) {
                        this._level.slm.fail();
                        userUserStats2 = this._level.game.user.userStats;
                        userUserStats2.deathByTrapCL++;
                    } else {
                        userUserStats3 = this._level.game.user.userStats;
                        userUserStats3.deathByTrap++;
                    }
                } else {
                    if (this.lastAtkData.dmgType == DamageType.Fall) {
                        userUserStats4 = this._level.game.user.userStats;
                        userUserStats4.deathByFatalFall++;
                    } else {
                        if (this._level.game.data.heroInfection >= super.getInfectionMax() && this.lastAtkData.dmgType == DamageType.Poison) {
                            userUserStats5 = this._level.game.user.userStats;
                            userUserStats5.deathByInfection++;
                        }
                    }
                }
            }
        }
        super.clearFocus();
        this.startDeathCine();
        HUD.ME.hide(null);
        this._level.game.killTwitchVotes(null);
        pr.ModEventManager.get_instance().heroDies();
        Audio.ME.playUIEvent(hxd.Res.load(super.get_infos().sounds.death).toSound(), null);
    }

    public override function startDeathCine(): Void {
        new RichterDeath(this, this.cd.fastCheck.exists(264241152));
    }

    public override function prepareSave(): Bool {
        return false;
    }

    public function hudSetHearts(value: Int, max: Int, animated: Bool = true): Void {
        HUD.ME.heartCounter.setCount(value, (value < max ? 16777215 : 16567808), animated);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.hero.Richter.__eclids;
    }
}
