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

    public var wasRunning: Bool;

    public function new(game: pr.Game) {
        this.wasRunning = false;
        super(game, "Richter");
        this.cells = 0;
        this.curseCounter = 0;
        this.weaponsManager = new tool.hero.weap.RichterWeaponsManager(this);
        this.mainSkillsManager = new tool.hero.mainSkills.RichterMainSkillsManager(this, game);
        this.activeSkillsManager = new tool.hero.activeSkills.RichterActiveSkillsManager(this);
        this.gravityFrict = 0.95;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.hero.Richter);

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

    public override function getSkinInfo(): { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } {
        var all = (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>);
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
        var var9: Int = Const.DP_ROOM_MAIN_HERO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, var9, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beheadedRichterROB0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this.spr.get_anim().registerStateAnim("atkSpin", 16, null, () -> this.affects[62].length > 0);
        this.spr.get_anim().registerStateAnim("richterMode_tackle_end", 15, 0.6, function(): Bool {
            var ok=this.affects[3].length > 0 && this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("richterMode_tackle_end") : LibGroup).anim.length / 60.0 * 0.5;if(ok){var var16=(this._level==null?null:this._level.map);    var arg0Cx: Int = this.cx;    var arg0Cy: Int = this.cy;    return !(arg0Cx >= 0 && arg0Cx < var16.wid && arg0Cy >= 0 && arg0Cy < var16.hei && var16.collisions[arg0Cx + arg0Cy * var16.wid] & 64 != 0);}return false;
        });
        this.spr.get_anim().registerStateAnim("richterMode_tackle_loop", 12, null, () -> this.affects[3].length > 0);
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
            var var352_src = ["castA"];
            var var40: Array<String> = ["idle", id];
            var var347: Null<Float> = 1.5;
            if (var347 == null) {
                var347 = 1.0;
            }
            for (var352 in var352_src) {
                for (var357 in var40) {
                    anim2.registerTransition(var352, var357, "castAIdle", var347, false, null);
                }
            }
            var anim3: AnimManager = this.spr.get_anim();
            var var385_src = ["land"];
            var var377: Array<String> = ["idle", id];
            var var379: Null<Float> = 1.5;
            if (var379 == null) {
                var379 = 1.0;
            }
            for (var385 in var385_src) {
                for (var391 in var377) {
                    anim3.registerTransition(var385, var391, "rise", var379, false, null);
                }
            }
            var anim4: AnimManager = this.spr.get_anim();
            var var420_src = ["crouch"];
            var var412: Array<String> = ["idle", id];
            var var414: Null<Float> = 1.5;
            if (var414 == null) {
                var414 = 1.0;
            }
            for (var420 in var420_src) {
                for (var426 in var412) {
                    anim4.registerTransition(var420, var426, "rise", var414, false, null);
                }
            }
            var anim5: AnimManager = this.spr.get_anim();
            var var455_src = ["endClimb"];
            var var447: Array<String> = ["idle", id];
            var var449: Null<Float> = 1.25;
            if (var449 == null) {
                var449 = 1.0;
            }
            for (var455 in var455_src) {
                for (var461 in var447) {
                    anim5.registerTransition(var455, var461, "rise", var449, false, null);
                }
            }
            this.spr.get_anim().registerTransition("dash", id, "endDashRun", null, null, null);
            this.spr.get_anim().registerTransition(id, "jumpDown", "jumpTransition", null, null, null);
            this.spr.get_anim().registerTransition(id, "idle", "runIdle", 1.25, null, () -> this.runFrames >= 15.0);
            this.spr.get_anim().registerTransition("idle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("runIdle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("rollEnd", id, "rollRun", 0.75, null, null);
            var anim6: AnimManager = this.spr.get_anim();
            var var534_src = ["blockDashShield"];
            var var525: Array<String> = ["idle", id];
            var var528: Null<Float> = cast 2;
            if (var528 == null) {
                var528 = 1.0;
            }
            for (var534 in var534_src) {
                for (var540 in var525) {
                    anim6.registerTransition(var534, var540, "blockEndDashShield", var528, false, null);
                }
            }
            var anim7: AnimManager = this.spr.get_anim();
            var var570_src = ["atkPunchA"];
            var var561: Array<String> = ["idle", id];
            var var564: Null<Float> = cast 2;
            if (var564 == null) {
                var564 = 1.0;
            }
            for (var570 in var570_src) {
                for (var576 in var561) {
                    anim7.registerTransition(var570, var576, "fightIdle", var564, false, null);
                }
            }
            var anim8: AnimManager = this.spr.get_anim();
            var var606_src = ["atkPunchB"];
            var var597: Array<String> = ["idle", id];
            var var600: Null<Float> = cast 2;
            if (var600 == null) {
                var600 = 1.0;
            }
            for (var606 in var606_src) {
                for (var612 in var597) {
                    anim8.registerTransition(var606, var612, "fightIdle", var600, false, null);
                }
            }
            var anim9: AnimManager = this.spr.get_anim();
            var var642_src = ["atkPunchC"];
            var var633: Array<String> = ["idle", id];
            var var636: Null<Float> = cast 2;
            if (var636 == null) {
                var636 = 1.0;
            }
            for (var642 in var642_src) {
                for (var648 in var633) {
                    anim9.registerTransition(var642, var648, "fightIdle", var636, false, null);
                }
            }
            var anim10: AnimManager = this.spr.get_anim();
            var var678_src = ["comboKickA"];
            var var669: Array<String> = ["idle", id];
            var var672: Null<Float> = cast 2;
            if (var672 == null) {
                var672 = 1.0;
            }
            for (var678 in var678_src) {
                for (var684 in var669) {
                    anim10.registerTransition(var678, var684, "fightIdle", var672, false, null);
                }
            }
            var anim11: AnimManager = this.spr.get_anim();
            var var714_src = ["comboKickB"];
            var var705: Array<String> = ["idle", id];
            var var708: Null<Float> = cast 2;
            if (var708 == null) {
                var708 = 1.0;
            }
            for (var714 in var714_src) {
                for (var720 in var705) {
                    anim11.registerTransition(var714, var720, "fightIdle", var708, false, null);
                }
            }
            var anim12: AnimManager = this.spr.get_anim();
            var var750_src = ["comboKickC"];
            var var741: Array<String> = ["idle", id];
            var var744: Null<Float> = cast 2;
            if (var744 == null) {
                var744 = 1.0;
            }
            for (var750 in var750_src) {
                for (var756 in var741) {
                    anim12.registerTransition(var750, var756, "fightIdle", var744, false, null);
                }
            }
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = null;
    }

    public override function onLevelChanged(oldLevel: pr.Level): Void {
        super.onLevelChanged(null);
        var var5: Null<Bool> = false;
        if (var5 == null) {
            var5 = true;
        }
        super.setInfection(0.0, var5);
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        var var19: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var19 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var52: LevelMap = (this._level == null ? null : this._level.map);
                        var var54: Int = this.cx;
                        var var55: Int = this.cy;
                        var19 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var52b: LevelMap = (this._level == null ? null : this._level.map);
                    var var54b: Int = this.cx;
                    var var55b: Int = this.cy;
                    var19 = var54b >= 0 && var54b < var52b.wid && var55b >= 0 && var55b < var52b.hei && var52b.collisions[var54b + var55b * var52b.wid] & 512 != 0;
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (!var19 && !this.cd.fastCheck.exists(734003200)) {
            this.frameWalkSpd *= 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var var14: Bool;
        if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
            if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
                if (var2.collisions[cx2 + cy2 * var2.wid] & 8 != 0) {
                    if (var2.hasColl(cx2, cy2 + 1)) {
                        var14 = cx2 >= 0 && cx2 < var2.wid && cy2 - 1 >= 0 && cy2 - 1 < var2.hei && var2.collisions[cx2 + (cy2 - 1) * var2.wid] & 512 != 0;
                    } else {
                        var14 = true;
                    }
                } else {
                    var14 = false;
                }
            } else {
                var14 = false;
            }
        } else {
            var14 = false;
        }
        if (var14 && this.dy >= 0.0 && this.yr < 0.5 && (this.ignoreGround == null || this.cy >= this.ignoreGround.untilY)) {
            this.cy--;
            var var8: LevelMap = (this._level == null ? null : this._level.map);
            this.yr = var8.getGroundYr(this.cx, this.cy);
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
            var get5: tool.Cooldown.CdInst = this.cd.fastCheck.get(-1793064960);
            var var85: Float = (get5 == null ? 0.0 : get5.frames);
            var timeLeft: Float = var85 / this.cd.baseFps;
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
        var var40: Bool;
        if (this.affects[3].length > 0) {
            var var8: LevelMap = (this._level == null ? null : this._level.map);
            var var25: Int = this.cx + wDir;
            var var27: Int = this.cy - 1;
            var40 = !(var8.hasColl(var25, var27));
        } else {
            var40 = false;
        }
        if (var40 && this.yr < 0.5) {
            this.cy--;
            var var44: LevelMap = (this._level == null ? null : this._level.map);
            this.yr = var44.getGroundYr(this.cx + wDir, this.cy);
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
                var var16: Int;
                var16 = activesManager.hearts + heartValue;
                var var11: Int;
                var11 = tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS;
                var var12: Int = (var16 < var11 ? var16 : var11);
                activesManager.set_hearts(var12);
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

    public override function getCLID(): Int {
        return en.hero.Richter.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.wasRunning = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
