// This file has been completely decompiled.
package tool.mainSkills;

import achievements.EAchievement;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib.LibGroup;

class DiveAttack extends tool.Cooldown.HeroMainSkill {
    public static var DEFAULT_HEIGHT_IGNORED: Int = 2;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.DiveAttack);

    public var heightIgnored: Int;
    public var sfxEnabled: Bool;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        this.sfxEnabled = true;
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.heroSignals.touchSignal.add(this.onOwnerTouch, null, null, null);
        this.hero.heroSignals.landSignal.add(this.onOwnerLand, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.touchSignal.remove(this.onOwnerTouch);
        this.hero.heroSignals.landSignal.remove(this.onOwnerLand);
    }

    public override function activeFixedUpdate(): Void {
        this.hero._level.fx.fastFall(this.hero);
        this.hero.drawTrail(this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey")
            ? cast(this.skillInfos.props.color2, Int)
            : cast(this.skillInfos.props.color, Int), null, null);
    }

    public override function isUsingInputs(): Bool {
        if (!this.isEnabled()) {
            return false;
        }
        var optionsDiveAttackBind: Int = Main.ME.options.diveAttackBind;
        switch (optionsDiveAttackBind) {
            case 0:
                var heroController: tool.Controller.ControllerAccess = this.hero.controller;
                var var112: Bool = heroController.isPressed(0);
                var var267: Bool;
                if (var112) {
                    var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
                    var var121: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController2.getMovementSticks(true);
                    var ctlBackvar137 = 12;
                    var ctlForwardvar137 = 10;
                    var leftDeadZone2: Null<Float> = heroController2.leftDeadZone;
                    var var137: Float;
                    if (heroController2.isInputLocked()) {
                        var137 = 0.0;
                    } else if (heroController2.parent.isHeld(ctlBackvar137)) {
                        var137 = -1.0 * var121;
                    } else if (heroController2.parent.isHeld(ctlForwardvar137)) {
                        var137 = 1.0 * var121;
                    } else {
                        var137 = 0.0;
                    }
                    var267 = var137 < 0.0;
                } else {
                    var267 = false;
                }
                if (var267) {
                    return true;
                }
            case 1:
                if (!this.hero.cd.fastCheck.exists(729808896)) {
                    var heroController3: tool.Controller.ControllerAccess = this.hero.controller;
                    var var278: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController3.getMovementSticks(true);
                    var ctlBackvar296 = 12;
                    var ctlForwardvar296 = 10;
                    var leftDeadZone3: Null<Float> = heroController3.leftDeadZone;
                    var var296: Float;
                    if (heroController3.isInputLocked()) {
                        var296 = 0.0;
                    } else if (heroController3.parent.isHeld(ctlBackvar296)) {
                        var296 = -1.0 * var278;
                    } else if (heroController3.parent.isHeld(ctlForwardvar296)) {
                        var296 = 1.0 * var278;
                    } else {
                        var296 = 0.0;
                    }
                    if (var296 < 0.0) {
                        if (!this.hero.cd.fastCheck.exists(731906048)) {
                            this.hero.cd._setF(731906048, (0.1 + 0.1) * this.hero.cd.baseFps, false);
                        } else {
                            var get3: tool.Cooldown.CdInst = this.hero.cd.fastCheck.get(731906048);
                            var var474: Float = (get3 == null ? 0.0 : get3.frames);
                            if (var474 / this.hero.cd.baseFps <= 0.1) {
                                this.hero.cd._setF(729808896, 0.2 * this.hero.cd.baseFps, false);
                                return true;
                            }
                        }
                    } else {
                        if (this.hero.cd.fastCheck.exists(731906048)) {
                            var heroCd3: tool.Cooldown = this.hero.cd;
                            heroCd3._unsetK(731906048);
                        }
                    }
                }
            case 2:
                var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
                var var609: Bool = heroController4.isPressed(12);
                if (var609) {
                    if (this.hero.cd.fastCheck.exists(725614592)) {
                        return true;
                    }
                    this.hero.cd._setF(725614592, 0.25 * this.hero.cd.baseFps, false);
                }
            case 3:
                var heroController5: tool.Controller.ControllerAccess = this.hero.controller;
                var var731: Bool = heroController5.isPressed(36);
                if (var731) {
                    return true;
                }
            default:
                return false;
        }
        return false;
    }

    public override function canUse(): Bool {
        var var86: Bool;
        if (super.canUse() && !this.hero.controlsLocked() && !this.hero.moveBlocked()) {
            var hero3: en.Hero = this.hero;
            if (hero3.collisionMode != CollisionMode.Ladder && hero3.collisionMode != CollisionMode.WallGrab) {
                var hero2: en.Hero;
                hero2 = this.hero;
                var var23: Bool;
                if (hero2._level != null) {
                    var var8: LevelMap;
                    if (hero2._level == null) {
                        var8 = null;
                    } else {
                        var8 = hero2._level.map;
                    }
                    if (var8 != null) {
                        var var42: LevelMap;
                        if (hero2._level == null) {
                            var42 = null;
                        } else {
                            var42 = hero2._level.map;
                        }
                        var cx2: Int;
                        cx2 = hero2.cx;
                        var var44: Int;
                        var44 = hero2.cy + 1;
                        var var68: LevelMap;
                        var var70: Int;
                        var var71: Int;
                        if ((cx2 >= 0 && cx2 < var42.wid && var44 >= 0 && var44 < var42.hei ? var42.collisions[cx2 + var44 * var42.wid] & 1 != 0 : true) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                            var23 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var68 = null;
                                } else {
                                    var68 = hero2._level.map;
                                }
                                var70 = hero2.cx;
                                var71 = hero2.cy;
                                var23 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        var23 = false;
                    }
                } else {
                    var23 = false;
                }
                var86 = !var23;
            } else {
                var86 = true;
            }
        } else {
            var86 = false;
        }
        if (var86) {
            if (!(this.hero.distToGroundCase() >= 1.5)) {
                if (this.hero.affects[61].length <= 0 && !this.cd.fastCheck.exists(725614592)) {
                    return this.hero.ignoreGround != null && this.hero.ignoreGround.untilY > this.hero.cy + 1;
                }
            }
            return true;
        }
        return false;
    }

    public override function onStart(): Void {
        super.onStart();
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(729808896, 0.2 * this.hero.cd.baseFps, false);
        this.hero.setAffectS(11, 99999.0);
        var hero3: en.Hero = this.hero;
        if (hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab) {
            this.hero.stopClimbing();
        }
        this.hero.removeAllAffects(61);
        var hero4: en.Hero = this.hero;
        hero4.dy *= 0.3;
        this.hero.dx = this.hero.bdx = this.hero.bdy = 0.0;
        this.hero.removeAllAffects(45);
        this.hero.bump(0.0, 1.0, null);
        this.hero.disableRepellingForS(2.0, null);
        if (this.sfxEnabled) {
            var rtMotion854Target = this.hero._level.lAudio;
            var rtMotion854Loader = hxd.Res.get_loader();
            rtMotion854Target.playEvent(rtMotion854Loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound), 0.5, null, null);
            var rtMotion1009Target = this.hero._level.lAudio;
            var rtMotion1009Loader = hxd.Res.get_loader();
            var e: Event = rtMotion1009Target.playEvent(rtMotion1009Loader.loadCache("sfx/hero/stomp_air.wav", hxd.res.Sound), null, null, null);
            e.holdWhile(this.isDiving, false, 0.2, null);
        }
        for (i in 0...this.heightIgnored + 1) {
            var map2: LevelMap;
            map2 = this.hero._level.map;
            var heroCx: Int;
            heroCx = this.hero.cx;
            var var102: Int;
            var102 = this.hero.cy + i;
            if (heroCx >= 0 && heroCx < map2.wid && var102 >= 0 && var102 < map2.hei) {
                if (map2.collisions[heroCx + var102 * map2.wid] & 16 != 0) {
                    this.hero.ignoreGround = { cx: this.hero.cx, untilY: this.hero.cy + i };
                    break;
                }
            }
        }
        for (i in 0...this.heightIgnored + 1) {
            var map3: LevelMap;
            map3 = this.hero._level.map;
            var heroCx2: Int;
            heroCx2 = this.hero.cx;
            var var131: Int;
            var131 = this.hero.cy + i;
            var var50: Bool;
            if (heroCx2 >= 0 && heroCx2 < map3.wid && var131 >= 0 && var131 < map3.hei) {
                if (map3.collisions[heroCx2 + var131 * map3.wid] & 8 != 0) {
                    if (map3.hasColl(heroCx2, var131 + 1)) {
                        var50 = ({ var probeY: Int = var131 - 1; heroCx2 >= 0 && heroCx2 < map3.wid && probeY >= 0 && probeY < map3.hei && map3.collisions[heroCx2 + probeY * map3.wid] & 512 != 0; });
                    } else {
                        var50 = true;
                    }
                } else {
                    var50 = false;
                }
            } else {
                var50 = false;
            }
            if (var50) {
                this.hero.ignoreGround = { cx: this.hero.cx, untilY: this.hero.cy + i };
                break;
            }
        }
    }

    public function onOwnerLand(height: Float): Void {
        if (!super.isActive()) {
            return;
        }
        this.hero.removeAllAffects(11);
        this.hero.setAffectS(63, 99999.0);
        this.hero.enableRepelling();
        var high: Bool = height >= 1.0;
        var hasMeta: Bool = this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey");
        var var152: Float;
        if (hasMeta) {
            var var19: Null<Float>;
            if (high) {
                var19 = this.skillInfos.props.radius2;
            } else {
                var19 = this.skillInfos.props.radius;
            }
            var152 = cast(var19, Float) * 2.0;
        } else {
            if (high) {
                var152 = cast(this.skillInfos.props.radius2, Float);
            } else {
                var152 = cast(this.skillInfos.props.radius, Float);
            }
        }
        var r: Int = Std.int(var152);
        if (high) {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/stomp_char2.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        } else {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/stomp_char1.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        }
        var color:Null<Int> = hasMeta ? (high ? this.skillInfos.props.color3 : this.skillInfos.props.color2) : this.skillInfos.props.color;
        if (this.hero.inventory.hasEquipedAffix("DiveAttackFire")) {
            color = 16754176;
        }
        if (high) {
            var var185: Null<Float> = 0.15;
            var var187: Null<Float> = 0.1;
            if (var187 == null) {
                var187 = 0.1;
            }
            if (var185 == null) {
                var185 = 0.35;
            }
            this.hero._level.fx.customMask(cast(color, Int), cast(var185, Float), 0.04, cast(var187, Float), cast(var187, Float) * 1.5, null);
        }
        if (!this.hero._level.map.hasMarker("ReflectWater", this.hero.cx, this.hero.cy)) {
            var hero7: en.Hero = this.hero;
            var hero3: en.Hero = this.hero;
            this.hero._level.fx.landHeavy((hero7.cx + hero7.xr) * 24.0, (hero3.cy + hero3.yr) * 24.0, null, null);
        }
        var hero8: en.Hero = this.hero;
        var hero9: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (hero8.cx + hero8.xr) * 24.0, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, cast(color, Int), 24 * r, 1.5, 1.5, null);
        this.hero._level.viewport.shakeS(0.5, 1.0, 0.3);
        for (ox in -r...(r + 1)) {
            var var52:Bool;
            if (this.hero.sightCheckCase(this.hero.cx + ox, this.hero.cy, (null:Null<Int>))) {
                var hero11: en.Hero = this.hero;
                var map2: LevelMap = hero11._level.map;
                var hero12: en.Hero = this.hero;
                var var256: Int = hero12.cx + ox;
                var hero13: en.Hero = this.hero;
                var var259: Int = hero13.cy + 1;
                if (var256 >= 0 && var256 < map2.wid && var259 >= 0 && var259 < map2.hei) {
                    var52 = map2.collisions[var256 + var259 * map2.wid] & 1 != 0;
                } else {
                    var52 = true;
                }
            } else {
                var52 = false;
            }
            if (var52) {
                if (this.hero._level.map.hasMarker("ReflectWater", this.hero.cx, this.hero.cy)) {
                    if (ox != 0) {
                        var hero17: en.Hero = this.hero;
                        var heroDelayer: Delayer = hero17.delayer;
                        heroDelayer.addS(null, () -> {
                            var hero2: en.Hero = this.hero;
                            this.hero._level.fx.waterHeavyHit((hero2.cx + hero2.xr) * 24.0 + ox * 24, this.hero.lastWaterY);
                            return;
                        }, (ox < 0 ? -ox : ox) * 0.1);
                    }
                } else {
                    var hero18: en.Hero = this.hero;
                    var hero19: en.Hero = this.hero;
                    this.hero._level.fx.diveAttack((hero18.cx + hero18.xr) * 24.0 + ox * 24, (hero19.cy + hero19.yr) * 24.0, cast(color, Int), (high ? 1.0 : 0.7) * ((ox < 0 ? -ox : ox) == r ? 0.4 : 0.7));
                }
            }
        }
        var dmg:Null<Float> = hasMeta ? ((high ? cast(this.skillInfos.props.power2, Float) + cast(this.skillInfos.props.buff2, Float) : cast(this.skillInfos.props.power, Float) + cast(this.skillInfos.props.buff, Float)) : Float) : (high ? this.skillInfos.props.power2 : this.skillInfos.props.power);
        if (height >= cast(this.skillInfos.props.threshold, Float)) {
            var var336: Float = cast(dmg, Float);
            dmg = var336 * cast(this.skillInfos.props.pct, Float);
        }
        var stomperDmgMult: Float;
        if (this.hero.inventory.hasItem("ASP_Stomper")) {
            var propsPrct: Dynamic = (cast Data.item.byId.get("ASP_Stomper") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct;
            var var2D: libs.Rand = null;
            var var3D: Bool = false;
            if (propsPrct == null) {
                stomperDmgMult = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct);
                switch (typeof2D) {
                    case TInt, TFloat:
                        stomperDmgMult = cast(propsPrct, Float);
                    case TBool:
                        stomperDmgMult = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var var15D: Array<Float>;
                        var15D = propsPrct;
                        if (var15D.length == 1) {
                            if (var3D || Cdb.NO_RANDOM) {
                                stomperDmgMult = var15D[0];
                            } else {
                                var var41D: Float = var15D[0];
                                var var19D: Float;
                                if (var2D == null) {
                                    var19D = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var51D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                    var2D.seed = var51D;
                                    var19D = 0.9 + ((Std.int(var51D) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var63D: Float = var41D * var19D;
                                stomperDmgMult = (Type.typeof(var15D[0]) == Type.ValueType.TInt ? Std.int((var63D > 0.0 ? var63D + 0.5 : (var63D < 0.0 ? var63D - 0.5 : 0.0))) : var63D);
                            }
                        } else {
                            if (var3D) {
                                stomperDmgMult = (var15D[0] + var15D[1]) * 0.5;
                            } else {
                                if (var2D == null) {
                                    var var94D: Float = var15D[0];
                                    var var100D: Float = var15D[1];
                                    stomperDmgMult = var94D + Math.random() * (var100D - var94D);
                                } else {
                                    var var110D: Float = var15D[0];
                                    var var118D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                    var2D.seed = var118D;
                                    stomperDmgMult = var110D + ((Std.int(var118D) & 1073741823) : Int) % 10007 / 10007.0 * (var15D[1] - var110D);
                                }
                            }
                        }
                    case TClass(String):
                        stomperDmgMult = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                    default:
                        stomperDmgMult = 0.0;
                }
            }
        } else {
            stomperDmgMult = 1.0;
        }
        var var471: Float = cast(dmg, Float);
        dmg = var471 * stomperDmgMult;
        var a: tool.atk.AttackData;
        for (element in this.hero._level.listCurrentQuadElements) {
            if (element.cx > this.hero.cx - 2 && element.cx < this.hero.cx + 2 && (element.cy == this.hero.cy + 1 || element.cy == this.hero.cy)) {
                var var536: Bool;
                if (element.isBreakableByHero()) {
                    var hero21: Entity = this.hero;
                    var tr0_rtFlag0:Bool = false;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = hero21;
                    var tr0_var13: Bool;
                    if (Std.is(element, en.inter.Door) || Std.is(element, en.active.EtheralDoorSocle)) {
                        var tr0_var9: level.LevelMap;
                        if (hero21._level == null) {
                            tr0_var9 = null;
                        } else {
                            tr0_var9 = hero21._level.map;
                        }
                        var tr0_eCx: Int = element.cx;
                        var tr0_eCy: Int = element.cy;
                        tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        tr0_var13 = false;
                    }
                    if (tr0_var13) {
                        var536 = hero21.sightCheckCase(element.cx - 1, element.cy, (null : Null<Int>)) || hero21.sightCheckCase(element.cx + 1, element.cy, (null : Null<Int>));
                    } else {
                        var tr0_var95: Int = Std.int((hero21.cx + hero21.xr) * 24.0 / 24.0);
                        var tr0_var106: Int = Std.int(((hero21.cy + hero21.yr) * 24.0 - hero21.hei * 0.5) / 24.0);
                        var tr0_var115: Int = Std.int((element.cx + element.xr) * 24.0 / 24.0);
                        var tr0_var126: Int = Std.int(((element.cy + element.yr) * 24.0 - element.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = tr0_var95;
                            var tr0_var29: Int = tr0_var106;
                            var tr0_var30: Int = tr0_var115;
                            var tr0_var31: Int = tr0_var126;
                            var tr0_var129: level.LevelMap;
                            if ((hero21 : Entity)._level == null) {
                                tr0_var129 = null;
                            } else {
                                tr0_var129 = (hero21 : Entity)._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var16: level.LevelMap;
                                    if ((hero21 : Entity)._level == null) {
                                        tr0_var16 = null;
                                    } else {
                                        tr0_var16 = (hero21 : Entity)._level.map;
                                    }
                                    if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                        if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                            if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                var tr0_rtIndex = tr0_var106 - 1;
                                                tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                            } else {
                                                tr0_var37 = true;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = true;
                            }
                            var tr0_var40: Bool;
                            if (!tr0_var37) {
                                var tr0_var215: level.LevelMap;
                                if ((hero21 : Entity)._level == null) {
                                    tr0_var215 = null;
                                } else {
                                    tr0_var215 = (hero21 : Entity)._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                    if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                var tr0_var231: level.LevelMap;
                                if ((hero21 : Entity)._level == null) {
                                    tr0_var231 = null;
                                } else {
                                    tr0_var231 = (hero21 : Entity)._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var35: level.LevelMap;
                                        if ((hero21 : Entity)._level == null) {
                                            tr0_var35 = null;
                                        } else {
                                            tr0_var35 = (hero21 : Entity)._level.map;
                                        }
                                        if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                            if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                    var tr0_rtIndex = tr0_var126 - 1;
                                                    tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                } else {
                                                    tr0_var44 = true;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = true;
                                }
                                var tr0_var45: Bool;
                                if (!tr0_var44) {
                                    var tr0_var322: level.LevelMap;
                                    if ((hero21 : Entity)._level == null) {
                                        tr0_var322 = null;
                                    } else {
                                        tr0_var322 = (hero21 : Entity)._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                    if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                        if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                    }
                                } else {
                                    tr0_var45 = true;
                                }
                                tr0_var341 = !tr0_var45;
                            } else {
                                tr0_var341 = true;
                            }
                            if (tr0_var341) {
                                var536 = false;
                            } else {
                                var tr0_var344: Int = tr0_var126 - tr0_var106;
                                var tr0_var345: Int = tr0_var115 - tr0_var95;
                                var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                if (tr0_var350) {
                                    tr0_var127 = tr0_var106;
                                    tr0_var29 = tr0_var95;
                                    tr0_var30 = tr0_var126;
                                    tr0_var31 = tr0_var115;
                                }
                                if (tr0_var30 < tr0_var127) {
                                    var tr0_var351: Int = tr0_var127;
                                    tr0_var127 = tr0_var30;
                                    tr0_var30 = tr0_var351;
                                    var tr0_var352: Int = tr0_var29;
                                    tr0_var29 = tr0_var31;
                                    tr0_var31 = tr0_var352;
                                }
                                var tr0_var353: Int = tr0_var30 - tr0_var127;
                                var tr0_var354: Int;
                                var tr0_var354: Int = tr0_var31 - tr0_var29;
                                var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                var tr0_var356: Int = Math.floor(tr0_var356T);
                                var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                        var tr0_var364: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var364 = null;
                                        } else {
                                            tr0_var364 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var397: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var397 = null;
                                                } else {
                                                    tr0_var397 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                    if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                        if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                            var tr0_rtIndex = tr0_var362 - 1;
                                                            tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var58 = true;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = true;
                                        }
                                        var tr0_var60: Bool;
                                        if (!tr0_var58) {
                                            var tr0_var451: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var451 = null;
                                            } else {
                                                tr0_var451 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                            if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                tr0_var60 = false;
                                            } else {
                                                var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                                if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                            }
                                        } else {
                                            tr0_var60 = true;
                                        }
                                        if (!tr0_var60) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var471: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var471;
                                        if (tr0_var471 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                } else {
                                    for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                        var tr0_var480: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var480 = null;
                                        } else {
                                            tr0_var480 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var516: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var516 = null;
                                                } else {
                                                    tr0_var516 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                    if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                        if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                            var tr0_rtIndex = tr0_var49 - 1;
                                                            tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var571 = true;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = true;
                                        }
                                        var tr0_var581: Bool;
                                        if (!tr0_var571) {
                                            var tr0_var573: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var573 = null;
                                            } else {
                                                tr0_var573 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                            if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                tr0_var581 = false;
                                            } else {
                                                var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                                if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                            }
                                        } else {
                                            tr0_var581 = true;
                                        }
                                        if (!tr0_var581) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var594: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var594;
                                        if (tr0_var594 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                }
                                var536 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var106;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? hero21.isPositionEmptyWithoutOneWay : hero21.isPositionEmpty);
                            if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                var536 = false;
                            } else {
                                var tr0_var605: Int = tr0_var126 - tr0_var106;
                                var tr0_var606: Int = tr0_var115 - tr0_var95;
                                var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                if (tr0_var611) {
                                    tr0_var598 = tr0_var106;
                                    tr0_var599 = tr0_var95;
                                    tr0_var600 = tr0_var126;
                                    tr0_var601 = tr0_var115;
                                }
                                if (tr0_var600 < tr0_var598) {
                                    var tr0_var612: Int = tr0_var598;
                                    tr0_var598 = tr0_var600;
                                    tr0_var600 = tr0_var612;
                                    var tr0_var613: Int = tr0_var599;
                                    tr0_var599 = tr0_var601;
                                    tr0_var601 = tr0_var613;
                                }
                                var tr0_var614: Int = tr0_var600 - tr0_var598;
                                var tr0_var615: Int;
                                var tr0_var615: Int = tr0_var601 - tr0_var599;
                                var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                var tr0_var619: Int = Math.floor(tr0_var619T);
                                var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                var tr0_var624: Int = tr0_var599;
                                var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                var tr0_var626: Bool = true;
                                if (tr0_var611) {
                                    for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var624, tr0_var630)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var633: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var633;
                                        if (tr0_var633 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                } else {
                                    for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var640, tr0_var624)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var643: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var643;
                                        if (tr0_var643 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                }
                                var536 = tr0_var626;
                            }
                        }
                    }
                } else {
                    var536 = false;
                }
                if (var536) {
                    var hero22: en.Hero = this.hero;
                    var brutalityTier2: Int = hero22.brutalityTier;
                    var survivalTier2: Int = hero22.survivalTier;
                    var tacticTier2: Int = hero22.tacticTier;
                    var var1109: Int;
                    if (tacticTier2 < survivalTier2) {
                        var1109 = survivalTier2;
                    } else {
                        var1109 = tacticTier2;
                    }
                    var hero23: en.Hero = this.hero;
                    var alloc2 = ([dmg] : Array<Dynamic>);
                    var var1116: Int;
                    if (var1109 < brutalityTier2) {
                        var1116 = brutalityTier2;
                    } else {
                        var1116 = var1109;
                    }
                    a = tool.atk.AttackUtils.createFromHero(hero23, alloc2, var1116);
                    a.addTag(18);
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, element);
                }
            }
        }
        var hero24: en.Hero = this.hero;
        var e: tool.Team.TeamIterator;
        if (hero24._team == null) {
            e = null;
        } else {
            var var1121: tool.Team = hero24._team;
            e = var1121.opponentsIterator.reset(var1121);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var var52:Bool;
            if (e2.canBeHitBy(this.hero)) {
                var hero26: en.Hero = this.hero;
                var var1127: Float;
                if (e2 == null) {
                    var1127 = 99999.0;
                } else {
                    var var1129: Float;
                    if (e2 == null) {
                        var1129 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = hero26.cx + hero26.xr - (e2.cx + e2.xr);
                        var dy = hero26.cy + hero26.yr - half * hero26.hei - (e2.cy + e2.yr - half * e2.hei);
                        var1129 = dx * dx + dy * dy;
                    }
                    var1127 = Math.sqrt(var1129);
                }
                var52 = var1127 <= r + 1;
            } else {
                var52 = false;
            }
            var var1204: Bool;
            if (var52) {
                var hero27: Entity = this.hero;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = hero27;
                var tr1_var13: Bool;
                if (Std.is(e2, en.inter.Door) || Std.is(e2, en.active.EtheralDoorSocle)) {
                    var tr1_var9: level.LevelMap;
                    if (hero27._level == null) {
                        tr1_var9 = null;
                    } else {
                        tr1_var9 = hero27._level.map;
                    }
                    var tr1_eCx: Int = e2.cx;
                    var tr1_eCy: Int = e2.cy;
                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    tr1_var13 = false;
                }
                if (tr1_var13) {
                    var1204 = hero27.sightCheckCase(e2.cx - 1, e2.cy, (null : Null<Int>)) || hero27.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                } else {
                    var tr1_var95: Int = Std.int((hero27.cx + hero27.xr) * 24.0 / 24.0);
                    var tr1_var106: Int = Std.int(((hero27.cy + hero27.yr) * 24.0 - hero27.hei * 0.5) / 24.0);
                    var tr1_var115: Int = Std.int((e2.cx + e2.xr) * 24.0 / 24.0);
                    var tr1_var126: Int = Std.int(((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = tr1_var95;
                        var tr1_var29: Int = tr1_var106;
                        var tr1_var30: Int = tr1_var115;
                        var tr1_var31: Int = tr1_var126;
                        var tr1_var129: level.LevelMap;
                        if ((hero27 : Entity)._level == null) {
                            tr1_var129 = null;
                        } else {
                            tr1_var129 = (hero27 : Entity)._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                var tr1_var16: level.LevelMap;
                                if ((hero27 : Entity)._level == null) {
                                    tr1_var16 = null;
                                } else {
                                    tr1_var16 = (hero27 : Entity)._level.map;
                                }
                                if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                    if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                        if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                            var tr1_rtIndex = tr1_var106 - 1;
                                            tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                        } else {
                                            tr1_var37 = true;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = true;
                        }
                        var tr1_var40: Bool;
                        if (!tr1_var37) {
                            var tr1_var215: level.LevelMap;
                            if ((hero27 : Entity)._level == null) {
                                tr1_var215 = null;
                            } else {
                                tr1_var215 = (hero27 : Entity)._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            var tr1_var231: level.LevelMap;
                            if ((hero27 : Entity)._level == null) {
                                tr1_var231 = null;
                            } else {
                                tr1_var231 = (hero27 : Entity)._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var tr1_var35: level.LevelMap;
                                    if ((hero27 : Entity)._level == null) {
                                        tr1_var35 = null;
                                    } else {
                                        tr1_var35 = (hero27 : Entity)._level.map;
                                    }
                                    if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                        if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                            if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                var tr1_rtIndex = tr1_var126 - 1;
                                                tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                            } else {
                                                tr1_var44 = true;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = true;
                            }
                            var tr1_var45: Bool;
                            if (!tr1_var44) {
                                var tr1_var322: level.LevelMap;
                                if ((hero27 : Entity)._level == null) {
                                    tr1_var322 = null;
                                } else {
                                    tr1_var322 = (hero27 : Entity)._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                    if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                }
                            } else {
                                tr1_var45 = true;
                            }
                            tr1_var341 = !tr1_var45;
                        } else {
                            tr1_var341 = true;
                        }
                        if (tr1_var341) {
                            var1204 = false;
                        } else {
                            var tr1_var344: Int = tr1_var126 - tr1_var106;
                            var tr1_var345: Int = tr1_var115 - tr1_var95;
                            var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                            var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                            var tr1_var350: Bool = tr1_var347 > tr1_var349;
                            if (tr1_var350) {
                                tr1_var127 = tr1_var106;
                                tr1_var29 = tr1_var95;
                                tr1_var30 = tr1_var126;
                                tr1_var31 = tr1_var115;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var tr1_var353: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int;
                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                            var tr1_var356: Int = Math.floor(tr1_var356T);
                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var364: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var364 = null;
                                    } else {
                                        tr1_var364 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var397: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var397 = null;
                                            } else {
                                                tr1_var397 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                    if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                        var tr1_rtIndex = tr1_var362 - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var58 = true;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = true;
                                    }
                                    var tr1_var60: Bool;
                                    if (!tr1_var58) {
                                        var tr1_var451: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var451 = null;
                                        } else {
                                            tr1_var451 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                        if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                            if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var471: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var471;
                                    if (tr1_var471 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            } else {
                                for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var480: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var480 = null;
                                    } else {
                                        tr1_var480 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var516: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var516 = null;
                                            } else {
                                                tr1_var516 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                    if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var571 = true;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = true;
                                    }
                                    var tr1_var581: Bool;
                                    if (!tr1_var571) {
                                        var tr1_var573: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var573 = null;
                                        } else {
                                            tr1_var573 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                        if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                            if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var594: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var594;
                                    if (tr1_var594 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            }
                            var1204 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? hero27.isPositionEmptyWithoutOneWay : hero27.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            var1204 = false;
                        } else {
                            var tr1_var605: Int = tr1_var126 - tr1_var106;
                            var tr1_var606: Int = tr1_var115 - tr1_var95;
                            var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                            var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                            var tr1_var611: Bool = tr1_var608 > tr1_var610;
                            if (tr1_var611) {
                                tr1_var598 = tr1_var106;
                                tr1_var599 = tr1_var95;
                                tr1_var600 = tr1_var126;
                                tr1_var601 = tr1_var115;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var tr1_var614: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int;
                            var tr1_var615: Int = tr1_var601 - tr1_var599;
                            var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                            var tr1_var619: Int = Math.floor(tr1_var619T);
                            var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, tr1_var630)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var633: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var633;
                                    if (tr1_var633 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            } else {
                                for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var640, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var643: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var643;
                                    if (tr1_var643 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            }
                            var1204 = tr1_var626;
                        }
                    }
                }
            } else {
                var52 = false;
                var1204 = var52;
            }
            if (var1204) {
                e2.setAffectS(16, 0.7);
                var hero28: en.Hero = this.hero;
                var dir:Int = (e2 == null ? hero28.dir : ((hero28.cx + hero28.xr) * 24.0 > (e2.cx + e2.xr) * 24.0 ? -1 : 1));
                var direction:Float = dir;
                var var1834 = (cast((null : Null<Bool>), Bool) ? (0.2 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1) : 0.2 + Math.random() * 0.09999999999999998);
                e2.bump(direction * var1834, 0.0, null);
                var hero29: en.Hero = this.hero;
                var brutalityTier3: Int = hero29.brutalityTier;
                var survivalTier3: Int = hero29.survivalTier;
                var tacticTier3: Int = hero29.tacticTier;
                var var1846: Int;
                if (tacticTier3 < survivalTier3) {
                    var1846 = survivalTier3;
                } else {
                    var1846 = tacticTier3;
                }
                var hero6: en.Hero = this.hero;
                var alloc3 = ([dmg] : Array<Dynamic>);
                var var1854: Int;
                if (var1846 < brutalityTier3) {
                    var1854 = brutalityTier3;
                } else {
                    var1854 = var1846;
                }
                a = tool.atk.AttackUtils.createFromHero(hero6, alloc3, var1854);
                a.addTag(18);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e2);
                if (high && a.isSuccess()) {
                    e2.setAffectS(8, cast(this.skillInfos.props.affect, Float) * e2.getDiminishingFactor(9, 3, 6, null));
                }
            }
        }
        if (this.hero.inventory.hasEquipedAffix("DiveAttackFire")) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("DiveAttackFire");
            for (dx in -4...5) {
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy + -1, (null:Null<Int>))) {
                    var var1892 = this.hero._level;
                    var cx = this.hero.cx + dx;
                    var cy = this.hero.cy + -1;
                    var var1913 = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999);
                    var heroStats = this.hero;
                    var avgTier = (heroStats.brutalityTier + heroStats.survivalTier + heroStats.tacticTier) / 3.0;
                    var1892.addAreaAffectS(cx, cy, var1913 * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, Std.int(avgTier)), null);
                }
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy, (null:Null<Int>))) {
                    var var1948 = this.hero._level;
                    var cx = this.hero.cx + dx;
                    var cy = this.hero.cy;
                    var var1967 = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999);
                    var heroStats = this.hero;
                    var avgTier = (heroStats.brutalityTier + heroStats.survivalTier + heroStats.tacticTier) / 3.0;
                    var1948.addAreaAffectS(cx, cy, var1967 * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, Std.int(avgTier)), null);
                }
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy + 1, (null:Null<Int>))) {
                    var var2005 = this.hero._level;
                    var cx = this.hero.cx + dx;
                    var cy = this.hero.cy + 1;
                    var var2026 = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999);
                    var heroStats = this.hero;
                    var avgTier = (heroStats.brutalityTier + heroStats.survivalTier + heroStats.tacticTier) / 3.0;
                    var2005.addAreaAffectS(cx, cy, var2026 * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, Std.int(avgTier)), null);
                }
            }
        }
        if (this.hero.inventory.hasEquipedAffix("DiveAttackOil")) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("DiveAttackOil");
            for (dx in -4...5) {
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy + -1, (null:Null<Int>))) {
                    var var2074 = this.hero._level;
                    var2074.addAreaAffectS(this.hero.cx + dx, this.hero.cy + -1, (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999) * cast(inf.props.aoeDuration, Float), 94, cast(inf.props.duration, Float), 0.0, null);
                }
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy, (null:Null<Int>))) {
                    var var2119 = this.hero._level;
                    var2119.addAreaAffectS(this.hero.cx + dx, this.hero.cy, (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999) * cast(inf.props.aoeDuration, Float), 94, cast(inf.props.duration, Float), 0.0, null);
                }
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy + 1, (null:Null<Int>))) {
                    var var2164 = this.hero._level;
                    var2164.addAreaAffectS(this.hero.cx + dx, this.hero.cy + 1, (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999) * cast(inf.props.aoeDuration, Float), 94, cast(inf.props.duration, Float), 0.0, null);
                }
            }
        }
        var d: Float = 0.35;
        var anim2: AnimManager = this.hero.spr.get_anim();
        var var2210: Float = super.secToFrames(d) - (this.hero.spr.lib.groups.get("rise") : LibGroup).anim.length;
        if (var2210 > 0.0) {
            anim2.play("land", null, null).loop(null);
            if (!anim2.destroyed && anim2.stack.length > 0) {
                anim2.stack[anim2.stack.length - 1].playDuration = var2210;
            }
        }
        this.hero.lockControlsS(d);
        this.hero.onInvisibilityBreakingAction();
        for (s in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 22462) : Array<en.ltrap.Spikes>)) {
            var hero63: en.Hero = this.hero;
            var heroRadius: Float = hero63.radius;
            var sRadius: Float = s.radius;
            var r1: Float = heroRadius + sRadius;
            var hero64: en.Hero = this.hero;
            var var2245: Float;
            if (s == null) {
                var2245 = 99999.0;
            } else {
                var x1 = (hero64.cx + hero64.xr) * 24.0;
                var y1 = (hero64.cy + hero64.yr) * 24.0 - hero64.hei * 0.5;
                var x2 = (s.cx + s.xr) * 24.0;
                var y2 = (s.cy + s.yr) * 24.0 - s.hei * 0.5;
                var2245 = (x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2);
            }
            if (r1 * r1 >= var2245) {
                Achievements.setAchievement(EAchievement.FEAT_DIVE_SPIKES);
            }
        }
        this.hero.breakBreakableGround(this.hero.cx, this.hero.cy);
        this.hero.pushFloatingPlatform(this.hero.cx, this.hero.cy, height);
        var var52:Bool;
        for (e1 in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 56837) : Array<en.inter.HiddenGroundBlock>)) {
            if (e1.cy == this.hero.cy + 1) {
                var hero66: en.Hero = this.hero;
                var heroCx15: Int = hero66.cx;
                var e1Cx: Int = e1.cx;
                var var2315: Float = heroCx15 - e1Cx;
                var52 = (var2315 < 0.0 ? -var2315 : var2315) > 2.0;
            } else {
                var52 = true;
            }
            if (var52 || !this.hero.sightCheckCase(e1.cx, e1.cy - 1, (null:Null<Int>))) {
                continue;
            }
            tool.atk.AttackUtils.createFromHeroAndHit(this.hero, 1, null, e1);
        }
        this.hero.setAffectS(67, 0.05);
        this.hero.heroSignals.diveAttackLandSignal.dispatch();
        super.end();
    }

    public function onOwnerTouch(e: Entity): Void {
	if (!super.isActive()) {
		return;
	}
	var var100: Bool;
	if (Std.is(e, en.Mob) && this.hero.isOpponent(e) && e._targetable) {
		var var23: Bool;
		if (e._level != null) {
			var var8: LevelMap = (e._level == null ? null : e._level.map);
			if (var8 != null) {
				var var56: LevelMap = (e._level == null ? null : e._level.map);
				if (var56.hasColl(e.cx, e.cy + 1)) {
					if (e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
						var23 = true;
					} else {
						if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
							var var82: LevelMap = (e._level == null ? null : e._level.map);
							var var84: Int = e.cx;
							var var85: Int = e.cy;
							var23 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
						} else {
							var23 = false;
						}
					}
				} else {
					if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
						var var82: LevelMap = (e._level == null ? null : e._level.map);
						var var84: Int = e.cx;
						var var85: Int = e.cy;
						var23 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
					} else {
						var23 = false;
					}
				}
			} else {
				var23 = false;
			}
		} else {
			var23 = false;
		}
		var100 = !var23;
	} else {
		var100 = false;
	}
	var var125: Bool;
	if (var100) {
		var cd2: tool.Cooldown = this.cd;
		var var106: Int = 727711744 | (e.__uid & 2097151);
		var cdBaseFps: Float = this.cd.baseFps;
		var var109: Bool;
		if (cd2.fastCheck.exists(var106)) {
			var109 = true;
		} else {
			cd2._setF(var106, cdBaseFps, false);
			var109 = false;
		}
		var125 = !var109;
	} else {
		var125 = false;
	}
	if (var125) {
		var hero2: en.Hero = this.hero;
		var var136: Dynamic;
		if (this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
			var136 = cast(this.skillInfos.props.power, Float) + cast(this.skillInfos.props.buff, Float);
		} else {
			var136 = this.skillInfos.props.power;
		}
		var hero3: en.Hero = this.hero;
		var brutalityTier2: Int = hero3.brutalityTier;
		var survivalTier2: Int = hero3.survivalTier;
		var var143: Int;
		if (survivalTier2 < brutalityTier2) {
			var143 = brutalityTier2;
		} else {
			var143 = survivalTier2;
		}
		var tacticTier2: Int = hero3.tacticTier;
		var var149: Int = hero3.brutalityTier + hero3.survivalTier + hero3.tacticTier;
		var var150: Int;
		if (tacticTier2 < var143) {
			var150 = var143;
		} else {
			var150 = tacticTier2;
		}
		var var154: Float = (var149 + var150) / 4.0;
		var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(hero2, [var136], Std.int(var154));
		tool.atk.AttackUtils.hit(a, e);
	}
}

    public override function onEnd(): Void {
        super.onEnd();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.removeAllAffects(11);
        this.hero.ignoreGround = null;
    }

    public override function onCancel(): Void {
        super.onCancel();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.removeAllAffects(11);
        this.hero.ignoreGround = null;
        this.hero.heroSignals.diveCanceledSignal.dispatch();
    }

    public function overrideHeightIgnored(val: Int): Void {
        this.heightIgnored = val;
    }

    public override function canBeInterruptedBy(heroSkill: tool.Cooldown.HeroMainSkill): Bool {
        return Std.is(heroSkill, tool.mainSkills.Dodge);
    }

    public function isDiving(): Bool {
        return this.hero.affects[11].length > 0;
    }

    public override function getCLID(): Int {
        return tool.mainSkills.DiveAttack.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.sfxEnabled = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
