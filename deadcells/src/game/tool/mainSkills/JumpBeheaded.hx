// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import libs.heaps.GamePad;
class JumpBeheaded extends tool.mainSkills.Jump {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.JumpBeheaded);

    public var jumpExtra: Int;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        this.jumpExtra = 0;
        super(hero, game, skillInfos);
    }

    public override function passiveFixedUpdate(): Void {
        var var19: Bool;
        var jumpKeyDown: Bool;
        var var167: Bool;
        super.passiveFixedUpdate();
        if (!this.hero.controlsLocked()) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var rtInputAction358: Int = 0;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                var parent2: tool.Controller = heroController.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction358]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction358]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction358])) {
                    var var64: Int = parent2.get_bindings().primary[rtInputAction358];
                    var var72: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var64 < 0 ? false : hxd.Key.isDown(var64));
                    if (!var72) {
                        var var76: Int = parent2.get_bindings().secondary[rtInputAction358];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var76 < 0) {
                            var19 = false;
                        } else {
                            var19 = hxd.Key.isDown(var76);
                        }
                    } else {
                        var19 = true;
                    }
                    if (!var19) {
                        var var88: Int = parent2.get_bindings().third[rtInputAction358];
                        jumpKeyDown = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var88 < 0 ? false : hxd.Key.isDown(var88));
                    } else {
                        jumpKeyDown = true;
                    }
                } else {
                    jumpKeyDown = true;
                }
            } else {
                jumpKeyDown = false;
            }
        } else {
            jumpKeyDown = false;
        }
        if (jumpKeyDown && this.jumpExtra > 0) {
            this.jumpExtra--;
            var hero2: en.Hero = this.hero;
            hero2.dy -= cast(this.skillInfos.props.buff, Float);
        }
        if (this.jumpExtra > 0) {
            var hero3: en.Hero = this.hero;
            if (hero3._level != null && (hero3._level == null ? null : hero3._level.map) != null) {
                var var115: LevelMap = (hero3._level == null ? null : hero3._level.map);
                var cx2: Int = hero3.cx;
                var var120: Int = hero3.cy + 1;
                if (!(var115.hasColl(cx2, var120) && hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0)) {
                    if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                        var var149: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        var var151: Int = hero3.cx;
                        var var152: Int = hero3.cy;
                        var167 = var151 >= 0 && var151 < var149.wid && var152 >= 0 && var152 < var149.hei && var149.collisions[var151 + var152 * var149.wid] & 512 != 0;
                    } else {
                        var167 = false;
                    }
                } else {
                    var167 = true;
                }
            } else {
                var167 = false;
            }
        } else {
            var167 = false;
        }
        if (var167) {
            this.jumpExtra = 0;
        }
    }

    public override function normalJump(): Void {
        super.normalJump();
        var wasClimbingLadder: Bool = this.hero.collisionMode == CollisionMode.Ladder;
        var wasClimbingWall: Bool = this.hero.collisionMode == CollisionMode.WallGrab;
        var hero2: en.Hero = this.hero;
        if (hero2.collisionMode == CollisionMode.Ladder || hero2.collisionMode == CollisionMode.WallGrab) {
            this.hero.stopClimbing();
        }
        this.jumpExtra = cast(this.skillInfos.props.count, Int);
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        this.hero.dy = -cast(this.skillInfos.props.power, Float);
        if (this.hero.affects[61].length > 0) {
            var var125: Float = (this : JumpBeheaded).hero.dy - cast((cast Data.item.byId.get("Wings") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.bonus, Float);
            (this : JumpBeheaded).hero.dy = var125;
        }
        if (this.hero.affects[62].length > 0) {
            var var147: Float = (this : JumpBeheaded).hero.dy - cast((cast Data.item.byId.get("CollectorSpin") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.speed2, Float);
            (this : JumpBeheaded).hero.dy = var147;
        }
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
            if (e.dy < 0.0 && e.isSnapping(this.hero)) {
                var hero3: en.Hero = this.hero;
                var dy2: Float = hero3.dy;
                var eDy: Float = e.dy;
                hero3.dy = dy2 + eDy;
            }
        }
        var consoleCmdId2: String = this.hero.getSkinInfo().consoleCmdId;
        if (consoleCmdId2 == "sklaus") {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/xmas_jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        } else {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        }
        if (wasClimbingLadder) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var var187: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController.getMovementSticks(true);
            var rpButton5: Int = 12;
            var rpButton6: Int = 10;
            var leftDeadZone4: Null<Float> = heroController.leftDeadZone;
            var var202: Float;
            if (heroController.isInputLocked()) {
                var202 = 0.0;
            } else {
                if (heroController.parent.isHeld(rpButton5)) {
                    var202 = -1.0 * var187;
                } else if (heroController.parent.isHeld(rpButton6)) {
                    var202 = 1.0 * var187;
                } else {
                    var202 = 0.0;
                }
            }
            if (var202 > 0.0) {
                this.hero.cd._setF(736100352, 0.25 * this.hero.cd.baseFps, false);
            }
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var var358: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController2.getMovementSticks(true);
            var rpButton7: Int = 12;
            var rpButton8: Int = 10;
            var leftDeadZone5: Null<Float> = heroController2.leftDeadZone;
            var var376: Float;
            if (heroController2.isInputLocked()) {
                var376 = 0.0;
            } else {
                if (heroController2.parent.isHeld(rpButton7)) {
                    var376 = -1.0 * var358;
                } else if (heroController2.parent.isHeld(rpButton8)) {
                    var376 = 1.0 * var358;
                } else {
                    var376 = 0.0;
                }
            }
            if (var376 < 0.0) {
                this.hero.dy = 0.5;
                this.hero.cd._setF(736100352, 0.35 * this.hero.cd.baseFps, false);
            }
            var heroController3: tool.Controller.ControllerAccess = this.hero.controller;
            var var549: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController3.getMovementSticks(null);
            var rpButton = 11;
            var rpButton2 = 13;
            var leftDeadZone2: Null<Float> = heroController3.leftDeadZone;
            var var566: Float;
            if (heroController3.isInputLocked()) {
                var566 = 0.0;
            } else if (heroController3.parent.isHeld(rpButton)) {
                var566 = -1.0 * var549;
            } else if (heroController3.parent.isHeld(rpButton2)) {
                var566 = 1.0 * var549;
            } else if (heroController3.parent.gc == null) {
                var566 = 0.0;
            } else {
                var rpSum: Float = 0.0;
                for (rpStick in movementSticks) {
                    rpSum += heroController3.parent.gc.stickValue(rpStick, leftDeadZone2);
                }
                var566 = rpSum * var549;
            }
            if (var566 < 0.0) {
                var hero4: en.Hero = this.hero;
                hero4.dx -= 0.3;
                this.hero.cd._setF(736100352, 0.4 * this.hero.cd.baseFps, false);
            }
            var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
            var var779: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = heroController4.getMovementSticks(null);
            var rpButton3 = 11;
            var rpButton4 = 13;
            var leftDeadZone3: Null<Float> = heroController4.leftDeadZone;
            var var796: Float;
            if (heroController4.isInputLocked()) {
                var796 = 0.0;
            } else if (heroController4.parent.isHeld(rpButton3)) {
                var796 = -1.0 * var779;
            } else if (heroController4.parent.isHeld(rpButton4)) {
                var796 = 1.0 * var779;
            } else if (heroController4.parent.gc == null) {
                var796 = 0.0;
            } else {
                var rpSum2: Float = 0.0;
                for (rpStick2 in movementSticks2) {
                    rpSum2 += heroController4.parent.gc.stickValue(rpStick2, leftDeadZone3);
                }
                var796 = rpSum2 * var779;
            }
            if (var796 > 0.0) {
                var hero5: en.Hero = this.hero;
                hero5.dx += 0.3;
                this.hero.cd._setF(736100352, 0.4 * this.hero.cd.baseFps, false);
            }
        }
        if (wasClimbingWall) {
            var heroCd5: tool.Cooldown = this.hero.cd;
            var get6: tool.Cooldown.CdInst = heroCd5.fastCheck.get(1256194048 | (-this.hero.dir & 2097151));
            if (get6 != null) {
                heroCd5.cdList.remove(get6);
                get6.frames = 0.0;
                heroCd5.fastCheck.remove(get6.k);
            }
            var heroCd6: tool.Cooldown = this.hero.cd;
            var var1040: Int = 1256194048 | (this.hero.dir & 2097151);
            heroCd6._setF(var1040, 0.7 * this.hero.cd.baseFps, false);
            this.hero.bump(-this.hero.dir * 0.6, -0.2 * this.hero.cd._getRatio(1258291200), null);
            var hero6: en.Hero = (this : JumpBeheaded).hero;
            var var1086: Int = ((this : JumpBeheaded).hero.dir * -1 >= 0 ? 1 : -1);
            if (hero6.onDirChange != null && hero6.dir != var1086) {
                hero6.onDirChange(var1086);
            }
            hero6.dir = var1086;
            this.hero.cd._setF(1260388352, 0.3 * this.hero.cd.baseFps, false);
        }
    }

    public override function getCLID(): Int {
        return tool.mainSkills.JumpBeheaded.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var jumpExtra2: Int = this.jumpExtra;
        if (jumpExtra2 >= 0 && jumpExtra2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = jumpExtra2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), jumpExtra2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpExtra");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mainSkills.JumpBeheaded.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.jumpExtra = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
                var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.jumpExtra = var8;
    }
}
